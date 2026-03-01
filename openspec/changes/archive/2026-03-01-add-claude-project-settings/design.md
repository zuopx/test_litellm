## Context

当前项目使用 LiteLLM Proxy 作为 AI 网关，将 Claude Code 请求路由到 GitHub Copilot 后端。Claude Code 需要 6 个环境变量来连接代理。目前通过 `start_claude_code.ps1` / `start_claude_code.sh` 脚本在启动前注入这些变量。

Claude Code 原生支持项目级 `.claude/settings.json` 配置文件，其中 `env` 字段可以持久化环境变量。在项目目录中放置此文件后，用户在该目录下直接运行 `claude` 即可自动加载配置。

## Goals / Non-Goals

**Goals:**
- 创建 `.claude/settings.json`，持久化所有 LiteLLM 代理相关环境变量
- 确保敏感信息（认证令牌）不被提交到版本控制
- 更新文档说明新的配置方式

**Non-Goals:**
- 不删除现有启动脚本（保留作为备选方案，脚本额外提供连接检测功能）
- 不修改 LiteLLM 代理的配置或模型列表

## Decisions

### 决策 1：模型名称使用 LiteLLM model_name（不带 `github_copilot/` 前缀）

环境变量中的模型名称使用 LiteLLM 注册的 `model_name`（如 `claude-sonnet-4-6`），而非带后端前缀的 `github_copilot/claude-sonnet-4.6`。

**理由：** LiteLLM Proxy 负责路由和前缀映射，客户端只需使用注册名称。这与现有启动脚本保持一致。

### 决策 2：`.claude/settings.json` 加入 `.gitignore`

由于文件包含 `ANTHROPIC_AUTH_TOKEN`（即 LiteLLM Master Key），属于敏感信息，必须排除在版本控制之外。

**备选方案：** 使用 `.claude/settings.json` 引用外部环境变量——但 Claude Code 的 `env` 字段只支持字面值，不支持变量引用。

### 决策 3：使用 `localhost` 而非 `0.0.0.0`

`ANTHROPIC_BASE_URL` 使用 `http://localhost:4000`，与现有脚本和文档保持一致。

## Risks / Trade-offs

- **风险：** `.claude/settings.json` 包含硬编码密钥 → **缓解：** 通过 `.gitignore` 排除，文档中说明安全注意事项
- **权衡：** 项目级配置与启动脚本两种方式并存 → 文档中明确说明两种方式的适用场景和差异（脚本提供连接检测，settings.json 更便捷）
