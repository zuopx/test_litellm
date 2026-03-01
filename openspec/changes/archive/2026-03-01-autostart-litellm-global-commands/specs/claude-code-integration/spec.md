## MODIFIED Requirements

### Requirement: 启动脚本配置环境变量
系统必须（SHALL）提供启动脚本（`start_claude_code.ps1` 和 `start_claude_code.sh`），在启动 Claude Code 前设置以下环境变量：
- `ANTHROPIC_BASE_URL` 指向 LiteLLM 代理地址
- `ANTHROPIC_AUTH_TOKEN` 设为与 `LITELLM_MASTER_KEY` 一致的值
- `ANTHROPIC_MODEL` 设为 `claude-sonnet-4.6`（Sonnet 层级最新模型）
- `ANTHROPIC_DEFAULT_HAIKU_MODEL` 设为 `claude-haiku-4.5`（Haiku 层级最新模型）
- `DISABLE_NON_ESSENTIAL_MODEL_CALLS` 设为 `1`
- `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` 设为 `1`

脚本必须（SHALL）使用 `$PSScriptRoot` 解析所有相对路径，确保从任意目录调用时均能正确定位项目文件（`.env`、`litellm_config.yaml` 等）。

#### Scenario: Windows 启动
- **WHEN** 用户在 PowerShell 中运行 `.\start_claude_code.ps1`
- **THEN** 脚本设置所有必要环境变量（含 `ANTHROPIC_MODEL=claude-sonnet-4.6`、`ANTHROPIC_DEFAULT_HAIKU_MODEL=claude-haiku-4.5`），并执行 `claude` 命令启动 Claude Code

#### Scenario: 从任意目录调用
- **WHEN** 用户通过全局命令 `start-claude-code` 从任意目录调用 `start_claude_code.ps1`
- **THEN** 脚本通过 `$PSScriptRoot` 正确解析 LiteLLM 代理地址和配置文件路径，不报路径错误

#### Scenario: Linux/macOS 启动
- **WHEN** 用户在终端运行 `./start_claude_code.sh`
- **THEN** 脚本使用 `export` 设置所有必要环境变量（含 `ANTHROPIC_MODEL=claude-sonnet-4.6`、`ANTHROPIC_DEFAULT_HAIKU_MODEL=claude-haiku-4.5`），并执行 `claude` 命令启动 Claude Code
