# LiteLLM Copilot Gateway

通过 [LiteLLM](https://github.com/BerriAI/litellm) 代理，将 Claude Code、Cursor 等 AI 编程工具的请求路由到 GitHub Copilot API，使用 Copilot 订阅额度。

> **合规提示**：通过中间层将 AI 工具接入 Copilot API 并非 GitHub 官方支持的使用场景。使用前请自行评估 [GitHub Copilot 服务条款](https://docs.github.com/en/copilot)。

## 架构

```
Claude Code / Cursor → http://localhost:4000 → LiteLLM Proxy → GitHub Copilot API
```

## 支持的模型

| 类别 | 模型 |
|------|------|
| **Anthropic** | `claude-sonnet-4-6`、`claude-opus-4-6`、`claude-haiku-4-5` 等 |
| **OpenAI** | `gpt-4.1`、`gpt-4o`、`gpt-5-mini`、`gpt-5.1-codex` 等 |
| **Google** | `gemini-2.5-pro`、`gemini-3-pro`、`gemini-3-flash` 等 |
| **xAI** | `grok-code-fast-1` |

完整列表见 `litellm_config.yaml`（共 27 个模型）。

## 快速开始

### 1. 环境准备

```powershell
python -m venv .venv
.\.venv\Scripts\activate
pip install 'litellm[proxy]'
cp .env.example .env   # 编辑 .env 设置 LITELLM_MASTER_KEY
```

### 2. 启动代理

```powershell
.\start_litellm.ps1              # 前台运行
.\start_litellm.ps1 -Background  # 后台运行（日志输出到 logs/）
```

### 3. 验证

```powershell
python verify_litellm.py         # 三阶段检测：健康检查 → 模型列表 → 对话测试
```

### 4. 使用 Claude Code

项目已包含 `.claude/settings.json` 配置，在项目目录下直接运行：

```powershell
claude
```

或使用启动脚本（含连接检测）：

```powershell
.\start_claude_code.ps1          # Windows
./start_claude_code.sh           # Linux/macOS
```

详细配置说明见 [CLAUDE_CODE_SETUP.md](CLAUDE_CODE_SETUP.md)。

## 可选功能

| 脚本 | 功能 |
|------|------|
| `install_autostart.ps1` | 注册 Windows 开机自启任务 |
| `install_global_commands.ps1` | 将 `start-claude-code` 添加到全局 PATH |
| `stop_litellm.ps1` | 停止代理进程 |

## 项目结构

```
├── litellm_config.yaml          # 模型路由配置
├── .env.example                 # 环境变量模板
├── start_litellm.ps1 / .sh      # 启动代理
├── stop_litellm.ps1 / .sh       # 停止代理
├── start_claude_code.ps1 / .sh  # 启动 Claude Code
├── verify_litellm.py            # 代理验证脚本
├── CLAUDE_CODE_SETUP.md         # Claude Code 详细配置指南
└── openspec/                    # 变更管理（spec-driven 工作流）
```

## License

MIT
