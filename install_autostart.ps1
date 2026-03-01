# Install LiteLLM Autostart (Windows Task Scheduler)
# Registers a scheduled task to start LiteLLM Proxy on user login
# Usage: .\install_autostart.ps1

$ErrorActionPreference = "Stop"

$taskName = "LiteLLM-Proxy"
$scriptPath = Join-Path $PSScriptRoot "start_litellm.ps1"

Write-Host "Installing LiteLLM autostart..." -ForegroundColor Cyan
Write-Host "  Task Name: $taskName" -ForegroundColor DarkGray
Write-Host "  Script:    $scriptPath" -ForegroundColor DarkGray
Write-Host ""

# Build scheduled task components
$action = New-ScheduledTaskAction `
    -Execute "powershell.exe" `
    -Argument "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$scriptPath`" -Background" `
    -WorkingDirectory $PSScriptRoot

$trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME

$settings = New-ScheduledTaskSettingsSet `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -StartWhenAvailable `
    -ExecutionTimeLimit (New-TimeSpan -Hours 0)

# Check if task already exists
$existingTask = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue

if ($existingTask) {
    Write-Host "Updating existing scheduled task..." -ForegroundColor Yellow
    Set-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings | Out-Null
    Write-Host "Scheduled task updated." -ForegroundColor Green
} else {
    Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings -Description "Auto-start LiteLLM Proxy on user login" | Out-Null
    Write-Host "Scheduled task registered." -ForegroundColor Green
}

Write-Host ""
Write-Host "LiteLLM will start automatically on next login." -ForegroundColor Green
Write-Host "To start now:   .\start_litellm.ps1" -ForegroundColor DarkGray
Write-Host "To uninstall:   .\uninstall_autostart.ps1" -ForegroundColor DarkGray
