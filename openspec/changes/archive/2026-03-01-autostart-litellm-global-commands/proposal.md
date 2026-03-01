## Why

当前每次开机后，需要手动打开终端并运行 `.\start_litellm.ps1` 启动 LiteLLM 代理服务，且 `start_claude_code.ps1` 只能在项目目录下执行。这给日常使用带来不便——用户希望 LiteLLM 服务随系统启动自动运行，并能在任意终端中直接调用 `start_claude_code` 命令启动 Claude Code。

## What Changes

- 创建 Windows 计划任务（Task Scheduler），在用户登录时自动启动 LiteLLM 代理服务
- 创建安装/卸载脚本，用于注册和移除计划任务
- 将 `start_claude_code.ps1` 注册为系统级命令，使其可在任意目录的终端中调用
- 创建安装脚本，将项目 `bin/` 目录加入用户 PATH 环境变量，或创建全局可访问的命令入口

## Capabilities

### New Capabilities
- `litellm-autostart`: LiteLLM 服务开机自启动功能，包括计划任务注册、卸载脚本和日志管理
- `global-cli-commands`: 全局命令行工具注册，将 `start_claude_code` 等命令注册为系统级可访问命令

### Modified Capabilities
- `claude-code-integration`: 启动脚本需支持从任意目录调用，路径引用改为绝对路径

## Impact

- 新增文件：`install_autostart.ps1`、`uninstall_autostart.ps1`、`install_global_commands.ps1`、`uninstall_global_commands.ps1`、`bin/start_claude_code.cmd`
- 修改文件：`start_claude_code.ps1`（路径处理）、`start_litellm.ps1`（日志输出支持）
- 依赖：Windows 计划任务（Task Scheduler）、用户 PATH 环境变量
- 系统影响：注册用户级计划任务、修改用户级 PATH 环境变量
