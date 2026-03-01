## Context

当前 LiteLLM 代理以前台进程方式运行——用户每次开机后须手动执行 `.\start_litellm.ps1`。此外，`start_claude_code.ps1` 必须在项目目录 `D:\project\ai\test_litellm` 下执行，限制了使用灵活性。

项目文件结构：
- `start_litellm.ps1`：加载 `.env`，启动 `litellm --config litellm_config.yaml`
- `start_claude_code.ps1`：设置环境变量并启动 `claude`
- `.venv/`：Python 虚拟环境，含 `litellm.exe`

## Goals / Non-Goals

**Goals：**
- LiteLLM 服务在 Windows 用户登录时自动后台启动
- 用户可在任意终端、任意目录下执行 `start-claude-code` 启动 Claude Code
- 提供一键安装/卸载脚本，无需手动操作注册表或计划任务

**Non-Goals：**
- 不做 Windows Service（NSSM 等）封装——计划任务足以满足需求且更轻量
- 不支持 Linux/macOS 开机自启（仅限 Windows）
- 不将 `litellm` 本身注册为全局命令（它运行在 .venv 中）

## Decisions

### 决策 1：使用 Windows 计划任务实现开机自启

**选择**：通过 `Register-ScheduledTask` 注册用户级计划任务，在用户登录时以隐藏窗口方式运行 `start_litellm.ps1`。

**备选方案**：
- 注册为 Windows Service（NSSM）——过重，需管理员权限，维护复杂
- 放入 `shell:startup` 文件夹——弹出窗口干扰用户，且不够稳定

**理由**：计划任务支持隐藏窗口运行、失败重试、日志查看，且仅需用户权限。

### 决策 2：使用 PATH + cmd wrapper 实现全局命令

**选择**：在项目下创建 `bin/` 目录，放置 `start-claude-code.cmd` 包装脚本，安装时将 `bin/` 目录加入用户级 PATH。

**备选方案**：
- 创建 PowerShell 模块（`$PROFILE` 加载）——依赖 PowerShell，cmd 无法使用
- 复制 ps1 到系统目录——升级困难，路径硬编码

**理由**：cmd wrapper 兼容 PowerShell、cmd、Windows Terminal 等所有终端；PATH 方式允许版本跟随项目更新。

### 决策 3：日志输出到文件

**选择**：计划任务启动的 LiteLLM 将标准输出和错误重定向到 `logs/litellm.log`。

**理由**：后台运行时无终端窗口，日志文件是排查问题的唯一途径。

## Risks / Trade-offs

- **[风险] OAuth 首次授权需要交互** → 首次使用前需先手动运行一次 `.\start_litellm.ps1` 完成 GitHub Copilot OAuth 授权，之后计划任务可自动续期
- **[风险] PATH 变更需重启终端** → 安装脚本完成后提示用户重启终端或注销重新登录
- **[风险] 端口冲突** → `start_litellm.ps1` 已有健康检查逻辑，启动前可检测端口占用
- **[权衡] cmd wrapper vs 直接调用 ps1** → cmd wrapper 多一层间接，但换来跨终端兼容性
