# Starts a lightweight local static server for frontend/apaas-web
$ErrorActionPreference = "Stop"
$frontendDir = Join-Path $PSScriptRoot "..\frontend\apaas-web"
$port = 5500

Write-Host "Serving APAAS frontend from: $frontendDir"
Write-Host "Open http://127.0.0.1:$port/index.html in your browser."

if (Get-Command python -ErrorAction SilentlyContinue) {
    Set-Location $frontendDir
    python -m http.server $port --bind 127.0.0.1
} else {
    Write-Host "Python not found on PATH. Open $frontendDir\index.html directly or use VS Code Live Server."
}
