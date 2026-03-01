# LiteLLM Proxy Startup Script (Windows PowerShell)
# Usage: .\start_litellm.ps1
# Usage (background with log): .\start_litellm.ps1 -Background

param(
    [switch]$Background
)

$ErrorActionPreference = "Stop"

# Load environment variables from .env
$envFile = Join-Path $PSScriptRoot ".env"
if (Test-Path $envFile) {
    Get-Content $envFile | ForEach-Object {
        $line = $_.Trim()
        if ($line -and -not $line.StartsWith("#")) {
            $parts = $line -split "=", 2
            if ($parts.Length -eq 2) {
                $key = $parts[0].Trim()
                $value = $parts[1].Trim()
                [System.Environment]::SetEnvironmentVariable($key, $value, "Process")
                Write-Host "  Loaded: $key" -ForegroundColor DarkGray
            }
        }
    }
    Write-Host "Environment variables loaded from .env" -ForegroundColor Green
} else {
    Write-Host "Warning: .env file not found. Copy .env.example to .env and configure it." -ForegroundColor Yellow
    Write-Host "  cp .env.example .env" -ForegroundColor Yellow
    exit 1
}

# Ensure logs directory exists
$logsDir = Join-Path $PSScriptRoot "logs"
if (-not (Test-Path $logsDir)) {
    New-Item -ItemType Directory -Path $logsDir -Force | Out-Null
}

$configPath = Join-Path $PSScriptRoot "litellm_config.yaml"

# Start LiteLLM Proxy
Write-Host ""
Write-Host "Starting LiteLLM Proxy..." -ForegroundColor Cyan
Write-Host "  Config: $configPath" -ForegroundColor DarkGray
Write-Host "  URL:    http://localhost:4000" -ForegroundColor DarkGray

if ($Background) {
    $logFile = Join-Path $logsDir "litellm.log"
    Write-Host "  Log:    $logFile" -ForegroundColor DarkGray
    Write-Host "  Mode:   Background" -ForegroundColor DarkGray
    Write-Host ""
    $litellmExe = Join-Path $PSScriptRoot ".venv\Scripts\litellm.exe"
    Start-Process -FilePath $litellmExe -ArgumentList "--config", $configPath -WindowStyle Hidden -RedirectStandardOutput $logFile -RedirectStandardError (Join-Path $logsDir "litellm-error.log")
    Write-Host "LiteLLM Proxy started in background." -ForegroundColor Green
} else {
    Write-Host ""
    litellm --config $configPath
}
