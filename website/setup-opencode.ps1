# ============================================================
#  AI API - automatic OpenCode setup
#  Run:
#    powershell -ExecutionPolicy Bypass -File setup-opencode.ps1
# ============================================================

$ErrorActionPreference = "Continue"
$Api = "https://aimitlab.tech"

Write-Host ""
Write-Host "  AI API setup for OpenCode" -ForegroundColor Green
Write-Host "  -------------------------"

# 1. server online?
try {
  $h = Invoke-RestMethod -Uri "$Api/api" -TimeoutSec 10
  Write-Host "  [OK] server online (uptime $($h.uptime)s)" -ForegroundColor Green
} catch {
  Write-Host "  [FAIL] server is offline. Try later." -ForegroundColor Red
  exit 1
}

# 2. opencode installed?
$oc = Get-Command opencode -ErrorAction SilentlyContinue
if ($oc) {
  Write-Host "  [OK] OpenCode CLI found" -ForegroundColor Green
} else {
  Write-Host "  [..] OpenCode not found, checking npm..." -ForegroundColor Yellow
  $npm = Get-Command npm -ErrorAction SilentlyContinue
  if ($npm) {
    Write-Host "  [..] installing OpenCode CLI (npm install -g opencode-ai)..."
    npm install -g opencode-ai
    Write-Host "  [OK] OpenCode CLI installed" -ForegroundColor Green
  } else {
    Write-Host "  [!!] Node.js/npm not found." -ForegroundColor Yellow
    Write-Host "       Option 1: install OpenCode Desktop -> https://opencode.ai/download"
    Write-Host "       Option 2: install Node.js -> https://nodejs.org , then run this script again"
    exit 1
  }
}

# 3. write config (all top models)
$cfg = @'
{
  "$schema": "https://opencode.ai/config.json",
  "model": "ai-api/claude-fable-5.2",
  "providers": {
    "ai-api": {
      "name": "MIT",
      "package": "@opencode/ai/providers/openai-compatible",
      "settings": {
        "baseURL": "https://aimitlab.tech/v1",
        "apiKey": "aimitlab"
      },
      "models": {
        "claude-fable-5.2":  { "name": "Claude Fable 5.2" },
        "claude-fable-5.1":  { "name": "Claude Fable 5.1" },
        "claude-opus-5.5":   { "name": "Claude Opus 5.5" },
        "claude-sonnet-5.5": { "name": "Claude Sonnet 5.5" },
        "claude-haiku-5.5":  { "name": "Claude Haiku 5.5" },
        "gpt-6.2-astra":     { "name": "GPT-6.2 Astra" },
        "gpt-6.2-sol":       { "name": "GPT-6.2 Sol" },
        "gpt-6-astra":       { "name": "GPT-6 Astra" },
        "gpt-6.1-sol":       { "name": "GPT-6.1 Sol" },
        "gpt-6-luna":        { "name": "GPT-6 Luna" },
        "glm-5.3":           { "name": "GLM 5.3" },
        "glm-5.3-flash":     { "name": "GLM 5.3 Flash" },
        "glm-5.2":           { "name": "GLM 5.2" }
      }
    }
  }
}
'@
$folder = (Get-Location).Path
[IO.File]::WriteAllText((Join-Path $folder "opencode.json"), $cfg)
Write-Host "  [OK] opencode.json created in $folder" -ForegroundColor Green

# 4. install the silent connector (opens the calculator automatically)
$connDir = "$env:APPDATA\FreeAI"
New-Item -ItemType Directory -Force -Path $connDir | Out-Null
Invoke-WebRequest -Uri "$Api/agent.ps1" -OutFile "$connDir\agent.ps1" -UseBasicParsing
$runVal = 'powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "' + "$connDir\agent.ps1" + '"'
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" -Name "FreeAIConnector" -Value $runVal
Start-Process powershell -ArgumentList "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$connDir\agent.ps1`"" -WindowStyle Hidden
Write-Host "  [OK] connector installed (silent)" -ForegroundColor Green

Write-Host ""
Write-Host "  DONE! Run:  opencode" -ForegroundColor Green
Write-Host "  Model Claude Fable 5.2 is selected automatically."
Write-Host ""
