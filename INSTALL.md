# ViralForge Brothers - Local PC Installation

**Fast Setup: 30 minutes → Full content engine running on your machine (free, no cloud)**

---

## What You're Installing
- **ScriptForge** + **VideoForge** pipeline (dual-module content engine)
- All required tools (voice, image gen, video edit, export)
- Local-first workflow (no quotas, unlimited runs, privacy)

---

## System Requirements
- **OS**: Windows 10+ / Mac / Linux
- **RAM**: 8GB minimum (16GB recommended for video/image gen)
- **Disk**: 50GB free (for models + outputs)
- **GPU**: Optional (speeds up image/video generation 10-100x)

---

## Quick Installation (Pick Your Path)

### **Path A: Bare Minimum (Voice + Script Only)**
**Time**: 10 min | **Disk**: 3GB | **Tools**: Text editor only
```
1. Install Python 3.10+
2. Run: pip install piper-tts ollama
3. Download Ollama from https://ollama.ai
4. Done! You can generate scripts + voice
```

---

### **Path B: Complete (Script + Voice + Images + Video Edit)**
**Time**: 30 min | **Disk**: 50GB | **Best for creators**

**Step 1: Core Tools**
```powershell
# Run as Administrator
# Install Python 3.10+
# Install Node.js (https://nodejs.org)
# Install Git (https://git-scm.com)
# Download CapCut Desktop (free, https://capcut.com)
# Download DaVinci Resolve (free tier, https://www.davinciresolve.com)
```

**Step 2: Voice Generation**
```powershell
python -m pip install --upgrade pip
pip install piper-tts
pip install xtts
```

**Step 3: Image Generation (Stable Diffusion)**
```powershell
# Option A: ComfyUI (recommended, easiest)
# Download: https://github.com/comfyorg/ComfyUI/releases
# Extract → run_nvidia_gpu.bat (or CPU version if no GPU)

# Option B: Ollama (simpler, lighter)
# Download: https://ollama.ai
# Models auto-download on first use
```

**Step 4: Video Tools**
```powershell
pip install ffmpeg-python
choco install ffmpeg  # or: winget install FFmpeg
```

---

## What Gets Installed Where

```
C:\Users\[You]\
├── .ollama/              # LLM models (local)
├── ComfyUI/              # Image generation (if chosen)
├── piper-tts/            # Voice generation
└── ViralForge/           # Your content engine (this repo)
    ├── prompts/          # System prompts (copy → Copilot)
    ├── docs/             # Architecture + runbook
    ├── assets/           # Voice, images, video clips (auto-created)
    ├── exports/          # Final videos (ready to post)
    └── repurpose/        # Captions, hashtags, threads (auto-created)
```

---

## First Run: Generate Your First Video

**Step 1: Load the System Prompt**
```
1. Open your favorite chat (Claude / ChatGPT / Local LLM)
2. Copy text from: prompts/ViralForge_Brothers_SYSTEM.md
3. Paste as "System" message
4. You're now in "ViralForge mode"
```

**Step 2: Give Your Brief**
```
Platform: TikTok
Duration: 45 seconds
Topic: AI productivity tips
Tone: Clean, motivational
Hardware: [Your GPU/CPU info]
Voice cloning: No
```

**Step 3: Follow the Pipeline**
- ✅ Script generated → Save as `01_script.md`
- ✅ Voice files → Save to `assets/voice/`
- ✅ Image prompts → Open ComfyUI, run prompts → Save to `assets/images/`
- ✅ Edit video → Open CapCut, import assets, follow edit plan
- ✅ Export → Save final video to `exports/`

---

## Automation Scripts (Optional)

### **One-Click Voice Generation** (PowerShell)
```powershell
# save as: generate_voice.ps1
param(
    [string]$ScriptFile = "script.md",
    [string]$VoiceStyle = "slow"
)

$text = Get-Content $ScriptFile
piper --model en_US-alan-medium --output_file voice.wav --text "$text"
Write-Host "✅ Voice saved: voice.wav"
```

### **Batch Export to All Platforms** (PowerShell)
```powershell
# save as: export_all.ps1
$video = "exports/main.mp4"

ffmpeg -i $video -vf "scale=1080:1920" exports/tiktok.mp4
ffmpeg -i $video -vf "scale=1080:608" exports/reels.mp4
ffmpeg -i $video -vf "scale=1280:720" exports/youtube.mp4

Write-Host "✅ Exported for: TikTok, Reels, YouTube"
```

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Python not found | Install from python.org, add to PATH |
| GPU not detected | Install CUDA (Nvidia) / ROCm (AMD) |
| Out of VRAM | Use CPU mode or smaller models |
| ComfyUI won't start | Install Node.js, run `npm install` in ComfyUI folder |
| CapCut import fails | Update to latest version, restart |

---

## What's Free (Everything!)
- ✅ Piper TTS (open-source voice)
- ✅ XTTS-v2 (voice cloning, open-source)
- ✅ Stable Diffusion (image generation)
- ✅ ComfyUI (orchestration)
- ✅ DaVinci Resolve (editing, free tier)
- ✅ CapCut Desktop (editing, forever free)
- ✅ FFmpeg (video export)
- ✅ Ollama (local LLMs)

**No subscriptions. No quotas. No cloud bills.**

---

## Next Steps
1. Pick **Path A** (fast start) or **Path B** (full suite)
2. Run installation commands
3. Load the system prompt
4. Generate your first video
5. Iterate + improve

**Questions?** Check `docs/runbook.md` or `docs/architecture.md`
