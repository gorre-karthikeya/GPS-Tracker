# Cognitive GPS System - Startup Script
# This script starts MongoDB, Backend, and Frontend automatically

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "  Cognitive GPS System - Startup Script" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Setting Java 25 as default JDK..." -ForegroundColor Yellow
$env:JAVA_HOME = Join-Path $env:USERPROFILE ".jdk\jdk-25"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
java -version

Write-Host ""
Write-Host "Creating MongoDB data directory..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path "C:\data\db" -Force | Out-Null

$mongoDBPath = "C:\Program Files\MongoDB\Server\8.2\bin\mongod.exe"
if (-not (Test-Path $mongoDBPath)) {
    $mongoDBPath = "C:\Program Files\MongoDB\Server\8.3\bin\mongod.exe"
}

Write-Host ""
Write-Host "Starting MongoDB..." -ForegroundColor Green
if (Test-Path $mongoDBPath) {
    Start-Process -FilePath $mongoDBPath -ArgumentList '--dbpath "C:\data\db" --port 27017' -WindowStyle Minimized
    Start-Sleep -Seconds 2
    Write-Host "MongoDB started on port 27017" -ForegroundColor Green
} else {
    Write-Host "MongoDB not found. Please install MongoDB first." -ForegroundColor Red
    Write-Host "Visit: https://www.mongodb.com/try/download/community" -ForegroundColor Yellow
    exit 1
}

$workspaceRoot = Join-Path $env:USERPROFILE "OneDrive\Desktop\GPS Tracker\GPS Tracker"
$backendPath = Join-Path $workspaceRoot "backend"
$mavenPath = Join-Path $env:USERPROFILE ".maven\maven-3.9.14\bin\mvn"
$frontendPath = Join-Path $workspaceRoot "frontend"

Write-Host ""
Write-Host "Starting Backend (Spring Boot)..." -ForegroundColor Green
if (Test-Path $backendPath) {
    Start-Process -FilePath powershell.exe -ArgumentList '-NoExit', '-NoProfile', '-Command', "Set-Location -Path '$backendPath'; & '$mavenPath' spring-boot:run -DskipTests" -WindowStyle Normal
    Write-Host "Backend starting... (check backend terminal for status)" -ForegroundColor Green
    Start-Sleep -Seconds 10
} else {
    Write-Host "Backend directory not found at: $backendPath" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Starting Frontend (Vue.js)..." -ForegroundColor Green
if (Test-Path $frontendPath) {
    Start-Process -FilePath powershell.exe -ArgumentList '-NoExit', '-NoProfile', '-Command', "Set-Location -Path '$frontendPath'; npm run dev" -WindowStyle Normal
    Write-Host "Frontend starting... (check frontend terminal for status)" -ForegroundColor Green
} else {
    Write-Host "Frontend directory not found at: $frontendPath" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "  All services started!" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Services running:" -ForegroundColor Yellow
Write-Host "  MongoDB:      http://localhost:27017" -ForegroundColor White
Write-Host "  Backend API:  http://localhost:8080" -ForegroundColor White
Write-Host "  Frontend:     http://localhost:5173" -ForegroundColor White
Write-Host ""
Write-Host "Open your browser and navigate to: http://localhost:5173" -ForegroundColor Cyan
Write-Host ""
Write-Host "To stop all services, close each terminal window." -ForegroundColor Yellow
Write-Host ""
