## ADDED Requirements

### Requirement: 启动脚本配置环境变量
系统必须（SHALL）提供启动脚本（`start_claude_code.ps1` 和 `start_claude_code.sh`），在启动 Claude Code 前设置以下环境变量：
- `ANTHROPIC_BASE_URL` 指向 LiteLLM 代理地址
- `ANTHROPIC_AUTH_TOKEN` 设为非空占位值
- `ANTHROPIC_MODEL` 设为主模型名称（与 `litellm_config.yaml` 中 `model_name` 一致）
- `ANTHROPIC_DEFAULT_HAIKU_MODEL` 设为轻量模型名称
- `DISABLE_NON_ESSENTIAL_MODEL_CALLS` 设为 `1`
- `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` 设为 `1`

#### Scenario: Windows 启动
- **WHEN** 用户在 PowerShell 中运行 `.\start_claude_code.ps1`
- **THEN** 脚本设置所有必要环境变量，并执行 `claude` 命令启动 Claude Code

#### Scenario: Linux/macOS 启动
- **WHEN** 用户在终端运行 `./start_claude_code.sh`
- **THEN** 脚本使用 `export` 设置所有必要环境变量，并执行 `claude` 命令启动 Claude Code

### Requirement: 启动前连接检测
启动脚本必须（SHALL）在启动 Claude Code 前检测 LiteLLM Proxy 是否可达。

#### Scenario: LiteLLM 服务正常运行
- **WHEN** 脚本启动时 LiteLLM Proxy 在目标地址可达
- **THEN** 脚本继续启动 Claude Code

#### Scenario: LiteLLM 服务未运行
- **WHEN** 脚本启动时 LiteLLM Proxy 不可达
- **THEN** 脚本显示错误提示，建议用户先运行 `start_litellm.ps1` 或 `start_litellm.sh`，然后退出

### Requirement: 配置说明文档
系统必须（SHALL）提供 `CLAUDE_CODE_SETUP.md` 文档，包含：
- 前置条件说明（LiteLLM Proxy 已部署、Claude Code CLI 已安装）
- 环境变量含义说明
- 持久化配置方法（`~/.claude/settings.json`）
- 快速启动步骤
- 常见问题排查指南

#### Scenario: 用户查阅文档配置持久化
- **WHEN** 用户按照文档将配置写入 `~/.claude/settings.json`
- **THEN** 后续直接运行 `claude` 即可自动使用 LiteLLM 代理，无需启动脚本
