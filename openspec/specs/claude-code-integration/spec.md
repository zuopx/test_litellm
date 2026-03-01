## Requirements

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

### Requirement: 启动前连接检测
启动脚本必须（SHALL）在启动 Claude Code 前检测 LiteLLM Proxy 是否可达。

#### Scenario: LiteLLM 服务正常运行
- **WHEN** 脚本启动时 LiteLLM Proxy 在目标地址可达
- **THEN** 脚本继续启动 Claude Code

#### Scenario: LiteLLM 服务未运行
- **WHEN** 脚本启动时 LiteLLM Proxy 不可达
- **THEN** 脚本显示错误提示，建议用户先运行 `start_litellm.ps1` 或 `start_litellm.sh`，然后退出

### Requirement: 配置说明文档
系统必须（SHALL）提供 `CLAUDE_CODE_SETUP.md` 文档，包含以下内容：
- 环境变量说明和持久化配置示例，反映最新的模型名称（`ANTHROPIC_MODEL` 默认值为 `claude-sonnet-4.6`，`ANTHROPIC_DEFAULT_HAIKU_MODEL` 默认值为 `claude-haiku-4.5`）
- 可切换模型表格包含最新的 Anthropic 模型列表
- **项目级配置方式说明**：介绍通过 `.claude/settings.json` 配置环境变量的方法，以及与启动脚本方式的对比

#### Scenario: 用户查阅文档配置持久化
- **WHEN** 用户按照文档将配置写入 `~/.claude/settings.json`
- **THEN** 配置示例中 `ANTHROPIC_MODEL` 为 `claude-sonnet-4.6`，`ANTHROPIC_DEFAULT_HAIKU_MODEL` 为 `claude-haiku-4.5`

#### Scenario: 用户查阅项目级配置说明
- **WHEN** 用户查阅 `CLAUDE_CODE_SETUP.md` 的项目级配置章节
- **THEN** 文档说明 `.claude/settings.json` 的配置方法、环境变量列表，以及与启动脚本方式的差异（脚本提供连接检测，settings.json 更便捷）
