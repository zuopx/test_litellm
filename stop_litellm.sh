#!/usr/bin/env bash
# LiteLLM Proxy 关闭脚本 (Linux/macOS)
# 用法: ./stop_litellm.sh

set -euo pipefail

echo "正在查找 LiteLLM Proxy 进程..."

# 查找 litellm 相关进程（匹配命令行中包含 litellm 的 python 进程）
PIDS=$(pgrep -f "litellm" 2>/dev/null | grep -v "^$$\$" || true)

if [ -z "$PIDS" ]; then
    echo "未找到运行中的 LiteLLM 进程"
    exit 0
fi

COUNT=$(echo "$PIDS" | wc -l | tr -d ' ')
echo "找到 ${COUNT} 个 LiteLLM 相关进程:"

for PID in $PIDS; do
    CMD=$(ps -p "$PID" -o args= 2>/dev/null || echo "unknown")
    echo "  PID: ${PID} | ${CMD}"
done

# 发送 SIGTERM 优雅终止
echo ""
echo "发送终止信号 (SIGTERM)..."
for PID in $PIDS; do
    kill -TERM "$PID" 2>/dev/null && echo "  ✓ 已发送终止信号 (PID: ${PID})" || true
done

# 等待进程退出
echo "等待进程退出..."
sleep 2

# 检查是否还有残留进程
REMAINING=$(pgrep -f "litellm" 2>/dev/null | grep -v "^$$\$" || true)

if [ -n "$REMAINING" ]; then
    echo "部分进程仍在运行，强制终止 (SIGKILL)..."
    for PID in $REMAINING; do
        kill -KILL "$PID" 2>/dev/null && echo "  ✓ 已强制终止 (PID: ${PID})" || true
    done
fi

echo ""
echo "LiteLLM Proxy 已停止"
