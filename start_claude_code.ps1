# Claude Code Startup Script (Windows PowerShell)
# Configures environment variables to route Claude Code through LiteLLM Proxy
# Usage: .\start_claude_code.ps1
# Can be called from any directory via the global command: start-claude-code

# --- Configuration ---
$LITELLM_URL = "http://localhost:4000"
$MODEL = "claude-sonnet-4-6"
$HAIKU_MODEL = "claude-haiku-4-5"

# --- Load .env for LITELLM_MASTER_KEY ---
$envFile = Join-Path $PSScriptRoot ".env"
if (Test-Path $envFile) {
    $authToken = $null
    Get-Content $envFile | ForEach-Object {
        $line = $_.Trim()
        if ($line -and -not $line.StartsWith("#")) {
            $parts = $line -split "=", 2
            if ($parts.Length -eq 2 -and $parts[0].Trim() -eq "LITELLM_MASTER_KEY") {
                $authToken = $parts[1].Trim()
            }
        }
    }
    if (-not $authToken) {
        $authToken = "sk-change-me-to-a-secure-key"
    }
} else {
    $authToken = "sk-change-me-to-a-secure-key"
}

# --- LiteLLM Connectivity Check ---
Write-Host "Checking LiteLLM Proxy at $LITELLM_URL ..." -ForegroundColor Cyan

try {
    $response = Invoke-WebRequest -Uri "$LITELLM_URL/health/readiness" -TimeoutSec 5 -UseBasicParsing -ErrorAction Stop
    if ($response.StatusCode -eq 200) {
        Write-Host "  LiteLLM Proxy is reachable" -ForegroundColor Green
    }
} catch {
    Write-Host ""
    Write-Host "ERROR: LiteLLM Proxy is not reachable at $LITELLM_URL" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please start LiteLLM first:" -ForegroundColor Yellow
    Write-Host "  .\start_litellm.ps1" -ForegroundColor White
    Write-Host ""
    exit 1
}

# --- Set Environment Variables ---
Write-Host "Setting environment variables..." -ForegroundColor Cyan

$env:ANTHROPIC_BASE_URL = $LITELLM_URL
# Loaded from .env (LITELLM_MASTER_KEY) or fallback
$env:ANTHROPIC_AUTH_TOKEN = $authToken
$env:ANTHROPIC_MODEL = $MODEL
$env:ANTHROPIC_DEFAULT_HAIKU_MODEL = $HAIKU_MODEL
$env:DISABLE_NON_ESSENTIAL_MODEL_CALLS = "1"
$env:CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1"

Write-Host "  ANTHROPIC_BASE_URL         = $env:ANTHROPIC_BASE_URL" -ForegroundColor DarkGray
Write-Host "  ANTHROPIC_MODEL            = $env:ANTHROPIC_MODEL" -ForegroundColor DarkGray
Write-Host "  ANTHROPIC_DEFAULT_HAIKU_MODEL = $env:ANTHROPIC_DEFAULT_HAIKU_MODEL" -ForegroundColor DarkGray
Write-Host ""

# --- Launch Claude Code ---
Write-Host "Starting Claude Code..." -ForegroundColor Green
Write-Host ""

claude
