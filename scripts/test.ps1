# Runs backend unit tests with Maven
$ErrorActionPreference = "Stop"
$backendDir = Join-Path $PSScriptRoot "..\backend"

Set-Location $backendDir
if (-not (Get-Command mvn -ErrorAction SilentlyContinue)) {
    Write-Error "Apache Maven (mvn) is not installed or not on PATH."
    exit 1
}
mvn test
