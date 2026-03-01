## Context

当前 `litellm_config.yaml` 配置了 19 个模型（含 2 个 Embedding 模型），基于项目初始搭建时的 GitHub Copilot 模型列表。GitHub Copilot 已更新模型列表，新增了 Claude Opus 4.6、Claude Sonnet 4.6、GPT-5.2-Codex 等模型，同时 GPT-5 和 GPT-5-Codex 已下线。

Claude Code 启动脚本当前使用 `claude-sonnet-4` 作为主模型、`gpt-5-mini` 作为轻量模型，未做层级对齐。

## Goals / Non-Goals

**Goals:**
- 使 `litellm_config.yaml` 与 GitHub Copilot 最新模型列表完全同步
- 为 Claude Code 配置三个层级的最新模型（Sonnet/Opus/Haiku）

**Non-Goals:**
- 不更改 LiteLLM 的 general_settings 或 litellm_settings
- 不更改 Embedding 模型配置
- 不修改 LiteLLM 启动/停止/验证脚本

## Decisions

### 1. 模型命名规则

LiteLLM `model_name` 使用 GitHub Copilot 原始模型名（小写、连字符），对应关系：

| GitHub Copilot 名称 | model_name | litellm model |
|---|---|---|
| Claude Opus 4.6 | claude-opus-4.6 | github_copilot/claude-opus-4.6 |
| Claude Opus 4.6 (fast mode) | claude-opus-4.6-fast | github_copilot/claude-opus-4.6-fast |
| Claude Sonnet 4.6 | claude-sonnet-4.6 | github_copilot/claude-sonnet-4.6 |
| Gemini 3 Flash | gemini-3-flash | github_copilot/gemini-3-flash |
| Gemini 3.1 Pro | gemini-3.1-pro | github_copilot/gemini-3.1-pro |
| GPT-4o | gpt-4o | github_copilot/gpt-4o |
| GPT-5.2-Codex | gpt-5.2-codex | github_copilot/gpt-5.2-codex |
| GPT-5.3-Codex | gpt-5.3-codex | github_copilot/gpt-5.3-codex |

### 2. Claude Code 三层级模型选择

| 层级 | 环境变量 | 旧值 | 新值 | 理由 |
|---|---|---|---|---|
| 默认（Sonnet） | `ANTHROPIC_MODEL` | `claude-sonnet-4` | `claude-sonnet-4.6` | 最新 Sonnet，性能更强 |
| 轻量（Haiku） | `ANTHROPIC_DEFAULT_HAIKU_MODEL` | `gpt-5-mini` | `claude-haiku-4.5` | 使用 Claude 原生 Haiku 层级模型，而非 GPT |

Opus 层级（`claude-opus-4.6`）通过 Claude Code 的 `/model` 命令手动切换，不设为默认。

### 3. 模型分组保持现有结构

沿用现有的注释分组方式（OpenAI GA、OpenAI Preview、Anthropic GA、Anthropic Preview 等），新模型插入到对应分组。

## Risks / Trade-offs

- **[模型名称不确定]** 新模型的 LiteLLM `github_copilot/` 前缀后的名称可能与截图中显示名不完全一致 → 部署后通过健康检查验证，不通过的模型需调整名称
- **[Claude Code 兼容性]** Claude Code 可能不认识 LiteLLM 自定义的 `claude-sonnet-4.6` 模型名 → 已有 `drop_params: true` 缓解参数兼容问题，模型名通过 ANTHROPIC_MODEL 环境变量强制指定
