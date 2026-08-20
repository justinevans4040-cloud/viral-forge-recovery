# ViralForge Brothers - Voice Generation Script
# Usage: .\generate_voice.ps1 -TextFile "script.txt" -OutputFile "voice.wav" -Voice "alan"
# 
# Available voices: alan, ryan, lessac, glow, eva_k, bdl, ljspeech

param(
    [Parameter(Mandatory=$true, HelpMessage="Text file to convert to speech")]
    [string]$TextFile,
    
    [Parameter(Mandatory=$false, HelpMessage="Output WAV file")]
    [string]$OutputFile = "voice.wav",
    
    [Parameter(Mandatory=$false, HelpMessage="Voice to use: alan (recommended), ryan, lessac, glow, eva_k")]
    [string]$Voice = "alan",
    
    [Parameter(Mandatory=$false, HelpMessage="Speech rate (0.5-2.0, default 1.0)")]
    [double]$Rate = 1.0,
    
    [Parameter(Mandatory=$false, HelpMessage="Enable volume normalization")]
    [switch]$Normalize
)

# Verify input file exists
if (-not (Test-Path $TextFile)) {
    Write-Host "❌ Error: Text file not found: $TextFile" -ForegroundColor Red
    exit 1
}

Write-Host "🎙️  ViralForge Voice Generator" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

# Read text
$text = Get-Content $TextFile -Raw
$textLength = $text.Length
Write-Host "📝 Input: $TextFile ($textLength chars)" -ForegroundColor Green

# Map voice name to piper model
$voiceMap = @{
    "alan"   = "en_US-alan-medium"
    "ryan"   = "en_US-ryan-medium"
    "lessac" = "en_US-lessac-medium"
    "glow"   = "en_US-glow-tts"
    "eva_k"  = "en_US-eva_k-medium"
    "bdl"    = "en_US-bdl-medium"
    "ljspeech" = "en_US-ljspeech-medium"
}

$model = $voiceMap[$Voice]
if (-not $model) {
    Write-Host "❌ Voice not found. Available: $(($voiceMap.Keys | Join-String -Separator ', '))" -ForegroundColor Red
    exit 1
}

Write-Host "🎵 Voice: $Voice (model: $model)" -ForegroundColor Green
Write-Host "📁 Output: $OutputFile" -ForegroundColor Green
Write-Host "⚡ Rate: $Rate" -ForegroundColor Green

Write-Host ""
Write-Host "⏳ Generating audio..." -ForegroundColor Yellow

# Build piper command
$args = @(
    "--model", $model,
    "--output_file", $OutputFile,
    "--text", $text
)

if ($Rate -ne 1.0) {
    $args += "--length_scale"
    $args += (1 / $Rate).ToString()
}

# Run piper
try {
    $startTime = Get-Date
    piper @args
    $duration = (Get-Date) - $startTime
    
    # Check if file was created
    if (Test-Path $OutputFile) {
        $fileSize = (Get-Item $OutputFile).Length / 1MB
        Write-Host ""
        Write-Host "✅ Success!" -ForegroundColor Green
        Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
        Write-Host "📊 Output: $OutputFile" -ForegroundColor Green
        Write-Host "📏 Size: $([Math]::Round($fileSize, 2)) MB" -ForegroundColor Green
        Write-Host "⏱️  Time: $($duration.TotalSeconds) seconds" -ForegroundColor Green
        
        # Estimate audio duration (rough: 150 words per minute = 0.4 chars per ms)
        $estimatedSeconds = $textLength / 150 * 60
        Write-Host "🎵 Approx. duration: $([Math]::Round($estimatedSeconds, 1))s" -ForegroundColor Green
    } else {
        Write-Host "❌ Error: Output file not created" -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host "❌ Error running piper: $_" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "💡 Tip: Use -Voice [alan|ryan|lessac|glow|eva_k] to change voice" -ForegroundColor Yellow
Write-Host "    Next: import $OutputFile into your video editor" -ForegroundColor Yellow
