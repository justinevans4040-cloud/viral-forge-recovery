# ViralForge Brothers - Multi-Platform Export Script
# Exports a single video to all platform specs
# Usage: .\export_all_formats.ps1 -InputVideo "video.mp4" -OutputDir "exports"

param(
    [Parameter(Mandatory=$true, HelpMessage="Input video file")]
    [string]$InputVideo,
    
    [Parameter(Mandatory=$false, HelpMessage="Output directory")]
    [string]$OutputDir = "exports",
    
    [Parameter(Mandatory=$false, HelpMessage="Video quality (0-51, lower=better, default 23)")]
    [int]$Quality = 23,
    
    [Parameter(Mandatory=$false, HelpMessage="Video codec (libx264, libx265, hevc_nvenc)")]
    [string]$Codec = "libx264"
)

# Verify input
if (-not (Test-Path $InputVideo)) {
    Write-Host "❌ Input video not found: $InputVideo" -ForegroundColor Red
    exit 1
}

# Create output directory
if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
}

Write-Host "╔════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     ViralForge Multi-Platform Export Tool             ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$inputFile = Get-Item $InputVideo
Write-Host "📹 Input: $($inputFile.Name)" -ForegroundColor Green
Write-Host "💾 Output Dir: $OutputDir" -ForegroundColor Green
Write-Host "⚙️  Codec: $Codec | Quality: $Quality" -ForegroundColor Green
Write-Host ""

# Define export specs: (name, scale, fps, bitrate)
$exports = @(
    @{name="tiktok";    scale="1080:1920"; fps=30; bitrate="4000k"; desc="TikTok (9:16)"},
    @{name="shorts";    scale="1080:1920"; fps=30; bitrate="4000k"; desc="YouTube Shorts (9:16)"},
    @{name="reels";     scale="1080:1920"; fps=30; bitrate="4000k"; desc="Instagram Reels (9:16)"},
    @{name="youtube";   scale="1280:720";  fps=30; bitrate="6000k"; desc="YouTube (16:9)"},
    @{name="instagram"; scale="1080:1080"; fps=30; bitrate="4000k"; desc="Instagram Feed (1:1)"},
    @{name="twitter";   scale="1920:1080"; fps=30; bitrate="6000k"; desc="Twitter/X (16:9)"},
    @{name="linkedin";  scale="1200:627";  fps=30; bitrate="5000k"; desc="LinkedIn (1.9:1)"}
)

Write-Host "🚀 Starting exports..." -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""

$successCount = 0
$failCount = 0

foreach ($export in $exports) {
    $outputFile = Join-Path $OutputDir "$($export.name).mp4"
    
    Write-Host "$($export.desc)..." -NoNewline
    
    try {
        $startTime = Get-Date
        
        $ffmpegArgs = @(
            "-i", $InputVideo,
            "-vf", "scale=$($export.scale):force_original_aspect_ratio=decrease:force_divisible_by=2",
            "-c:v", $Codec,
            "-crf", $Quality,
            "-b:v", $export.bitrate,
            "-r", $export.fps,
            "-c:a", "aac",
            "-b:a", "128k",
            "-y",  # Overwrite
            $outputFile
        )
        
        ffmpeg @ffmpegArgs 2>$null | Out-Null
        
        $duration = (Get-Date) - $startTime
        $fileSize = (Get-Item $outputFile).Length / 1MB
        
        Write-Host " ✅ ($([Math]::Round($fileSize, 1))MB in $($duration.TotalSeconds)s)" -ForegroundColor Green
        $successCount++
    } catch {
        Write-Host " ❌ Failed" -ForegroundColor Red
        $failCount++
    }
}

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "📊 Export Summary" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "✅ Successful: $successCount/$($exports.Count)"
Write-Host "❌ Failed: $failCount/$($exports.Count)"
Write-Host ""

if ($successCount -gt 0) {
    Write-Host "📁 All videos in: $OutputDir" -ForegroundColor Green
    Write-Host ""
    Write-Host "🎯 Ready to post to:" -ForegroundColor Green
    Get-ChildItem $OutputDir -Filter "*.mp4" | ForEach-Object { Write-Host "   ✅ $($_.BaseName): $($_.Name)" }
} else {
    Write-Host "❌ No exports completed. Check ffmpeg installation." -ForegroundColor Red
}

Write-Host ""
