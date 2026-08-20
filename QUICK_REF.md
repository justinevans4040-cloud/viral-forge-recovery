# ⚡ ViralForge Brothers - Quick Reference Card

## One Command to Rule Them All

```powershell
# Terminal 1 - Start this and leave it running
ollama serve

# Terminal 2 - Run the pipeline
cd C:\Users\justi\OneDrive\Documents\New project
.\START_VIRALFORGE.ps1
```

**Answer 4 questions → Automation handles the rest → Videos ready in 45 min**

---

## What Happens Automatically ✅

| Step | Tool | Time | Your Input |
|------|------|------|-----------|
| 1. Script | Ollama | 5 min | Topic ✓ |
| 2. Voice | Piper | 5 min | None |
| 3. Image Prompts | Ollama | 2 min | None |
| 4. Images | ComfyUI | 10 min | Generate & save |
| 5. Video Edit | CapCut | 20 min | Drag/sync/export |
| 6. Export | FFmpeg | 5 min | None |
| 7. Repurpose | Ollama | 2 min | None |

**Total: 45-60 minutes | Only 20 min requires you (CapCut editing)**

---

## What You Get

```
exports/
├── tiktok_[timestamp].mp4
├── shorts_[timestamp].mp4
├── reels_[timestamp].mp4
├── youtube_[timestamp].mp4
└── twitter_[timestamp].mp4

+ artifacts/run_[timestamp]/repurpose/
  ├── Different hooks (for A/B testing)
  ├── Hashtags
  ├── Tweet version (280 chars)
  └── LinkedIn version
```

**All ready to post. No editing needed.**

---

## Quick Answers During Setup

```
Topic: "5 AI productivity hacks"
Duration: 45
Platform: tiktok
Tone: motivational
```

Or try:
```
Topic: "Why your job won't exist in 2030"
Duration: 60
Platform: shorts
Tone: clean
```

---

## System Requirements (Pre-Installed on Your PC)

✅ Ollama (running)
✅ ComfyUI (for images)
✅ CapCut Desktop (for editing)
✅ Python 3.12
✅ Piper TTS
✅ FFmpeg

---

## Troubleshooting (2 Common Issues)

### Issue: "Cannot connect to Ollama"
**Fix**: Open new terminal, run `ollama serve`

### Issue: "Pipeline waits at 'Waiting for video'"
**Fix**: Complete CapCut editing, save to: `artifacts/run_[timestamp]/video_draft.mp4`

---

## Pro Tips

### **Fastest Workflow** (30 min)
1. Use existing CapCut template
2. Skip custom images → use stock photos
3. Just swap voice + images

### **Scale Multiple Videos**
1. Run Script A
2. While waiting for CapCut, open new terminal
3. Run Script B
4. Process them in parallel

### **Best Quality** (60 min)
1. Custom Ollama script
2. Custom AI images (ComfyUI)
3. Professional CapCut edit
4. A/B test all hooks

---

## Files You Need to Know

| File | Purpose |
|------|---------|
| `START_VIRALFORGE.ps1` | Main launcher - **use this** |
| `viralforge_automation.ps1` | The orchestration (runs automatically) |
| `AUTOMATED_SETUP.md` | Full documentation |
| `artifacts/run_[timestamp]/` | Your current project folder |
| `exports/` | Final videos (ready to post) |

---

## One-Liner for Power Users

```powershell
.\viralforge_automation.ps1 -Topic "Your topic" -Duration 45 -Platform tiktok -Tone motivational
```

---

## Expected Output Structure

```
artifacts/
└── run_2026-05-17_090000/
    ├── 01_script.md
    ├── 02_image_prompts.md
    ├── 03_assembly_plan.md
    ├── voice_output.wav
    ├── images/
    │   ├── image_1.png
    │   ├── image_2.png
    │   └── image_3.png
    ├── video_draft.mp4 ← You create this in CapCut
    └── repurpose/
        └── content_pack.md

exports/
├── tiktok_2026-05-17_090000.mp4 ✓
├── shorts_2026-05-17_090000.mp4 ✓
├── reels_2026-05-17_090000.mp4 ✓
├── youtube_2026-05-17_090000.mp4 ✓
└── twitter_2026-05-17_090000.mp4 ✓
```

---

## Right Now

1. **Start Ollama**
   ```powershell
   ollama serve
   ```

2. **Open new terminal**
   ```powershell
   cd C:\Users\justi\OneDrive\Documents\New project
   .\START_VIRALFORGE.ps1
   ```

3. **Answer 4 questions**

4. **Watch it happen**

5. **Videos ready in 45 min**

---

**That's it. No clicking around. Just automation. 🎬**
