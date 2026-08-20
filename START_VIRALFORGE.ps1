# ViralForge Brothers - FULLY AUTOMATED LAUNCHER
# Set and forget. No clicking. Videos ready to post.

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  VIRALFORGE BROTHERS - SET AND FORGET" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check Ollama
Write-Host "[*] Checking Ollama..." -ForegroundColor Yellow
try {
    $null = Invoke-RestMethod -Uri "http://localhost:11434/api" -Method Get -TimeoutSec 2
    Write-Host "[OK] Ollama running" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Ollama not running!" -ForegroundColor Red
    Write-Host "        Run: ollama serve" -ForegroundColor Yellow
    exit 1
}

# Check Piper
Write-Host "[*] Checking Piper..." -ForegroundColor Yellow
try {
    $null = & piper --help 2>&1 | Select-Object -First 1
    Write-Host "[OK] Piper TTS ready" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Piper not installed!" -ForegroundColor Red
    exit 1
}

# Check FFmpeg
Write-Host "[*] Checking FFmpeg..." -ForegroundColor Yellow
try {
    $null = & ffmpeg -version 2>&1 | Select-Object -First 1
    Write-Host "[OK] FFmpeg ready" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] FFmpeg not installed!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "[INPUT] What''s your video about?" -ForegroundColor Cyan
$Topic = Read-Host "Topic"

Write-Host "[INPUT] Duration (default 45 seconds)" -ForegroundColor Cyan
$Duration = Read-Host "Seconds [45]"
if ([string]::IsNullOrWhiteSpace($Duration)) { $Duration = 45 }

Write-Host "[INPUT] Platform" -ForegroundColor Cyan
$Platform = Read-Host "tiktok|shorts|reels|youtube [tiktok]"
if ([string]::IsNullOrWhiteSpace($Platform)) { $Platform = "tiktok" }

Write-Host "[INPUT] Tone" -ForegroundColor Cyan
$Tone = Read-Host "motivational|funny|clean|edgy [clean]"
if ([string]::IsNullOrWhiteSpace($Tone)) { $Tone = "clean" }

Write-Host ""
Write-Host "[START] Fully automated pipeline" -ForegroundColor Green
Write-Host "   Topic: $Topic" -ForegroundColor Gray
Write-Host "   Duration: $Duration seconds" -ForegroundColor Gray
Write-Host "   Platform: $Platform" -ForegroundColor Gray
Write-Host "   Tone: $Tone" -ForegroundColor Gray
Write-Host ""

& ".\viralforge_automation.ps1" `
    -Topic $Topic `
    -Duration $Duration `
    -Platform $Platform `
    -Tone $Tone

Write-Host ""
Write-Host "Done! Check exports/ folder." -ForegroundColor Green
Write-Host ""
