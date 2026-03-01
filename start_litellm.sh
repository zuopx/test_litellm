#!/usr/bin/env bash
# LiteLLM Proxy 启动脚本 (Linux/macOS)
# 用法: ./start_litellm.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 加载 .env 文件中的环境变量
ENV_FILE="$SCRIPT_DIR/.env"
if [ -f "$ENV_FILE" ]; then
    set -a
    # shellcheck disable=SC1090
    source "$ENV_FILE"
    set +a
    echo "Environment variables loaded from .env"
else
    echo "Warning: .env file not found. Copy .env.example to .env and configure it."
    echo "  cp .env.example .env"
    exit 1
fi

# 启动 LiteLLM Proxy
echo ""
echo "Starting LiteLLM Proxy..."
echo "  Config: litellm_config.yaml"
echo "  URL:    http://localhost:4000"
echo ""

litellm --config "$SCRIPT_DIR/litellm_config.yaml"
