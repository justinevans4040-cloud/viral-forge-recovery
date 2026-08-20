# ViralForge Brothers - Local System Guide
## Complete Setup + Workflow for Your PC

---

## 📋 Installation Checklist (Do This First)

### **ESSENTIAL (Required)**
- [ ] **Python 3.10+** - https://python.org (CHECK "Add to PATH")
- [ ] **Run INSTALL.ps1** - Right-click PowerShell as Admin → run it
- [ ] **Load system prompt** - Copy `prompts/ViralForge_Brothers_SYSTEM.md` into your chat

### **CHOOSE 1 - Voice Generation** (Free)
- [ ] **Piper TTS** (included in INSTALL.ps1) - Offline, fast
- [ ] **OR XTTS-v2** - If you want voice cloning

### **CHOOSE 1 - Image Generation** (Free)
- [ ] **Ollama** (5MB download) - https://ollama.ai - Easiest
- [ ] **OR ComfyUI** (2GB) - https://github.com/comfyorg/ComfyUI - Most powerful

### **CHOOSE 1 - Video Editor** (Free)
- [ ] **CapCut Desktop** - https://capcut.com - Fastest, most intuitive
- [ ] **OR DaVinci Resolve** - https://www.davinciresolve.com - Most professional

---

## 🎯 Your First Run (30 minutes)

### **Phase 1: Prepare** (5 min)
```
1. Open QUICKSTART.md ← Read it (2 min)
2. Run INSTALL.ps1 ← One command (2 min)
3. Download your tool (Ollama or CapCut) ← In background
```

### **Phase 2: Generate Script** (5 min)
```
1. Copy prompts/ViralForge_Brothers_SYSTEM.md
2. Paste as SYSTEM message in your chat
3. Send this message:

   Platform: TikTok
   Duration: 45 seconds
   Topic: 5 AI productivity hacks
   Tone: motivational
   Hardware: [Your PC specs or "CPU only"]
```

### **Phase 3: Create Voice** (5 min)
AI will tell you exact command. Run in PowerShell:
```powershell
.\generate_voice.ps1 -TextFile "01_script.md" -OutputFile "voice.wav" -Voice "alan"
```

### **Phase 4: Generate Images** (10 min)
AI gives you prompts. Open Ollama/ComfyUI, paste prompts, save images to `assets/images/`

### **Phase 5: Edit + Export** (10 min)
1. Open CapCut
2. Import: `voice.wav` + images from `assets/images/`
3. Follow AI's edit plan
4. Export as MP4
5. Run:
```powershell
.\export_all_formats.ps1 -InputVideo "video.mp4" -OutputDir "exports"
```

**Result**: `exports/tiktok.mp4` ready to post! 🚀

---

## 📁 Your Folder Structure (Auto-Created)

```
New project/
├── prompts/
│   └── ViralForge_Brothers_SYSTEM.md ← Copy this to your chat
├── docs/
│   ├── architecture.md ← How it works
│   ├── runbook.md ← Detailed workflow
│   └── checklists.md ← QA checklist
├── artifacts/ ← Your work files
│   ├── runs/
│   │   ├── 2025-01-run-1/
│   │   │   ├── 01_brief.md
│   │   │   ├── 02_script.md
│   │   │   ├── 03_shotlist.md
│   │   │   └── 04_voice_plan.md
├── assets/
│   ├── voice/ ← Your .wav files
│   ├── images/ ← Your .png files
│   └── video_clips/ ← Longer clips
├── exports/ ← FINAL VIDEOS (ready to post!)
│   ├── tiktok.mp4
│   ├── shorts.mp4
│   ├── reels.mp4
│   ├── youtube.mp4
│   └── twitter.mp4
├── repurpose/ ← Auto-generated content
│   ├── captions.md
│   ├── hashtags.md
│   └── threads.md
└── QUICKSTART.md ← 5-minute guide
```

---

## 🛠️ Your Toolbox Scripts

### **Voice Generation**
```powershell
.\generate_voice.ps1 -TextFile "script.txt" -Voice "alan"
# Available voices: alan, ryan, lessac, glow, eva_k
```

### **Export to All Platforms**
```powershell
.\export_all_formats.ps1 -InputVideo "video.mp4" -OutputDir "exports"
# Creates: tiktok.mp4, shorts.mp4, reels.mp4, youtube.mp4, instagram.mp4, twitter.mp4
```

### **List Available Voices**
```powershell
piper --voices
```

### **Manual FFmpeg Export** (if needed)
```powershell
# TikTok/Shorts (9:16)
ffmpeg -i video.mp4 -vf "scale=1080:1920" -c:v libx264 -crf 23 -b:v 4000k tiktok.mp4

# YouTube (16:9)
ffmpeg -i video.mp4 -vf "scale=1280:720" -c:v libx264 -crf 23 -b:v 6000k youtube.mp4

# Instagram (1:1)
ffmpeg -i video.mp4 -vf "scale=1080:1080" -c:v libx264 -crf 23 -b:v 4000k instagram.mp4
```

---

## 🚀 Workflow Patterns

### **Rapid Iteration (Loop)**
1. Tweak script in `01_script.md`
2. Regenerate voice: `generate_voice.ps1`
3. Re-import in CapCut
4. Export
5. Post

### **A/B Testing**
1. Generate 2 scripts (different hooks)
2. Create 2 voice files: `voice_hook_a.wav`, `voice_hook_b.wav`
3. Edit 2 videos
4. Export both
5. Post both, measure performance
6. Iterate on winner

### **Batch Content** (Weekly)
1. Plan week: 5 topics
2. Loop: Script → Voice → Images → Edit → Export
3. Schedule posts across platforms
4. Measure, optimize, repeat

---

## ⚡ Quick Troubleshooting

| Problem | Fix |
|---------|-----|
| `python not found` | Restart PowerShell, ensure Python in PATH (INSTALL.ps1 will warn you) |
| `piper not found` | `python -m pip install piper-tts` |
| `ffmpeg not found` | `choco install ffmpeg` or `winget install FFmpeg` |
| ComfyUI won't start | Install Node.js, use CPU mode, check port 8188 not in use |
| CapCut import fails | Ensure MP4 format, try different codec |
| Out of memory | Use smaller models, lower resolution, or CPU-only |
| Voice sounds robotic | Try different voice: `.\generate_voice.ps1 -Voice "ryan"` |
| Images too slow to generate | GPU is needed, or use b-roll + text instead |

---

## 📊 Performance Targets

| Step | Tool | Time | Quality |
|------|------|------|---------|
| Script | Chat | 2-5 min | ⭐⭐⭐⭐⭐ |
| Voice | Piper | 3-10 min | ⭐⭐⭐⭐ |
| Images (SD) | ComfyUI | 5-15 min | ⭐⭐⭐⭐ |
| Images (Stock) | Free stock | 2 min | ⭐⭐⭐ |
| Edit | CapCut | 15-30 min | ⭐⭐⭐⭐⭐ |
| Export | FFmpeg | 2-10 min | ⭐⭐⭐⭐⭐ |

**Total: 30-70 minutes for 1 video** (depending on tool choices)

---

## 💡 Pro Tips

1. **Reuse assets** - Save shotlists for repeated topics
2. **Template editing** - Create CapCut templates, swap assets
3. **Batch voice** - Generate 10 voice files at once
4. **Monitor quality** - Post, measure analytics, iterate on best-performing hook
5. **Automate repurposing** - Use `repurpose/*.md` for captions, hashtags, Twitter threads

---

## 📞 Getting Help

- **Architecture**: Read `docs/architecture.md`
- **Workflow**: Read `docs/runbook.md`
- **QA**: Check `docs/checklists.md`
- **Quick start**: Read `QUICKSTART.md` (this file!)

---

## ✅ You're Set!

**Next step:** Run `INSTALL.ps1` and pick your tools.

**Questions?** Every step is documented. You've got this! 🎬✨
