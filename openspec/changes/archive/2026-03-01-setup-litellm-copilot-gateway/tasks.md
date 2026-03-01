## 1. LiteLLM Proxy 配置文件

- [x] 1.1 创建 `litellm_config.yaml`，配置 `model_list` 包含 OpenAI GA 模型（gpt-4.1、gpt-5、gpt-5-mini），均使用 `github_copilot/` 前缀和 `extra_headers`
- [x] 1.2 追加 OpenAI Public Preview 模型（gpt-5-codex、gpt-5.1、gpt-5.1-codex、gpt-5.1-codex-mini、gpt-5.1-codex-max、gpt-5.2）
- [x] 1.3 追加 Anthropic 模型（claude-haiku-4.5、claude-opus-4-5、claude-sonnet-4、claude-sonnet-4.5）
- [x] 1.4 追加 Google 模型（gemini-2.5-pro、gemini-3-pro）
- [x] 1.5 追加 xAI 模型（grok-code-fast-1）和 Fine-tuned 模型（raptor-mini）
- [x] 1.6 追加 Embedding 模型（text-embedding-3-small、text-embedding-ada-002），设置 `model_info.mode: embedding`
- [x] 1.7 配置 `general_settings.master_key` 为 `os.environ/LITELLM_MASTER_KEY`
- [x] 1.8 配置 `litellm_settings`：`drop_params: true`、`num_retries: 3`

## 2. 环境变量模板

- [x] 2.1 创建 `.env.example` 文件，包含 `LITELLM_MASTER_KEY` 变量及示例值和注释说明

## 3. Python 部署

- [x] 3.1 执行 `pip install 'litellm[proxy]'` 安装 LiteLLM 及 Proxy 依赖
- [x] 3.2 创建 `start_litellm.ps1`（Windows PowerShell 启动脚本），加载 `.env` 环境变量并执行 `litellm --config litellm_config.yaml`
- [x] 3.3 创建 `start_litellm.sh`（Linux/macOS 启动脚本），加载 `.env` 环境变量并执行 `litellm --config litellm_config.yaml`

## 4. 验证

- [x] 4.1 执行启动脚本启动 LiteLLM Proxy 服务，确认服务在 `http://localhost:4000` 上正常运行
- [x] 4.2 完成 GitHub Copilot OAuth Device Flow 认证（终端会显示 device code）
- [x] 4.3 发送测试请求到 `http://localhost:4000/chat/completions`，验证模型可用
