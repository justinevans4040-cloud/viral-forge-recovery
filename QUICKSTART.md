# ⚡ ViralForge Brothers - 5 Minute Quick Start

**You have 5 minutes? Let's go.**

---

## The Fastest Path to Your First Video

### **Step 1: Run Installation** (2 min)
```powershell
# Right-click PowerShell → Run as Administrator
cd "C:\Users\[YOU]\OneDrive\Documents\New project"
powershell -ExecutionPolicy Bypass -File INSTALL.ps1
```

### **Step 2: Download ONE Tool** (2 min)
**Pick the easiest for you:**

**Option A - Text Only (Fastest)**
- Nothing to download! Use your existing chat (Claude, ChatGPT)
- Can only do script + voice (no images)

**Option B - Images Too (Best)**
- Download **Ollama**: https://ollama.ai (5 MB)
- Run it → models auto-download when needed

**Option C - Full Studio (Everything)**
- Download **ComfyUI**: https://github.com/comfyorg/ComfyUI (2GB)
- Download **CapCut Desktop**: https://capcut.com (300 MB)

### **Step 3: Load System Prompt** (1 min)
1. Open your chat (Claude, ChatGPT, or Ollama)
2. Copy entire text from: `prompts/ViralForge_Brothers_SYSTEM.md`
3. Paste as **System** message
4. You're now "ViralForge"

### **Step 4: Give Brief** (chat message)
```
Platform: TikTok
Duration: 45s
Topic: [YOUR TOPIC]
Tone: [motivational / funny / clean / edgy]
Hardware: [your GPU or "CPU only"]
```

### **Step 5: Follow Pipeline**
The AI tells you exactly what to do:
- ✅ Generates script → save as `01_script.md`
- ✅ Tells you voice commands → run them
- ✅ Tells you image prompts → feed to ComfyUI/Ollama
- ✅ Tells you edit steps → do in CapCut/Resolve
- ✅ Tells you export format → done!

---

## Your First Video: Real Timeline

| Step | Tool | Time | Output |
|------|------|------|--------|
| Script | Chat | 2 min | `01_script.md` + `02_shotlist.md` |
| Voice | Piper | 3 min | `voice_01.wav`, `voice_02.wav` |
| Images | ComfyUI/Ollama | 10 min | `shot_01.png`, `shot_02.png` (or stock) |
| Edit | CapCut | 15 min | `video_draft.mp4` |
| Export | FFmpeg | 2 min | `final_tiktok.mp4` |
| **TOTAL** | | **~30 min** | ✅ Posted! |

---

## Cheat Sheet: Commands You'll Use

```powershell
# Generate voice from text file
piper --model en_US-alan-medium --output_file voice_01.wav --text "Your text here"

# List available voices
piper --voices

# Export video in TikTok format
ffmpeg -i video.mp4 -vf "scale=1080:1920" -c:v libx264 -crf 23 tiktok.mp4

# Export for Reels/YouTube Shorts
ffmpeg -i video.mp4 -vf "scale=1080:1920" -c:v libx264 -crf 23 shorts.mp4

# Export for YouTube (16:9)
ffmpeg -i video.mp4 -vf "scale=1280:720" -c:v libx264 -crf 23 youtube.mp4
```

---

## What If Something Goes Wrong?

| Issue | Fix |
|-------|-----|
| "Python not found" | Restart PowerShell, check Python is in PATH |
| "piper command not found" | Run `python -m pip install piper-tts` |
| ComfyUI won't start | Install Node.js, try CPU mode in ComfyUI |
| ffmpeg not found | Run `choco install ffmpeg` or `winget install FFmpeg` |
| CapCut import fails | Restart CapCut, check video format is MP4 |

---

## You're Ready! 🚀

**Next action:**
1. Run `INSTALL.ps1`
2. Download your tool of choice
3. Load the system prompt
4. Give your brief
5. Make magic!

**Full docs**: See `docs/runbook.md` for advanced workflows

**Questions?** Check `docs/architecture.md`
