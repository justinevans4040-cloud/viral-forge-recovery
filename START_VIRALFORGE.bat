@echo off
REM ViralForge Brothers - One-Click Launcher
REM Just double-click this file to start the full automated pipeline

setlocal enabledelayedexpansion

echo.
echo ========================================
echo   VIRALFORGE BROTHERS LAUNCHER
echo ========================================
echo.

REM Check if Ollama is running
echo [*] Checking Ollama...
powershell -Command "try { $null = Invoke-RestMethod -Uri 'http://localhost:11434/api' -Method Get -TimeoutSec 2; Write-Host '[OK] Ollama is running' -ForegroundColor Green } catch { Write-Host '[ERROR] Ollama is not running!' -ForegroundColor Red; Write-Host 'Run: ollama serve' -ForegroundColor Yellow; exit 1 }"

if errorlevel 1 (
    echo.
    echo ERROR: Ollama must be running first!
    echo Run in another terminal: ollama serve
    echo.
    pause
    exit /b 1
)

echo.
echo Starting PowerShell pipeline...
echo.

REM Run the PowerShell launcher
powershell -ExecutionPolicy Bypass -File "START_VIRALFORGE.ps1"

pause
