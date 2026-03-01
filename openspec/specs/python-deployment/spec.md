## ADDED Requirements

### Requirement: pip 安装 LiteLLM Proxy
系统必须（SHALL）通过 `pip install 'litellm[proxy]'` 安装 LiteLLM 及其 Proxy 依赖。

#### Scenario: 安装 LiteLLM Proxy 包
- **WHEN** 用户在系统 Python 环境中执行 `pip install 'litellm[proxy]'`
- **THEN** LiteLLM 及 Proxy 所需的全部依赖安装成功，`litellm` 命令可用

### Requirement: 启动脚本
系统必须（SHALL）提供启动脚本，用于加载环境变量并启动 LiteLLM Proxy 服务。

#### Scenario: Windows PowerShell 启动脚本
- **WHEN** 用户查看项目根目录
- **THEN** 必须包含 `start_litellm.ps1` 脚本，该脚本从 `.env` 文件加载环境变量并执行 `litellm --config litellm_config.yaml`

#### Scenario: Linux/macOS Bash 启动脚本
- **WHEN** 用户查看项目根目录
- **THEN** 必须包含 `start_litellm.sh` 脚本，该脚本通过 `source .env` 或 `export` 加载环境变量并执行 `litellm --config litellm_config.yaml`

#### Scenario: 启动脚本启动服务
- **WHEN** 用户执行启动脚本
- **THEN** LiteLLM Proxy 服务启动，在 `http://localhost:4000` 上可访问

### Requirement: 环境变量配置
系统必须（SHALL）通过环境变量注入敏感配置，启动脚本从 `.env` 文件加载。

#### Scenario: 从 .env 文件加载 LITELLM_MASTER_KEY
- **WHEN** 启动脚本执行
- **THEN** 必须从 `.env` 文件读取 `LITELLM_MASTER_KEY` 并设置为环境变量，供 LiteLLM 使用

### Requirement: GitHub Copilot Token 本地存储
系统必须（SHALL）使用 LiteLLM 默认的本地 token 存储路径（`~/.config/github-copilot`）。

#### Scenario: 首次认证后 token 持久化
- **WHEN** 用户首次通过 OAuth Device Flow 完成 GitHub Copilot 认证
- **THEN** 认证 token 自动存储在本机 `~/.config/github-copilot` 目录，后续启动无需重新认证
