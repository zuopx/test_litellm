## Why

当前项目缺少统一的 AI 模型网关（proxy），无法对多种 LLM 进行统一管理、负载均衡和访问控制。GitHub Copilot 提供了丰富的模型目录（OpenAI、Anthropic、Google、xAI 等），但直接调用缺少标准化的 OpenAI 兼容接口。通过搭建 LiteLLM AI Gateway，可以利用 GitHub Copilot 订阅统一代理所有模型请求，并通过 Python pip 安装 + CLI 快速部署。

## What Changes

- 新增 LiteLLM Proxy 配置文件（`litellm_config.yaml`），以 GitHub Copilot 作为模型提供商，配置多种 chat/embedding 模型
- 新增启动脚本（`start_litellm.ps1` / `start_litellm.sh`），用于设置环境变量并启动 LiteLLM Proxy
- 新增环境变量配置文件模板（`.env.example`），定义 `LITELLM_MASTER_KEY` 等必要环境变量
- 提供模型列表，涵盖 OpenAI GPT 系列、Anthropic Claude 系列、Google Gemini、xAI Grok 以及 Embedding 模型

## Capabilities

### New Capabilities
- `litellm-proxy-config`: LiteLLM Proxy 配置文件，定义 GitHub Copilot 模型列表、通用设置和 litellm 参数
- `python-deployment`: Python pip 安装与 CLI 启动，包括依赖安装、环境变量配置和启动脚本

### Modified Capabilities
（无现有能力需要修改）

## Impact

- **新增文件**：`litellm_config.yaml`、`start_litellm.ps1`、`start_litellm.sh`、`.env.example`
- **依赖**：Python（系统环境）、pip、GitHub Copilot 有效订阅
- **API**：LiteLLM Proxy 将在 `http://localhost:4000` 上暴露 OpenAI 兼容的 `/chat/completions`、`/embeddings` 等端点
- **认证**：首次运行时需通过 GitHub OAuth Device Flow 完成 Copilot 认证；后续凭据会自动缓存
