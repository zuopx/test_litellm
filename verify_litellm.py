#!/usr/bin/env python3
"""LiteLLM Proxy 验证脚本

三级验证：
  1. /health - 服务健康检查
  2. /model/info - 模型列表验证
  3. /chat/completions - 端到端测试请求

用法: python verify_litellm.py [--base-url URL] [--model MODEL]
"""

import json
import os
import sys
import urllib.error
import urllib.request
from pathlib import Path


def load_env(env_path: str = ".env") -> None:
    """从 .env 文件加载环境变量（不覆盖已有环境变量）。"""
    env_file = Path(__file__).parent / env_path
    if not env_file.exists():
        return
    with open(env_file, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            if "=" not in line:
                continue
            key, _, value = line.partition("=")
            key = key.strip()
            value = value.strip()
            # 不覆盖已有环境变量
            if key not in os.environ:
                os.environ[key] = value


def make_request(url: str, headers: dict, data: bytes | None = None, method: str = "GET") -> dict:
    """发送 HTTP 请求并返回 JSON 响应。"""
    req = urllib.request.Request(url, data=data, headers=headers, method=method)
    with urllib.request.urlopen(req, timeout=15) as resp:
        return json.loads(resp.read().decode("utf-8"))


def check_health(base_url: str, headers: dict) -> bool:
    """检查 1: 服务健康状态。"""
    print("=" * 50)
    print("检查 1/3: 服务健康检查")
    print("=" * 50)
    try:
        url = f"{base_url}/health/readiness"
        result = make_request(url, headers)
        status = result.get("status", "unknown")
        if status in ("connected", "healthy"):
            print(f"  ✓ 服务状态: {status}")
        else:
            print(f"  ⚠ 服务状态: {status}")

        # 再获取详细健康信息
        detail = make_request(f"{base_url}/health", headers)
        healthy = detail.get("healthy_count", 0)
        unhealthy = detail.get("unhealthy_count", 0)
        print(f"  ✓ 模型健康: {healthy} 正常, {unhealthy} 异常")
        if unhealthy > 0:
            unhealthy_eps = detail.get("unhealthy_endpoints", [])
            for ep in unhealthy_eps:
                name = ep.get("model", "unknown")
                err = ep.get("error", "")
                if len(err) > 120:
                    err = err[:120] + "..."
                print(f"    ⚠ {name}: {err}")
        return healthy > 0
    except urllib.error.URLError as e:
        print(f"  ✗ 无法连接到服务: {e.reason}")
        print(f"    请确认 LiteLLM Proxy 已启动 (地址: {base_url})")
        return False
    except Exception as e:
        print(f"  ✗ 健康检查失败: {e}")
        return False


def check_models(base_url: str, headers: dict) -> bool:
    """检查 2: 已加载的模型列表。"""
    print()
    print("=" * 50)
    print("检查 2/3: 模型列表验证")
    print("=" * 50)
    try:
        url = f"{base_url}/model/info"
        result = make_request(url, headers)
        models = result.get("data", [])
        if not models:
            print("  ✗ 未找到已加载的模型")
            return False

        print(f"  ✓ 已加载 {len(models)} 个模型:")
        for m in models:
            model_name = m.get("model_name", "unknown")
            model_id = m.get("litellm_params", {}).get("model", "")
            print(f"    - {model_name} → {model_id}")
        return True
    except urllib.error.HTTPError as e:
        body = e.read().decode("utf-8", errors="replace")
        print(f"  ✗ 获取模型列表失败 (HTTP {e.code}): {body}")
        return False
    except Exception as e:
        print(f"  ✗ 获取模型列表失败: {e}")
        return False


def check_chat_completion(base_url: str, headers: dict, model: str) -> bool:
    """检查 3: 端到端测试请求。"""
    print()
    print("=" * 50)
    print("检查 3/3: 端到端测试请求")
    print("=" * 50)
    try:
        url = f"{base_url}/chat/completions"
        payload = json.dumps({
            "model": model,
            "messages": [{"role": "user", "content": "Say hello in one sentence."}],
            "max_tokens": 50,
        }).encode("utf-8")

        req_headers = {**headers, "Content-Type": "application/json"}
        print(f"  发送测试请求 (模型: {model})...")

        result = make_request(url, req_headers, data=payload, method="POST")

        choices = result.get("choices", [])
        if not choices:
            print("  ✗ 响应中没有 choices")
            return False

        content = choices[0].get("message", {}).get("content", "")
        usage = result.get("usage", {})
        prompt_tokens = usage.get("prompt_tokens", 0)
        completion_tokens = usage.get("completion_tokens", 0)
        total_tokens = usage.get("total_tokens", 0)

        print(f"  ✓ 模型响应: {content}")
        print(f"  ✓ Token 用量: prompt={prompt_tokens}, completion={completion_tokens}, total={total_tokens}")
        return True
    except urllib.error.HTTPError as e:
        body = e.read().decode("utf-8", errors="replace")
        print(f"  ✗ 测试请求失败 (HTTP {e.code})")
        try:
            err = json.loads(body)
            print(f"    错误信息: {err.get('error', {}).get('message', body)}")
        except json.JSONDecodeError:
            print(f"    响应内容: {body[:500]}")
        return False
    except Exception as e:
        print(f"  ✗ 测试请求失败: {e}")
        return False


def main() -> int:
    """主函数，执行三级验证。"""
    import argparse

    parser = argparse.ArgumentParser(description="LiteLLM Proxy 验证脚本")
    parser.add_argument("--base-url", default="http://localhost:4000", help="LiteLLM Proxy 地址 (默认: http://localhost:4000)")
    parser.add_argument("--model", default="claude-sonnet-4", help="测试用模型名称 (默认: claude-sonnet-4)")
    args = parser.parse_args()

    # 加载 .env 文件
    load_env()

    master_key = os.environ.get("LITELLM_MASTER_KEY", "")
    if not master_key:
        print("错误: 未找到 LITELLM_MASTER_KEY")
        print("  请设置环境变量或在 .env 文件中配置")
        return 1

    headers = {"Authorization": f"Bearer {master_key}"}
    base_url = args.base_url.rstrip("/")

    print(f"LiteLLM Proxy 验证 ({base_url})")
    print()

    results = []

    # 检查 1: 健康检查
    ok = check_health(base_url, headers)
    results.append(("健康检查", ok))
    if not ok:
        print()
        print("=" * 50)
        print(f"验证结果: 1/3 通过 — 服务不可达，跳过后续检查")
        return 1

    # 检查 2: 模型列表
    ok = check_models(base_url, headers)
    results.append(("模型列表", ok))

    # 检查 3: 测试请求
    ok = check_chat_completion(base_url, headers, args.model)
    results.append(("测试请求", ok))

    # 汇总结果
    print()
    print("=" * 50)
    passed = sum(1 for _, ok in results if ok)
    total = len(results)
    print(f"验证结果: {passed}/{total} 通过")
    for name, ok in results:
        status = "✓" if ok else "✗"
        print(f"  {status} {name}")

    return 0 if all(ok for _, ok in results) else 1


if __name__ == "__main__":
    sys.exit(main())
