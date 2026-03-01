# Claude Code + LiteLLM 配置指南

通过 LiteLLM 代理，让 Claude Code 使用 GitHub Copilot 订阅额度。

> **合规提示**：通过中间层将 Claude Code 接入 Copilot API 并非 GitHub 官方支持的使用场景。使用前请自行评估 GitHub Copilot 服务条款、使用限制与风控策略。

## 前置条件

| 组件 | 要求 | 检查命令 |
|------|------|----------|
| LiteLLM Proxy | 已部署并可启动 | `.\start_litellm.ps1` |
| Claude Code CLI | 已全局安装 | `claude --version` |
| GitHub Copilot | 有效订阅 | — |

## 架构概览

```
Claude Code → http://localhost:4000 → LiteLLM Proxy → GitHub Copilot API
                (ANTHROPIC_BASE_URL)    (本地代理)        (实际后端)
```

## 环境变量说明

| 变量 | 值 | 说明 |
|------|-----|------|
| `ANTHROPIC_BASE_URL` | `http://localhost:4000` | LiteLLM 代理地址，替代默认 Anthropic API |
| `ANTHROPIC_AUTH_TOKEN` | `sk-change-me-to-a-secure-key` | 必须与 `.env` 中的 `LITELLM_MASTER_KEY` 一致 |
| `ANTHROPIC_MODEL` | `claude-sonnet-4-6` | 主模型，需与 `litellm_config.yaml` 中 `model_name` 一致 |
| `ANTHROPIC_DEFAULT_HAIKU_MODEL` | `claude-haiku-4-5` | 轻量模型，用于非关键任务（文件摘要等） |
| `DISABLE_NON_ESSENTIAL_MODEL_CALLS` | `1` | 减少非必要模型调用 |
| `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` | `1` | 关闭遥测等非必要流量 |

## 快速启动

### 方法 A：使用启动脚本

1. 先启动 LiteLLM Proxy：
   ```powershell
   .\start_litellm.ps1
   ```

2. 新开终端，启动 Claude Code：
   ```powershell
   # Windows
   .\start_claude_code.ps1

   # Linux/macOS
   ./start_claude_code.sh
   ```

脚本会自动检测 LiteLLM 是否可达、设置环境变量、启动 `claude`。

### 方法 B：项目级配置（推荐）

本项目已包含 `.claude/settings.json`，其中通过 `env` 字段配置了所有必要的环境变量。只需确保 LiteLLM Proxy 正在运行，然后在项目目录下直接运行：

```powershell
claude
```

Claude Code 会自动加载 `.claude/settings.json` 中的环境变量配置。

> **注意**：`.claude/settings.json` 包含认证令牌，已通过 `.gitignore` 排除在版本控制之外。

**与启动脚本的对比：**

| 特性 | 项目级配置 (`.claude/settings.json`) | 启动脚本 (`start_claude_code.ps1`) |
|------|--------------------------------------|-------------------------------------|
| 启动方式 | 直接运行 `claude` | 运行 `.\start_claude_code.ps1` |
| 连接检测 | 无（需手动确认 LiteLLM 已启动） | 自动检测并提示 |
| 配置位置 | `.claude/settings.json` 文件 | 脚本内设置环境变量 |
| 适用场景 | 日常开发，快速启动 | 首次使用或需要诊断连接问题 |

### 方法 C：全局用户配置（长期使用）

编辑 `~/.claude/settings.json`，添加以下内容：

```json
{
  "env": {
    "ANTHROPIC_BASE_URL": "http://localhost:4000",
    "ANTHROPIC_AUTH_TOKEN": "sk-change-me-to-a-secure-key",
    "ANTHROPIC_MODEL": "claude-sonnet-4-6",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "claude-haiku-4-5",
    "DISABLE_NON_ESSENTIAL_MODEL_CALLS": "1",
    "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC": "1"
  }
}
```

> **注意**：如果已有 `settings.json`，将 `env` 部分合并到现有文件中，不要覆盖整个文件。

配置后，确保 LiteLLM Proxy 正在运行，然后直接运行 `claude` 即可：

```powershell
claude
```

## 切换模型

修改 `ANTHROPIC_MODEL` 即可切换主模型。可用的 Anthropic 模型：

| model_name | 说明 |
|------------|------|
| `claude-sonnet-4-6` | 推荐 — 最新 Sonnet，编程能力最强 |
| `claude-sonnet-4-5` | 上一代 Sonnet |
| `claude-sonnet-4` | 较早 Sonnet |
| `claude-opus-4-6` | 最强模型，但响应较慢、配额消耗更大 |
| `claude-opus-4-6-fast` | Opus 快速版（Preview） |
| `claude-opus-4-5` | 上一代 Opus |
| `claude-haiku-4-5` | 最快最轻量 |

## 常见问题排查

### 1. Claude Code 提示找不到模型 / 报 404

- 检查 `ANTHROPIC_MODEL` 与 `litellm_config.yaml` 中 `model_name` 是否完全一致（含大小写和连字符）
- 运行 `python verify_litellm.py` 查看当前已加载模型列表

### 2. LiteLLM 没有收到请求

- 确认 `ANTHROPIC_BASE_URL` 指向 `http://localhost:4000`
- 确认 LiteLLM Proxy 正在运行（查看 LiteLLM 终端窗口）
- 检查是否有防火墙拦截本地端口

### 3. LiteLLM 日志出现 401 / 403

- GitHub Copilot OAuth token 可能已失效
- 重启 LiteLLM（`.\stop_litellm.ps1` 然后 `.\start_litellm.ps1`），重新完成设备授权流程
- 确认 GitHub 账户的 Copilot 订阅仍然有效

### 4. Claude Code 启动但响应异常

- 确认 `litellm_config.yaml` 中已启用 `drop_params: true`（丢弃 Claude Code 发送的非标准参数）
- 查看 LiteLLM 终端日志，确认请求是否成功转发

### 5. 启动脚本报 "LiteLLM Proxy is not reachable"

- 先运行 `.\start_litellm.ps1` 启动 LiteLLM Proxy
- 等待 LiteLLM 完成 GitHub OAuth 授权（首次启动或 token 失效时需要）
- 确认 LiteLLM 终端显示 `Uvicorn running on http://0.0.0.0:4000`
