## MODIFIED Requirements

### Requirement: 配置说明文档
系统必须（SHALL）提供 `CLAUDE_CODE_SETUP.md` 文档，包含以下内容：
- 环境变量说明和持久化配置示例，反映最新的模型名称（`ANTHROPIC_MODEL` 默认值为 `claude-sonnet-4.6`，`ANTHROPIC_DEFAULT_HAIKU_MODEL` 默认值为 `claude-haiku-4.5`）
- 可切换模型表格包含最新的 Anthropic 模型列表
- **项目级配置方式说明**：介绍通过 `.claude/settings.json` 配置环境变量的方法，以及与启动脚本方式的对比

#### Scenario: 用户查阅文档配置持久化
- **WHEN** 用户按照文档将配置写入 `~/.claude/settings.json`
- **THEN** 配置示例中 `ANTHROPIC_MODEL` 为 `claude-sonnet-4.6`，`ANTHROPIC_DEFAULT_HAIKU_MODEL` 为 `claude-haiku-4.5`

#### Scenario: 用户查阅项目级配置说明
- **WHEN** 用户查阅 `CLAUDE_CODE_SETUP.md` 的项目级配置章节
- **THEN** 文档说明 `.claude/settings.json` 的配置方法、环境变量列表，以及与启动脚本方式的差异（脚本提供连接检测，settings.json 更便捷）
