## Why

Claude Code 是 Anthropic 推出的强大编程 Agent 工具，但直接使用 Anthropic API 成本较高。项目已搭建了以 GitHub Copilot 为后端的 LiteLLM AI Gateway（运行在 `localhost:4000`），需要配置 Claude Code 通过该网关发送请求，从而复用现有的 GitHub Copilot 订阅额度，降低使用成本。

## What Changes

- 创建 Claude Code 启动脚本（`start_claude_code.ps1` / `start_claude_code.sh`），设置环境变量并启动 `claude` CLI
- 创建 Claude Code 配置指南文档，说明环境变量含义和持久化配置方法（`~/.claude/settings.json`）
- 环境变量包括：
  - `ANTHROPIC_BASE_URL=http://localhost:4000` — 指向本地 LiteLLM 代理
  - `ANTHROPIC_AUTH_TOKEN` — 任意非空字符串（LiteLLM 不校验，仅满足 Claude Code 客户端要求）
  - `ANTHROPIC_MODEL` — 主模型，需与 `litellm_config.yaml` 中的 `model_name` 一致
  - `ANTHROPIC_DEFAULT_HAIKU_MODEL` — 轻量模型，用于非关键任务
  - `DISABLE_NON_ESSENTIAL_MODEL_CALLS=1` — 减少非必要模型调用
  - `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1` — 关闭遥测等非必要流量

## Capabilities

### New Capabilities
- `claude-code-integration`: Claude Code 与 LiteLLM 网关的集成配置，包括启动脚本和配置说明

### Modified Capabilities

（无修改）

## Impact

- 新增文件：`start_claude_code.ps1`、`start_claude_code.sh`、`CLAUDE_CODE_SETUP.md`
- 依赖：已部署的 LiteLLM Proxy 服务（`localhost:4000`）、已安装的 `claude` CLI（`npm install -g @anthropic-ai/claude-code`）
- 现有代码无影响，纯新增
