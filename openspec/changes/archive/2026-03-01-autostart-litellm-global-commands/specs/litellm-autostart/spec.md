## ADDED Requirements

### Requirement: 计划任务注册与管理
系统必须（SHALL）提供安装脚本 `install_autostart.ps1`，用于注册 Windows 计划任务，在用户登录时自动启动 LiteLLM 代理服务。

#### Scenario: 安装开机自启
- **WHEN** 用户运行 `.\install_autostart.ps1`
- **THEN** 系统注册名为 `LiteLLM-Proxy` 的用户级计划任务，触发器为用户登录时，动作为以隐藏窗口方式执行 `start_litellm.ps1`

#### Scenario: 重复安装时更新
- **WHEN** 用户在已注册计划任务的情况下再次运行 `.\install_autostart.ps1`
- **THEN** 系统更新现有计划任务配置而不报错

#### Scenario: 卸载开机自启
- **WHEN** 用户运行 `.\uninstall_autostart.ps1`
- **THEN** 系统移除名为 `LiteLLM-Proxy` 的计划任务，LiteLLM 不再在登录时自动启动

#### Scenario: 计划任务不存在时卸载
- **WHEN** 用户在未注册计划任务的情况下运行 `.\uninstall_autostart.ps1`
- **THEN** 系统提示任务不存在，正常退出不报错

### Requirement: 后台运行日志管理
系统必须（SHALL）在后台自启动模式下将 LiteLLM 的输出重定向到日志文件。

#### Scenario: 日志文件写入
- **WHEN** LiteLLM 通过计划任务后台启动
- **THEN** 标准输出和标准错误重定向到 `logs/litellm.log`

#### Scenario: 日志目录自动创建
- **WHEN** `logs/` 目录不存在时启动 LiteLLM
- **THEN** 系统自动创建 `logs/` 目录
