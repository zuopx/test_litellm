## Context

当前项目需要一个统一的 AI 模型网关来代理各种 LLM 请求。GitHub Copilot 订阅提供了多种模型（OpenAI GPT、Anthropic Claude、Google Gemini、xAI Grok 等）的访问权限，但缺少标准化的 OpenAI 兼容 API 接口。

LiteLLM 是一个开源的 AI Gateway，支持 100+ 模型提供商，提供统一的 OpenAI 兼容接口。LiteLLM 已原生支持 `github_copilot/` 路由前缀，可以直接利用 GitHub Copilot 作为模型提供商。

约束条件：
- 需要有效的 GitHub Copilot 付费订阅
- 首次使用需通过 OAuth Device Flow 完成认证
- 部署环境需安装 Python 和 pip

## Goals / Non-Goals

**Goals:**
- 通过 pip 安装 LiteLLM 并使用 CLI 启动 Proxy 服务
- 配置 GitHub Copilot 作为唯一模型提供商，提供 chat completion 和 embedding 能力
- 涵盖主流模型：OpenAI GPT 系列（含 Codex）、Anthropic Claude 系列、Google Gemini、xAI Grok
- 通过 master_key 提供基本的访问控制
- 对外暴露标准 OpenAI 兼容 API（`/chat/completions`、`/embeddings`）

**Non-Goals:**
- 不搭建 PostgreSQL 数据库（不需要虚拟 key 管理、用户/团队预算管理等高级功能）
- 不配置负载均衡或多提供商容错（仅使用 GitHub Copilot 单一提供商）
- 不实现自定义回调、日志持久化或监控告警
- 不处理 SSL/TLS 证书配置（仅本地开发使用）

## Decisions

### 决策 1：使用 Python pip 安装 + CLI 部署

**选择**：pip install litellm[proxy] + litellm CLI

**理由**：
- 使用系统 Python 环境，无需额外安装 Docker
- 部署步骤简单直接：`pip install` → 设置环境变量 → `litellm --config`
- 适合本地开发和个人使用场景
- Copilot OAuth token 直接存储在本机，无需额外挂载

**备选方案**：Docker Compose → 需要安装 Docker，增加部署复杂度和资源消耗

### 决策 2：模型列表选型

**选择**：涵盖 GA（正式版）和主要 Public Preview 模型

**理由**：
- GA 模型稳定可靠，适合日常使用
- Public Preview 中的 Codex 系列和新版 GPT/Claude 具有实际使用价值
- 配置 `extra_headers` 模拟 VSCode 编辑器，确保与 Copilot API 兼容

**备选方案**：仅配置 GA 模型 → 限制太大，无法使用最新模型

### 决策 3：无数据库的轻量部署

**选择**：不配置 PostgreSQL，仅使用 master_key 进行访问控制

**理由**：
- 个人/小团队使用场景，不需要虚拟 key 管理
- 减少部署复杂度和资源消耗
- 后续如需数据库，可通过 `DATABASE_URL` 环境变量连接外部 PostgreSQL

**备选方案**：配置 Proxy + DB 完整版 → 对于当前需求过于复杂

### 决策 4：GitHub Copilot Token 存储

**选择**：使用 LiteLLM 默认的本地 token 存储路径

**理由**：
- Python 直接运行在本机，Copilot OAuth 认证后的 token 自动存储在 `~/.config/github-copilot` 目录
- 无需额外配置挂载或映射
- 可通过环境变量 `GITHUB_COPILOT_TOKEN_DIR` 自定义存储位置

### 决策 5：启用 drop_params 和 num_retries

**选择**：`drop_params: true`、`num_retries: 3`

**理由**：
- `drop_params: true`：自动丢弃提供商不支持的参数，提高兼容性
- `num_retries: 3`：网络波动时自动重试，提高可靠性

## Risks / Trade-offs

- **[GitHub Copilot API 配额限制]** → 受 GitHub Copilot 订阅计划的速率限制约束；如遇限制，需升级订阅或减少请求频率
- **[OAuth Token 过期]** → Copilot 的 access token 有有效期；LiteLLM 内置自动刷新机制，如失败需手动重新认证
- **[Public Preview 模型不稳定]** → Preview 模型可能随时下线或变更；如发生，需更新 `litellm_config.yaml` 中的模型列表
- **[无数据库的功能局限]** → 无法使用虚拟 key、用户/团队管理、用量统计等高级功能；后续可扩展加入 PostgreSQL
- **[首次认证需交互]** → 首次启动时终端会显示 Device Code 并引导在浏览器中完成认证；后续自动使用缓存 token
