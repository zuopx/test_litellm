## 1. 启动脚本

- [x] 1.1 创建 `start_claude_code.ps1`（Windows），设置环境变量 `ANTHROPIC_BASE_URL`、`ANTHROPIC_AUTH_TOKEN`、`ANTHROPIC_MODEL`、`ANTHROPIC_DEFAULT_HAIKU_MODEL`、`DISABLE_NON_ESSENTIAL_MODEL_CALLS`、`CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC`
- [x] 1.2 在 `start_claude_code.ps1` 中实现 LiteLLM 连接检测，不可达时提示先启动 LiteLLM 并退出
- [x] 1.3 创建 `start_claude_code.sh`（Linux/macOS），功能与 PowerShell 版一致

## 2. 配置说明文档

- [x] 2.1 创建 `CLAUDE_CODE_SETUP.md`，包含前置条件、环境变量说明、快速启动步骤
- [x] 2.2 在文档中添加 `~/.claude/settings.json` 持久化配置示例
- [x] 2.3 在文档中添加常见问题排查指南

## 3. 验证

- [x] 3.1 启动 LiteLLM 服务后运行 `start_claude_code.ps1`，确认 Claude Code 正常启动并可对话
- [x] 3.2 在 LiteLLM 未启动时运行脚本，确认显示错误提示并退出
