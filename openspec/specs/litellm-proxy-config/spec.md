## Requirements

### Requirement: LiteLLM 配置文件定义模型列表
系统必须（SHALL）提供 `litellm_config.yaml` 配置文件，其中 `model_list` 包含以 `github_copilot/` 为前缀路由的模型定义。

#### Scenario: 配置文件包含 OpenAI GA 模型
- **WHEN** 用户查看 `litellm_config.yaml` 的 `model_list`
- **THEN** 必须包含 `gpt-4.1`、`gpt-4o`、`gpt-5-mini`、`gpt-5.1`、`gpt-5.2` 模型，且每个模型的 `litellm_params.model` 使用 `github_copilot/` 前缀

#### Scenario: 配置文件包含 OpenAI Codex 模型
- **WHEN** 用户查看 `litellm_config.yaml` 的 `model_list`
- **THEN** 必须包含 `gpt-5.1-codex`、`gpt-5.1-codex-max`、`gpt-5.2-codex`、`gpt-5.3-codex` 模型

#### Scenario: 配置文件包含 OpenAI Preview 模型
- **WHEN** 用户查看 `litellm_config.yaml` 的 `model_list`
- **THEN** 必须包含 `gpt-5.1-codex-mini` 模型（Preview）

#### Scenario: 配置文件包含 Anthropic GA 模型
- **WHEN** 用户查看 `litellm_config.yaml` 的 `model_list`
- **THEN** 必须包含 `claude-haiku-4.5`、`claude-opus-4.5`、`claude-opus-4.6`、`claude-sonnet-4`、`claude-sonnet-4.5`、`claude-sonnet-4.6` 模型

#### Scenario: 配置文件包含 Anthropic Preview 模型
- **WHEN** 用户查看 `litellm_config.yaml` 的 `model_list`
- **THEN** 必须包含 `claude-opus-4.6-fast` 模型（Preview）

#### Scenario: 配置文件包含 Google 模型
- **WHEN** 用户查看 `litellm_config.yaml` 的 `model_list`
- **THEN** 必须包含 `gemini-2.5-pro`（GA）、`gemini-3-flash`（Preview）、`gemini-3-pro`（Preview）、`gemini-3.1-pro`（Preview）模型

#### Scenario: 配置文件不包含已下线模型
- **WHEN** 用户查看 `litellm_config.yaml` 的 `model_list`
- **THEN** 不得包含 `gpt-5` 和 `gpt-5-codex` 模型

#### Scenario: 配置文件包含 Embedding 模型
- **WHEN** 用户查看 `litellm_config.yaml` 的 `model_list`
- **THEN** 必须包含 `text-embedding-3-small` 和 `text-embedding-ada-002`，且 `model_info.mode` 设为 `embedding`

#### Scenario: 模型配置包含 Copilot 兼容头
- **WHEN** 用户查看任意模型的 `litellm_params`
- **THEN** 必须包含 `extra_headers`，其中 `Editor-Version` 为 `"vscode/1.96.0"`，`Copilot-Integration-Id` 为 `"vscode-chat"`

### Requirement: 通用设置配置
系统必须（SHALL）在 `litellm_config.yaml` 中配置 `general_settings` 和 `litellm_settings`。

#### Scenario: master_key 通过环境变量注入
- **WHEN** 用户查看 `general_settings`
- **THEN** `master_key` 必须设置为 `os.environ/LITELLM_MASTER_KEY`，通过环境变量注入

#### Scenario: litellm_settings 配置兼容性参数
- **WHEN** 用户查看 `litellm_settings`
- **THEN** `drop_params` 必须为 `true`，`num_retries` 必须为 `3`

### Requirement: 环境变量模板文件
系统必须（SHALL）提供 `.env.example` 文件，列出所有必需的环境变量及其说明。

#### Scenario: 环境变量模板包含 master_key
- **WHEN** 用户查看 `.env.example`
- **THEN** 必须包含 `LITELLM_MASTER_KEY` 变量及其示例值和说明
