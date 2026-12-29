
# ============================================
# APAAS - Project Test Script
# File: scripts/test.ps1
# ============================================

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "          APAAS PROJECT TEST" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host ""

$ProjectRoot = Split-Path -Parent $PSScriptRoot

$Passed = 0
$Failed = 0
$Warnings = 0

function Test-ProjectItem {
    param (
        [string]$RelativePath,
        [string]$Description
    )

    $FullPath = Join-Path $ProjectRoot $RelativePath

    if (Test-Path $FullPath) {
        Write-Host "[PASS] $Description" -ForegroundColor Green
        $script:Passed++
    }
    else {
        Write-Host "[FAIL] $Description" -ForegroundColor Red
        $script:Failed++
    }
}

function Test-OptionalItem {
    param (
        [string]$RelativePath,
        [string]$Description
    )

    $FullPath = Join-Path $ProjectRoot $RelativePath

    if (Test-Path $FullPath) {
        Write-Host "[PASS] $Description" -ForegroundColor Green
        $script:Passed++
    }
    else {
        Write-Host "[WARN] $Description" -ForegroundColor Yellow
        $script:Warnings++
    }
}

# --------------------------------------------
# 1. PROJECT DIRECTORIES
# --------------------------------------------

Write-Host "1. PROJECT STRUCTURE" -ForegroundColor Cyan

Test-ProjectItem "frontend" "Frontend directory"
Test-ProjectItem "backend" "Backend directory"
Test-ProjectItem "database" "Database directory"
Test-ProjectItem "scripts" "Scripts directory"

# --------------------------------------------
# 2. FRONTEND FILES
# --------------------------------------------

Write-Host ""
Write-Host "2. FRONTEND FILES" -ForegroundColor Cyan

$FrontendFiles = @(
    "frontend/public/index.html",
    "frontend/public/about.html",
    "frontend/public/how-it-works.html",
    "frontend/public/knowledge.html",
    "frontend/public/contact.html",
    "frontend/auth/login.html",
    "frontend/auth/register.html",
    "frontend/dashboard/overview.html",
    "frontend/dashboard/farms.html",
    "frontend/dashboard/crops.html",
    "frontend/dashboard/observations.html",
    "frontend/dashboard/diagnosis.html",
    "frontend/dashboard/recommendations.html"
)

foreach ($File in $FrontendFiles) {
    Test-ProjectItem $File $File
}

# --------------------------------------------
# 3. CSS FILES
# --------------------------------------------

Write-Host ""
Write-Host "3. CSS FILES" -ForegroundColor Cyan

$CssFiles = @(
    "frontend/css/style.css",
    "frontend/css/public.css",
    "frontend/css/dashboard.css",
    "frontend/css/forms.css",
    "frontend/css/responsive.css"
)

foreach ($File in $CssFiles) {
    Test-ProjectItem $File $File
}

# --------------------------------------------
# 4. JAVASCRIPT FILES
# --------------------------------------------

Write-Host ""
Write-Host "4. JAVASCRIPT FILES" -ForegroundColor Cyan

$JsFiles = @(
    "frontend/js/main.js",
    "frontend/js/navigation.js",
    "frontend/js/auth.js",
    "frontend/js/dashboard.js",
    "frontend/js/farms.js",
    "frontend/js/crops.js",
    "frontend/js/observations.js",
    "frontend/js/diagnosis.js",
    "frontend/js/api.js",
    "frontend/js/script.js"
)

foreach ($File in $JsFiles) {
    Test-ProjectItem $File $File
}

# --------------------------------------------
# 5. BACKEND CONFIGURATION
# --------------------------------------------

Write-Host ""
Write-Host "5. BACKEND CONFIGURATION" -ForegroundColor Cyan

Test-OptionalItem "backend/pom.xml" "Maven build configuration"
Test-OptionalItem "backend/build.gradle" "Gradle build configuration"
Test-OptionalItem "backend/build.gradle.kts" "Kotlin Gradle build configuration"

if (Get-Command java -ErrorAction SilentlyContinue) {
    Write-Host "[PASS] Java is available" -ForegroundColor Green
    $Passed++
}
else {
    Write-Host "[FAIL] Java is not available" -ForegroundColor Red
    $Failed++
}

# --------------------------------------------
# 6. DATABASE FILES
# --------------------------------------------

Write-Host ""
Write-Host "6. DATABASE FILES" -ForegroundColor Cyan

Test-ProjectItem "database/schema.sql" "Database schema"
Test-ProjectItem "database/seed_data.sql" "Database seed data"
Test-OptionalItem "database/README.md" "Database documentation"

# --------------------------------------------
# 7. BACKEND API CHECK
# --------------------------------------------

Write-Host ""
Write-Host "7. BACKEND API CHECK" -ForegroundColor Cyan

$ApiUrl = "http://localhost:8080/api"

try {
    $Response = Invoke-WebRequest `
        -Uri $ApiUrl `
        -Method Get `
        -TimeoutSec 5 `
        -UseBasicParsing

    Write-Host "[PASS] Backend API responded (HTTP $($Response.StatusCode))" -ForegroundColor Green
    $Passed++
}
catch {
    Write-Host "[WARN] Backend API did not respond at $ApiUrl" -ForegroundColor Yellow
    Write-Host "The backend may not be running, or this URL may not be an implemented endpoint." -ForegroundColor Yellow
    $Warnings++
}

# --------------------------------------------
# 8. FINAL REPORT
# --------------------------------------------

Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "            TEST SUMMARY" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green

Write-Host "Passed:   $Passed" -ForegroundColor Green
Write-Host "Failed:   $Failed" -ForegroundColor Red
Write-Host "Warnings: $Warnings" -ForegroundColor Yellow

Write-Host ""

if ($Failed -eq 0) {
    Write-Host "PROJECT STRUCTURE CHECK COMPLETED." -ForegroundColor Green
}
else {
    Write-Host "SOME PROJECT CHECKS FAILED." -ForegroundColor Red
}

Write-Host ""
Write-Host "Note: These checks verify files and basic availability." -ForegroundColor Cyan
Write-Host "They do not prove that all application features work correctly." -ForegroundColor Cyan
Write-Host ""
