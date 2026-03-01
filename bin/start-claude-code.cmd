@echo off
REM Start Claude Code via LiteLLM Proxy
REM This wrapper allows calling start-claude-code from any directory
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "D:\project\ai\test_litellm\start_claude_code.ps1" %*
