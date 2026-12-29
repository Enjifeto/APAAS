
# ============================================
# APAAS - Frontend Runner
# File: scripts/run-frontend.ps1
# ============================================

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "       APAAS FRONTEND STARTER" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host ""

# Get APAAS project root
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$FrontendPath = Join-Path $ProjectRoot "frontend"
$PublicPath = Join-Path $FrontendPath "public"

# Check frontend directory
if (-not (Test-Path $FrontendPath)) {
    Write-Host "ERROR: Frontend directory not found." -ForegroundColor Red
    exit 1
}

# Check public homepage
if (-not (Test-Path (Join-Path $PublicPath "index.html"))) {
    Write-Host "ERROR: frontend/public/index.html not found." -ForegroundColor Red
    exit 1
}

# Check Python
$PythonCommand = Get-Command python -ErrorAction SilentlyContinue

if (-not $PythonCommand) {
    $PythonCommand = Get-Command py -ErrorAction SilentlyContinue
}

if (-not $PythonCommand) {
    Write-Host "ERROR: Python is not installed or not in PATH." -ForegroundColor Red
    Write-Host "Install Python or use VS Code Live Server." -ForegroundColor Yellow
    exit 1
}

# Set frontend server port
$Port = 5500

Write-Host "Frontend directory: $FrontendPath" -ForegroundColor Cyan
Write-Host "Starting frontend server..." -ForegroundColor Green
Write-Host ""
Write-Host "Open your browser at:" -ForegroundColor Yellow
Write-Host "http://localhost:$Port/public/" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press CTRL + C to stop the server." -ForegroundColor Yellow
Write-Host ""

# Start server from project root
Set-Location $ProjectRoot

if ($PythonCommand.Name -eq "py.exe" -or $PythonCommand.Name -eq "py") {
    & py -m http.server $Port --bind 127.0.0.1
}
else {
    & python -m http.server $Port --bind 127.0.0.1
}

