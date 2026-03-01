## MODIFIED Requirements

### Requirement: 启动脚本配置环境变量
系统必须（SHALL）提供启动脚本（`start_claude_code.ps1` 和 `start_claude_code.sh`），在启动 Claude Code 前设置以下环境变量：
- `ANTHROPIC_BASE_URL` 指向 LiteLLM 代理地址
- `ANTHROPIC_AUTH_TOKEN` 设为与 `LITELLM_MASTER_KEY` 一致的值
- `ANTHROPIC_MODEL` 设为 `claude-sonnet-4.6`（Sonnet 层级最新模型）
- `ANTHROPIC_DEFAULT_HAIKU_MODEL` 设为 `claude-haiku-4.5`（Haiku 层级最新模型）
- `DISABLE_NON_ESSENTIAL_MODEL_CALLS` 设为 `1`
- `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` 设为 `1`

#### Scenario: Windows 启动
- **WHEN** 用户在 PowerShell 中运行 `.\start_claude_code.ps1`
- **THEN** 脚本设置所有必要环境变量（含 `ANTHROPIC_MODEL=claude-sonnet-4.6`、`ANTHROPIC_DEFAULT_HAIKU_MODEL=claude-haiku-4.5`），并执行 `claude` 命令启动 Claude Code

#### Scenario: Linux/macOS 启动
- **WHEN** 用户在终端运行 `./start_claude_code.sh`
- **THEN** 脚本使用 `export` 设置所有必要环境变量（含 `ANTHROPIC_MODEL=claude-sonnet-4.6`、`ANTHROPIC_DEFAULT_HAIKU_MODEL=claude-haiku-4.5`），并执行 `claude` 命令启动 Claude Code

### Requirement: 配置说明文档
系统必须（SHALL）提供 `CLAUDE_CODE_SETUP.md` 文档，其中环境变量说明和持久化配置示例必须反映最新的模型名称：
- `ANTHROPIC_MODEL` 默认值为 `claude-sonnet-4.6`
- `ANTHROPIC_DEFAULT_HAIKU_MODEL` 默认值为 `claude-haiku-4.5`
- 可切换模型表格包含最新的 Anthropic 模型列表（含 claude-sonnet-4.6、claude-opus-4.6）

#### Scenario: 用户查阅文档配置持久化
- **WHEN** 用户按照文档将配置写入 `~/.claude/settings.json`
- **THEN** 配置示例中 `ANTHROPIC_MODEL` 为 `claude-sonnet-4.6`，`ANTHROPIC_DEFAULT_HAIKU_MODEL` 为 `claude-haiku-4.5`
