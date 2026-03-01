#!/usr/bin/env bash
# Claude Code Startup Script (Linux/macOS)
# Configures environment variables to route Claude Code through LiteLLM Proxy
# Usage: ./start_claude_code.sh

set -euo pipefail

# --- Configuration ---
LITELLM_URL="http://localhost:4000"
MODEL="claude-sonnet-4-6"
HAIKU_MODEL="claude-haiku-4-5"

# --- LiteLLM Connectivity Check ---
echo "Checking LiteLLM Proxy at $LITELLM_URL ..."

if curl -sf --max-time 5 "$LITELLM_URL/health/readiness" > /dev/null 2>&1; then
    echo "  LiteLLM Proxy is reachable"
else
    echo ""
    echo "ERROR: LiteLLM Proxy is not reachable at $LITELLM_URL"
    echo ""
    echo "Please start LiteLLM first:"
    echo "  ./start_litellm.sh"
    echo ""
    exit 1
fi

# --- Set Environment Variables ---
echo "Setting environment variables..."

export ANTHROPIC_BASE_URL="$LITELLM_URL"
# Must match LITELLM_MASTER_KEY in .env
export ANTHROPIC_AUTH_TOKEN="sk-change-me-to-a-secure-key"
export ANTHROPIC_MODEL="$MODEL"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="$HAIKU_MODEL"
export DISABLE_NON_ESSENTIAL_MODEL_CALLS="1"
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC="1"

echo "  ANTHROPIC_BASE_URL         = $ANTHROPIC_BASE_URL"
echo "  ANTHROPIC_MODEL            = $ANTHROPIC_MODEL"
echo "  ANTHROPIC_DEFAULT_HAIKU_MODEL = $ANTHROPIC_DEFAULT_HAIKU_MODEL"
echo ""

# --- Launch Claude Code ---
echo "Starting Claude Code..."
echo ""

exec claude
