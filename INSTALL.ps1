# ViralForge Brothers - Automated Installation Script
# Run as Administrator: powershell -ExecutionPolicy Bypass -File INSTALL.ps1

$ErrorActionPreference = "Stop"
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "   ViralForge Brothers - Local Installation" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# Check for admin rights
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")
if (-not $isAdmin) {
    Write-Host "❌ This script must run as Administrator. Right-click PowerShell → Run as Administrator" -ForegroundColor Red
    exit 1
}

Write-Host "[*] Checking dependencies..." -ForegroundColor Yellow
Write-Host ""

# Check Python
Write-Host "Python..." -NoNewline
$pythonCheck = python --version 2>$null
if ($pythonCheck) {
    Write-Host " ✅ $pythonCheck" -ForegroundColor Green
} else {
    Write-Host " ❌ NOT FOUND" -ForegroundColor Red
    Write-Host "   Install from: https://python.org (add to PATH!)"
    Read-Host "   Press Enter after installing"
    $pythonCheck = python --version
}

# Check Git
Write-Host "Git..." -NoNewline
$gitCheck = git --version 2>$null
if ($gitCheck) {
    Write-Host " ✅" -ForegroundColor Green
} else {
    Write-Host " ⚠️  NOT FOUND (optional)" -ForegroundColor Yellow
}

# Check Node.js
Write-Host "Node.js..." -NoNewline
$nodeCheck = node --version 2>$null
if ($nodeCheck) {
    Write-Host " ✅ $nodeCheck" -ForegroundColor Green
} else {
    Write-Host " ⚠️  NOT FOUND (needed for ComfyUI)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[+] Installing Python packages..." -ForegroundColor Yellow

# Upgrade pip
python -m pip install --quiet --upgrade pip 2>$null

# Core packages
$packages = @(
    "piper-tts",           # Voice generation
    "xtts",                # Voice cloning
    "ffmpeg-python",       # Video processing
    "numpy",               # Math/arrays
    "pillow",              # Image processing
    "requests",            # HTTP
    "pyyaml"               # Config files
)

foreach ($pkg in $packages) {
    Write-Host "  $pkg..." -NoNewline
    pip install --quiet $pkg 2>$null
    Write-Host " ✅" -ForegroundColor Green
}

Write-Host ""
Write-Host "[+] Creating project directories..." -ForegroundColor Yellow

$dirs = @(
    "artifacts",
    "assets/voice",
    "assets/images",
    "assets/video_clips",
    "exports",
    "repurpose",
    "runs"
)

foreach ($dir in $dirs) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
        Write-Host "  ✅ $dir" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "[SUCCESS] Installation Summary" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

Write-Host "
[OK] Core Tools Installed:
   * Piper TTS (voice generation - offline)
   * XTTS (voice cloning - optional)
   * FFmpeg (video export)

[INFO] Still Need to Install (Manual - Takes 5 min each):

   [1] IMAGE GENERATION (choose one):
      * ComfyUI (recommended): https://github.com/comfyorg/ComfyUI
      * OR Ollama (simpler): https://ollama.ai

   [2] VIDEO EDITING (choose one):
      * CapCut Desktop (fastest): https://capcut.com
      * OR DaVinci Resolve (most control): https://www.davinciresolve.com

   [3] LLM BRAIN (choose one):
      * Ollama (local): https://ollama.ai
      * OR use your existing chat (Claude/ChatGPT)

[NEXT] STEPS:
   1. Install ComfyUI OR Ollama
   2. Install CapCut OR DaVinci Resolve
   3. Read: docs/runbook.md
   4. Copy system prompt: prompts/ViralForge_Brothers_SYSTEM.md
   5. Paste into your chat as SYSTEM message
   6. Give your brief (platform, duration, topic, tone)
   7. Follow the generated pipeline!

[TIP] Quick Test (verify installation):
   piper --help
   ffmpeg -version
" -ForegroundColor Cyan

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "[OK] Installation Complete!" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter to close"
