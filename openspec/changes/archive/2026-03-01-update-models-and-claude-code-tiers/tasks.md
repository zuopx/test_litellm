## 1. 更新 litellm_config.yaml 模型列表

- [x] 1.1 移除已下线模型：`gpt-5`、`gpt-5-codex`
- [x] 1.2 新增 Anthropic 模型：`claude-opus-4.6`、`claude-opus-4.6-fast`（Preview）、`claude-sonnet-4.6`
- [x] 1.3 新增 Google 模型：`gemini-3-flash`（Preview）、`gemini-3.1-pro`（Preview）
- [x] 1.4 新增 OpenAI 模型：`gpt-4o`、`gpt-5.2-codex`、`gpt-5.3-codex`

## 2. 更新 Claude Code 模型配置

- [x] 2.1 修改 `start_claude_code.ps1`：`ANTHROPIC_MODEL` 改为 `claude-sonnet-4.6`，`ANTHROPIC_DEFAULT_HAIKU_MODEL` 改为 `claude-haiku-4.5`
- [x] 2.2 修改 `start_claude_code.sh`：同步更新模型配置
- [x] 2.3 修改 `CLAUDE_CODE_SETUP.md`：更新环境变量说明、`settings.json` 示例和可切换模型表格

## 3. 验证

- [x] 3.1 启动 LiteLLM 服务，运行 `verify_litellm.py` 确认新模型已加载
- [x] 3.2 运行 `start_claude_code.ps1`，确认 Claude Code 使用 `claude-sonnet-4.6` 作为默认模型
