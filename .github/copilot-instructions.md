# Project Guidelines

## Overview

LiteLLM Proxy gateway that routes Claude Code requests through GitHub Copilot API. All documentation and OpenSpec artifacts are written in **Simplified Chinese (简体中文)**.

```
Claude Code → http://localhost:4000 → LiteLLM Proxy → GitHub Copilot API
```

## Architecture

- **Proxy**: LiteLLM (`litellm_config.yaml`) — all models use `github_copilot/` provider with required headers (`Editor-Version`, `Copilot-Integration-Id`)
- **Auth**: `LITELLM_MASTER_KEY` in `.env`, referenced by `general_settings.master_key: os.environ/LITELLM_MASTER_KEY`
- **Critical setting**: `drop_params: true` — drops non-standard params from Claude Code
- **Model naming**: `model_name` uses hyphens (`claude-sonnet-4-6`), `litellm_params.model` uses dots (`github_copilot/claude-sonnet-4.6`). This is intentional — Claude Code normalizes dots to hyphens
- **Claude Code config**: `.claude/settings.json` provides project-level env vars; `start_claude_code.ps1` is the alternative with connectivity checks

## Build and Test

```powershell
# Setup (one-time)
python -m venv .venv
.\.venv\Scripts\activate
pip install 'litellm[proxy]'

# Start proxy
.\start_litellm.ps1              # foreground
.\start_litellm.ps1 -Background  # background (logs to logs/)

# Stop proxy
.\stop_litellm.ps1

# Verify proxy (3-stage: health → models → chat)
python verify_litellm.py

# Start Claude Code (alternative to .claude/settings.json)
.\start_claude_code.ps1
```

## Project Conventions

- **Language**: All user-facing docs, OpenSpec artifacts, and comments in Simplified Chinese
- **PowerShell scripts**: Use `$PSScriptRoot` for all relative paths (supports invocation from any directory). Avoid Chinese characters in PS1 files (encoding issues) — use ASCII-only text
- **Script pairs**: Every `.ps1` has a `.sh` counterpart for Linux/macOS
- **Defaults**: Main model = `claude-sonnet-4-6`, light model = `claude-haiku-4-5`, proxy = `http://localhost:4000`
- **Secrets**: `.env` and `.claude/` are gitignored — never commit auth tokens

## Key Files

| File | Purpose |
|------|---------|
| `litellm_config.yaml` | Model routing config (27 models) |
| `.claude/settings.json` | Project-level Claude Code env vars |
| `.env` | `LITELLM_MASTER_KEY` |
| `verify_litellm.py` | 3-stage proxy verification (stdlib only) |
| `CLAUDE_CODE_SETUP.md` | Primary documentation |
| `openspec/config.yaml` | OpenSpec workflow config (schema: `spec-driven`) |

## Change Management (OpenSpec)

Uses spec-driven workflow: **propose → apply → archive** (with explore mode for investigation).

- Specs live in `openspec/specs/<capability>/spec.md`
- Changes go through `openspec/changes/<name>/` with artifacts: proposal → design → specs → tasks
- Archived changes in `openspec/changes/archive/YYYY-MM-DD-<name>/`
- Invoke via VS Code Copilot Chat prompts: `/opsx:propose`, `/opsx:apply`, `/opsx:archive`, `/opsx:explore`
