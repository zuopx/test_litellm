## Why

项目已有 LiteLLM Proxy 的启动脚本（`start_litellm.ps1` / `start_litellm.sh`），但缺少配套的验证脚本和关闭脚本。运维操作不完整，用户需要手动 curl 验证服务状态、手动查找进程 ID 来停止服务，效率低且容易出错。

## What Changes

- 新增验证脚本（`verify_litellm.py`），用 Python 实现，检查服务健康状态、模型可用性，并发送测试请求验证端到端可用
- 新增关闭脚本（`stop_litellm.ps1` / `stop_litellm.sh`），查找并终止 LiteLLM Proxy 进程

## Capabilities

### New Capabilities
- `litellm-verify-script`: Python 验证脚本，检测服务健康、列出可用模型、发送测试 chat completion 请求
- `litellm-stop-script`: 关闭脚本（PowerShell + Bash），查找 LiteLLM 进程并优雅终止

### Modified Capabilities
（无现有能力需要修改）

## Impact

- **新增文件**：`verify_litellm.py`、`stop_litellm.ps1`、`stop_litellm.sh`
- **依赖**：Python 标准库（`urllib`、`json`），无需额外安装第三方包
- **关联**：与已有 `start_litellm.ps1` / `start_litellm.sh` 配合，形成完整的启动→验证→关闭运维流程
