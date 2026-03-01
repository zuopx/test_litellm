# Uninstall LiteLLM Autostart (Windows Task Scheduler)
# Removes the scheduled task for LiteLLM Proxy auto-start
# Usage: .\uninstall_autostart.ps1

$ErrorActionPreference = "Stop"

$taskName = "LiteLLM-Proxy"

Write-Host "Uninstalling LiteLLM autostart..." -ForegroundColor Cyan

$existingTask = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue

if ($existingTask) {
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
    Write-Host "Scheduled task '$taskName' removed." -ForegroundColor Green
} else {
    Write-Host "Scheduled task '$taskName' not found. Nothing to remove." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "LiteLLM will no longer start automatically on login." -ForegroundColor DarkGray
