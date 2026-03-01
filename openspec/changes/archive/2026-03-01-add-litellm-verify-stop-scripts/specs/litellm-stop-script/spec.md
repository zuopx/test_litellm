## ADDED Requirements

### Requirement: Windows 关闭脚本
系统必须（SHALL）提供 `stop_litellm.ps1` 脚本，用于在 Windows 上关闭 LiteLLM Proxy 进程。

#### Scenario: 找到并终止 LiteLLM 进程
- **WHEN** 用户执行 `.\stop_litellm.ps1` 且 LiteLLM Proxy 正在运行
- **THEN** 脚本查找 litellm 相关进程并优雅终止，显示已停止的进程信息

#### Scenario: LiteLLM 未运行
- **WHEN** 用户执行 `.\stop_litellm.ps1` 且 LiteLLM Proxy 未运行
- **THEN** 脚本显示"未找到运行中的 LiteLLM 进程"信息

### Requirement: Linux/macOS 关闭脚本
系统必须（SHALL）提供 `stop_litellm.sh` 脚本，用于在 Linux/macOS 上关闭 LiteLLM Proxy 进程。

#### Scenario: 找到并终止 LiteLLM 进程
- **WHEN** 用户执行 `./stop_litellm.sh` 且 LiteLLM Proxy 正在运行
- **THEN** 脚本查找 litellm 相关进程并优雅终止，显示已停止的进程信息

#### Scenario: LiteLLM 未运行
- **WHEN** 用户执行 `./stop_litellm.sh` 且 LiteLLM Proxy 未运行
- **THEN** 脚本显示"未找到运行中的 LiteLLM 进程"信息

### Requirement: 优雅关闭
关闭脚本必须（SHALL）使用优雅终止方式（SIGTERM 或等效信号），允许 LiteLLM 完成正在处理的请求后退出。

#### Scenario: 进程优雅退出
- **WHEN** 关闭脚本发送终止信号
- **THEN** LiteLLM 进程在完成当前请求后退出，脚本确认进程已终止
