## Why

GitHub Copilot 模型列表已更新，新增了多个模型（Claude Opus 4.6、Claude Sonnet 4.6、GPT-5.2-Codex、GPT-5.3-Codex 等），同时部分旧模型已下线（gpt-5、gpt-5-codex）。需要同步更新 `litellm_config.yaml` 以匹配最新可用模型，并将 Claude Code 的三个层级模型更新为各层级最新版本。

## What Changes

- **litellm_config.yaml 新增模型**：
  - Claude Opus 4.6（GA）
  - Claude Opus 4.6 fast mode（Preview）
  - Claude Sonnet 4.6（GA）
  - Gemini 3 Flash（Preview）
  - Gemini 3.1 Pro（Preview）
  - GPT-4o（GA）
  - GPT-5.2-Codex（GA）
  - GPT-5.3-Codex（GA）
- **litellm_config.yaml 移除模型**：
  - GPT-5（已下线）
  - GPT-5-Codex（已下线）
- **Claude Code 模型层级更新**：
  - 默认模型（Sonnet 层级）：`claude-sonnet-4` → `claude-sonnet-4.6`
  - Haiku 轻量模型：`gpt-5-mini` → `claude-haiku-4.5`（使用对应层级的原生 Claude 模型）
  - 启动脚本和配置文档同步更新

## Capabilities

### New Capabilities

（无新增能力）

### Modified Capabilities

- `litellm-proxy-config`: 模型列表需新增 8 个模型、移除 2 个下线模型
- `claude-code-integration`: Claude Code 启动脚本中的模型配置需更新为各层级最新模型

## Impact

- 修改文件：`litellm_config.yaml`、`start_claude_code.ps1`、`start_claude_code.sh`、`CLAUDE_CODE_SETUP.md`
- LiteLLM 服务需重启才能加载新模型配置
- 现有功能无破坏性变更
