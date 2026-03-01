## Context

项目已搭建 LiteLLM AI Gateway，以 GitHub Copilot 作为模型提供商，运行在 `localhost:4000`。现有 19 个模型已配置（含 Anthropic Claude 系列：`claude-sonnet-4`、`claude-sonnet-4.5`、`claude-opus-4-5`、`claude-haiku-4.5`）。

Claude Code 支持通过环境变量将请求重定向到自定义 API 端点。我们利用这一特性，让 Claude Code → LiteLLM（本地代理） → GitHub Copilot API，从而复用 Copilot 订阅额度。

## Goals / Non-Goals

**Goals:**
- 提供一键启动脚本，自动配置环境变量并启动 Claude Code
- 提供配置说明文档，支持用户持久化配置
- 确保 Claude Code 功能完整可用（主模型 + 轻量模型）

**Non-Goals:**
- 不修改现有 LiteLLM 配置或模型列表
- 不负责 Claude Code CLI 的安装（假设用户已安装）
- 不实现 LiteLLM 自动启动（用户需先手动运行 `start_litellm.ps1`）

## Decisions

### 1. 主模型选择：`claude-sonnet-4`

Claude Code 的 `ANTHROPIC_MODEL` 设为 `claude-sonnet-4`。

理由：
- Claude Sonnet 4 在编程任务中性能优秀，响应速度适中
- 已在 `litellm_config.yaml` 中配置且健康检查通过
- 替代方案 `claude-opus-4-5` 更强但响应较慢且配额消耗更大

### 2. 轻量模型选择：`gpt-5-mini`

Claude Code 的 `ANTHROPIC_DEFAULT_HAIKU_MODEL` 设为 `gpt-5-mini`。

理由：
- Claude Code 用轻量模型处理非关键任务（如文件摘要、简单分类）
- `gpt-5-mini` 速度快、成本低，适合这类场景
- 替代方案 `claude-haiku-4.5` 也可用，但 GPT-5-mini 在快速响应方面更优

### 3. 配置方式：启动脚本 + 配置文档双轨

提供两种配置方式：
- **启动脚本**（`start_claude_code.ps1` / `.sh`）：设置环境变量后启动 `claude`，适合快速使用
- **配置文档**（`CLAUDE_CODE_SETUP.md`）：说明如何写入 `~/.claude/settings.json`，适合长期使用

理由：启动脚本即开即用，但每次需要运行；`settings.json` 一次配置永久生效，两者互补。

### 4. `ANTHROPIC_AUTH_TOKEN` 使用占位值

设为 `sk-copilot-proxy`（任意非空字符串）。

理由：Claude Code 要求此值非空才能启动，但 LiteLLM 不使用此 token 进行认证（Copilot 有独立的 OAuth 认证流程）。

## Risks / Trade-offs

- **[合规风险]** 通过 LiteLLM 将 Claude Code 接入 Copilot API 并非 GitHub 官方支持的使用方式 → 用户需自行评估 GitHub Copilot 服务条款，文档中需包含风险提示
- **[模型兼容性]** Claude Code 可能发送 Anthropic 特有参数，Copilot API 不认识 → 已在 `litellm_config.yaml` 中启用 `drop_params: true` 缓解
- **[服务依赖]** Claude Code 启动前需要 LiteLLM Proxy 已在运行 → 启动脚本中增加连接检测，提示用户先启动 LiteLLM
