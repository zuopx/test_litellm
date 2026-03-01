## ADDED Requirements

### Requirement: 项目级 Claude 配置文件
系统必须（SHALL）在项目根目录提供 `.claude/settings.json` 文件，通过 `env` 字段配置以下环境变量：
- `ANTHROPIC_BASE_URL`：LiteLLM 代理地址（`http://localhost:4000`）
- `ANTHROPIC_AUTH_TOKEN`：认证令牌（与 `LITELLM_MASTER_KEY` 一致）
- `ANTHROPIC_MODEL`：默认主模型（`claude-sonnet-4-6`）
- `ANTHROPIC_DEFAULT_HAIKU_MODEL`：默认轻量模型（`claude-haiku-4-5`）
- `DISABLE_NON_ESSENTIAL_MODEL_CALLS`：禁用非必要模型调用（`1`）
- `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC`：禁用非必要流量（`1`）

#### Scenario: 直接启动 Claude Code
- **WHEN** 用户在项目目录下直接运行 `claude` 命令
- **THEN** Claude Code 自动加载 `.claude/settings.json` 中的环境变量，通过 LiteLLM 代理连接后端

#### Scenario: 配置文件格式正确
- **WHEN** 检查 `.claude/settings.json` 文件内容
- **THEN** 文件为合法 JSON，包含 `env` 对象，其中每个键为环境变量名，值为字符串类型

### Requirement: 配置文件安全排除
`.claude/settings.json` 必须（SHALL）被 `.gitignore` 排除在版本控制之外，因为文件包含认证令牌等敏感信息。

#### Scenario: Git 不跟踪配置文件
- **WHEN** 用户运行 `git status`
- **THEN** `.claude/settings.json` 不会出现在未跟踪文件或已修改文件列表中
