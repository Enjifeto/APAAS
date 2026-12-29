
# ============================================
# APAAS - Backend Runner
# File: scripts/run-backend.ps1
# ============================================

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "       APAAS BACKEND STARTER" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host ""

# Get APAAS project root directory
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$BackendPath = Join-Path $ProjectRoot "backend"

# Check backend directory
if (-not (Test-Path $BackendPath)) {
    Write-Host "ERROR: Backend directory not found." -ForegroundColor Red
    exit 1
}

Set-Location $BackendPath

# Check Java installation
if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    Write-Host "ERROR: Java is not installed or not in PATH." -ForegroundColor Red
    exit 1
}

Write-Host "Java version:" -ForegroundColor Cyan
java -version

# Detect Maven project
if (Test-Path "pom.xml") {

    Write-Host ""
    Write-Host "Maven project detected." -ForegroundColor Yellow

    if (Test-Path "mvnw.cmd") {
        Write-Host "Starting backend with Maven Wrapper..." -ForegroundColor Green
        & .\mvnw.cmd spring-boot:run
    }
    elseif (Get-Command mvn -ErrorAction SilentlyContinue) {
        Write-Host "Starting backend with Maven..." -ForegroundColor Green
        mvn spring-boot:run
    }
    else {
        Write-Host "ERROR: Maven is not installed and no Maven Wrapper exists." -ForegroundColor Red
        exit 1
    }
}

# Detect Gradle project
elseif ((Test-Path "build.gradle") -or (Test-Path "build.gradle.kts")) {

    Write-Host ""
    Write-Host "Gradle project detected." -ForegroundColor Yellow

    if (Test-Path "gradlew.bat") {
        Write-Host "Starting backend with Gradle Wrapper..." -ForegroundColor Green
        & .\gradlew.bat bootRun
    }
    elseif (Get-Command gradle -ErrorAction SilentlyContinue) {
        Write-Host "Starting backend with Gradle..." -ForegroundColor Green
        gradle bootRun
    }
    else {
        Write-Host "ERROR: Gradle is not installed and no Gradle Wrapper exists." -ForegroundColor Red
        exit 1
    }
}

else {
    Write-Host "ERROR: No Maven or Gradle build file found." -ForegroundColor Red
    Write-Host "Expected pom.xml or build.gradle." -ForegroundColor Yellow
    exit 1
}

