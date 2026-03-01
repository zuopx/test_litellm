## Context

项目已有 LiteLLM Proxy 的启动脚本（`start_litellm.ps1` / `start_litellm.sh`）和配置文件（`litellm_config.yaml`），服务在 `http://localhost:4000` 上运行。当前缺少验证和关闭脚本，用户需手动操作来检查服务状态或停止进程。

现有文件结构：
- `start_litellm.ps1` / `start_litellm.sh`：加载 `.env` 并启动服务
- `litellm_config.yaml`：模型配置（19 个模型）
- `.env` / `.env.example`：环境变量（`LITELLM_MASTER_KEY`）

## Goals / Non-Goals

**Goals:**
- 提供 Python 验证脚本，自动检测服务健康状态和模型可用性
- 提供跨平台关闭脚本，安全终止 LiteLLM 进程
- 与已有启动脚本配合，形成完整的运维工具链

**Non-Goals:**
- 不实现进程守护或自动重启（systemd/supervisor）
- 不实现远程管理或 Web UI
- 不添加第三方 Python 依赖（仅使用标准库）

## Decisions

### 决策 1：验证脚本使用 Python 实现

**选择**：Python 脚本（`verify_litellm.py`）

**理由**：
- 用户明确要求 Python 实现
- Python 标准库的 `urllib` 和 `json` 足以完成 HTTP 请求和 JSON 解析
- 跨平台，Windows/Linux/macOS 统一一个脚本
- 可通过 `.env` 读取 `LITELLM_MASTER_KEY`，避免在命令行暴露密钥

**备选方案**：PowerShell + Bash 分别实现 → 需维护两份逻辑

### 决策 2：验证脚本的检查项

**选择**：三级验证：健康检查 → 模型列表 → 测试请求

**理由**：
- `/health` 端点：快速判断服务是否在线
- `/model/info` 端点：获取已加载的模型列表，确认配置正确
- `/chat/completions` 端点：发送实际请求，验证端到端可用性（使用低成本模型）
- 逐级递进，快速定位问题所在

### 决策 3：关闭脚本使用 PowerShell + Bash 分别实现

**选择**：`stop_litellm.ps1`（Windows）+ `stop_litellm.sh`（Linux/macOS）

**理由**：
- 进程管理与操作系统强相关，跨平台 Python 方案需要额外处理（psutil 等）
- PowerShell 使用 `Get-Process` / `Stop-Process`，Bash 使用 `pkill` / `kill`
- 与已有启动脚本风格一致

### 决策 4：优雅关闭策略

**选择**：先发 SIGTERM/优雅终止信号，等待进程退出

**理由**：
- LiteLLM 基于 uvicorn，支持优雅关闭
- 避免强制 kill 导致连接中断

## Risks / Trade-offs

- **[端口被占用的误判]** → 验证脚本仅检查 `localhost:4000`，如果用户修改了端口需手动调整；可通过命令行参数或 `.env` 扩展
- **[多实例场景]** → 关闭脚本会终止所有 litellm 进程；如需多实例管理需更复杂的 PID 文件机制
- **[测试请求失败不代表服务不可用]** → 可能是模型提供商（GitHub Copilot）侧问题；脚本会区分连接错误和 API 错误
