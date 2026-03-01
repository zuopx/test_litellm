# Install Global Commands
# Adds the bin/ directory to user PATH so commands are available in any terminal
# Usage: .\install_global_commands.ps1

$ErrorActionPreference = "Stop"

$binDir = Join-Path $PSScriptRoot "bin"

Write-Host "Installing global commands..." -ForegroundColor Cyan
Write-Host "  Bin directory: $binDir" -ForegroundColor DarkGray
Write-Host ""

# Get current user PATH
$userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")

# Check if already in PATH
$pathEntries = $userPath -split ";"
$alreadyExists = $pathEntries | Where-Object { $_.TrimEnd("\") -eq $binDir.TrimEnd("\") }

if ($alreadyExists) {
    Write-Host "Global commands already installed. bin/ directory is in PATH." -ForegroundColor Yellow
} else {
    # Add to user PATH
    $newPath = "$userPath;$binDir"
    [System.Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Added bin/ directory to user PATH." -ForegroundColor Green
}

Write-Host ""
Write-Host "Available commands:" -ForegroundColor Cyan
Get-ChildItem -Path $binDir -Filter "*.cmd" -ErrorAction SilentlyContinue | ForEach-Object {
    Write-Host "  $($_.BaseName)" -ForegroundColor White
}
Write-Host ""
Write-Host "IMPORTANT: Restart your terminal for PATH changes to take effect." -ForegroundColor Yellow
Write-Host "To uninstall: .\uninstall_global_commands.ps1" -ForegroundColor DarkGray
