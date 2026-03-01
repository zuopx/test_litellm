# Uninstall Global Commands
# Removes the bin/ directory from user PATH
# Usage: .\uninstall_global_commands.ps1

$ErrorActionPreference = "Stop"

$binDir = Join-Path $PSScriptRoot "bin"

Write-Host "Uninstalling global commands..." -ForegroundColor Cyan

# Get current user PATH
$userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")

# Filter out the bin directory
$pathEntries = $userPath -split ";" | Where-Object { $_.TrimEnd("\") -ne $binDir.TrimEnd("\") -and $_ -ne "" }

$newPath = $pathEntries -join ";"

if ($newPath -eq $userPath) {
    Write-Host "bin/ directory not found in PATH. Nothing to remove." -ForegroundColor Yellow
} else {
    [System.Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Removed bin/ directory from user PATH." -ForegroundColor Green
}

Write-Host ""
Write-Host "IMPORTANT: Restart your terminal for PATH changes to take effect." -ForegroundColor Yellow
