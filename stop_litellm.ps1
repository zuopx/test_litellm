# LiteLLM Proxy Stop Script (Windows PowerShell)
# Usage: .\stop_litellm.ps1

$ErrorActionPreference = "SilentlyContinue"

Write-Host "Searching for LiteLLM Proxy processes..." -ForegroundColor Cyan

# Find litellm related processes (python processes with litellm in command line)
$litellmProcesses = Get-CimInstance Win32_Process | Where-Object {
    $_.CommandLine -and $_.CommandLine -match "litellm" -and $_.CommandLine -match "python"
}

if (-not $litellmProcesses -or $litellmProcesses.Count -eq 0) {
    Write-Host "No running LiteLLM processes found" -ForegroundColor Yellow
    exit 0
}

Write-Host "Found $($litellmProcesses.Count) LiteLLM process(es):" -ForegroundColor Green

foreach ($proc in $litellmProcesses) {
    Write-Host "  PID: $($proc.ProcessId) | $($proc.CommandLine)" -ForegroundColor DarkGray

    $process = Get-Process -Id $proc.ProcessId -ErrorAction SilentlyContinue
    if ($process) {
        $process | Stop-Process
        Write-Host "  > Sent termination signal (PID: $($proc.ProcessId))" -ForegroundColor Green
    }
}

# Wait for processes to exit
Start-Sleep -Seconds 2

$remaining = $litellmProcesses | ForEach-Object {
    Get-Process -Id $_.ProcessId -ErrorAction SilentlyContinue
} | Where-Object { $_ }

if ($remaining) {
    Write-Host ""
    Write-Host "Some processes still running, force killing..." -ForegroundColor Yellow
    foreach ($proc in $remaining) {
        $proc | Stop-Process -Force
        Write-Host "  > Force killed (PID: $($proc.Id))" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "LiteLLM Proxy stopped" -ForegroundColor Green
