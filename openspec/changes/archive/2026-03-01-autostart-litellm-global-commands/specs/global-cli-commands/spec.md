## ADDED Requirements

### Requirement: 全局命令安装与卸载
系统必须（SHALL）提供安装脚本 `install_global_commands.ps1`，将 Claude Code 启动命令注册为系统级可访问命令。

#### Scenario: 安装全局命令
- **WHEN** 用户运行 `.\install_global_commands.ps1`
- **THEN** 系统将项目 `bin/` 目录添加到用户级 PATH 环境变量中，使 `start-claude-code` 命令在任意终端可用

#### Scenario: PATH 中已存在时跳过
- **WHEN** 用户在 PATH 已包含 `bin/` 目录的情况下再次运行 `.\install_global_commands.ps1`
- **THEN** 系统不重复添加 PATH 条目，提示已安装

#### Scenario: 卸载全局命令
- **WHEN** 用户运行 `.\uninstall_global_commands.ps1`
- **THEN** 系统将 `bin/` 目录从用户级 PATH 环境变量中移除

#### Scenario: PATH 中不存在时卸载
- **WHEN** 用户在 PATH 未包含 `bin/` 目录的情况下运行 `.\uninstall_global_commands.ps1`
- **THEN** 系统提示未安装，正常退出不报错

### Requirement: cmd 包装脚本
系统必须（SHALL）在 `bin/` 目录下提供 `start-claude-code.cmd` 包装脚本。

#### Scenario: 从任意目录启动 Claude Code
- **WHEN** 用户在任意终端（cmd、PowerShell、Windows Terminal）中执行 `start-claude-code`
- **THEN** 脚本调用项目目录下的 `start_claude_code.ps1`，正确设置环境变量并启动 Claude Code

#### Scenario: 包装脚本使用绝对路径
- **WHEN** `start-claude-code.cmd` 被执行
- **THEN** 脚本使用绝对路径引用 `start_claude_code.ps1`，不依赖当前工作目录
