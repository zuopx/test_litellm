## 1. LiteLLM 开机自启动

- [x] 1.1 修改 `start_litellm.ps1`，添加日志输出支持（`logs/litellm.log`），自动创建 `logs/` 目录
- [x] 1.2 创建 `install_autostart.ps1`：注册 `LiteLLM-Proxy` 用户级计划任务，触发器为用户登录，以隐藏窗口运行 `start_litellm.ps1`，支持重复安装时更新
- [x] 1.3 创建 `uninstall_autostart.ps1`：移除 `LiteLLM-Proxy` 计划任务，未注册时正常退出
- [x] 1.4 将 `logs/` 加入 `.gitignore`

## 2. 全局命令注册

- [x] 2.1 创建 `bin/start-claude-code.cmd` 包装脚本，使用绝对路径调用 `start_claude_code.ps1`
- [x] 2.2 修改 `start_claude_code.ps1`，使用 `$PSScriptRoot` 解析所有路径（`.env`、LiteLLM URL），确保从任意目录调用均正常
- [x] 2.3 创建 `install_global_commands.ps1`：将 `bin/` 目录添加到用户级 PATH 环境变量，已存在时跳过
- [x] 2.4 创建 `uninstall_global_commands.ps1`：从用户级 PATH 中移除 `bin/` 目录，不存在时正常退出

## 3. 验证

- [x] 3.1 运行 `install_autostart.ps1`，确认计划任务已注册，手动触发验证 LiteLLM 启动
- [x] 3.2 运行 `install_global_commands.ps1`，在新终端中执行 `start-claude-code` 确认可用
- [x] 3.3 运行卸载脚本，确认计划任务和 PATH 均已清理
