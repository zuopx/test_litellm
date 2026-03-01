## Why

当前 Claude Code 的环境变量（`ANTHROPIC_BASE_URL`、`ANTHROPIC_AUTH_TOKEN` 等）需要通过启动脚本（`start_claude_code.ps1` / `start_claude_code.sh`）在每次启动时设置。Claude Code 支持项目级 `.claude/settings.json` 配置文件，可以将环境变量持久化到项目目录中，无需每次通过脚本注入。这样可以简化使用流程，支持直接运行 `claude` 命令而无需包装脚本。

## What Changes

- 新增 `.claude/settings.json`，通过 `env` 字段配置 LiteLLM 代理所需的全部环境变量（`ANTHROPIC_BASE_URL`、`ANTHROPIC_AUTH_TOKEN`、`ANTHROPIC_MODEL`、`ANTHROPIC_DEFAULT_HAIKU_MODEL`、`DISABLE_NON_ESSENTIAL_MODEL_CALLS`、`CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC`）
- 将 `.claude/settings.json` 加入 `.gitignore`（因包含认证令牌）
- 更新 `CLAUDE_CODE_SETUP.md` 文档，新增项目级配置说明

## Capabilities

### New Capabilities
- `claude-project-settings`: 通过项目级 `.claude/settings.json` 持久化 Claude Code 环境变量配置

### Modified Capabilities
- `claude-code-integration`: 新增项目级配置方式作为启动脚本的替代方案，更新文档说明

## Impact

- 新增文件：`.claude/settings.json`
- 修改文件：`.gitignore`、`CLAUDE_CODE_SETUP.md`
- 现有启动脚本（`start_claude_code.ps1`、`start_claude_code.sh`、`bin/start-claude-code.cmd`）保持不变，作为备选方案继续可用
