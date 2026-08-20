# ViralForge Brothers - Fully Automated Local System

**One command. Everything automated. 100% local. No cloud cutoffs.**

---

## 🚀 Quick Start (2 Minutes)

### **Terminal 1: Start Ollama**
```powershell
ollama serve
```
*Leave this running in background*

### **Terminal 2: Start ViralForge Pipeline**
```powershell
cd "C:\Users\justi\OneDrive\Documents\New project"
.\START_VIRALFORGE.ps1
```

**That's it.** Just answer the prompts and watch it happen.

---

## 📋 How It Works (Step by Step)

### **Phase 1: Script Generation (5 min) - FULLY AUTOMATED**
1. You input: Topic, Duration, Tone, Platform
2. **Ollama LLM** generates optimized script locally
3. Script saved with timecodes

### **Phase 2: Voice Generation (5 min) - FULLY AUTOMATED**
1. **Piper TTS** converts script to voice
2. Offline, no API calls
3. Voice saved as `.wav`

### **Phase 3: Image Generation (10 min) - SEMI-AUTOMATED**
1. **Ollama** generates image prompts locally
2. You open **ComfyUI** (or Ollama image gen)
3. Paste prompts, generate images
4. Save to `artifacts/run_[timestamp]/images/`

### **Phase 4: Video Assembly (20 min) - MANUAL
1. **CapCut** opens with assembly plan
2. You drag: voice + images → timeline
3. Follow the plan (just drag and sync)
4. Save to: `artifacts/run_[timestamp]/video_draft.mp4`

### **Phase 5: Export & Repurpose (5 min) - FULLY AUTOMATED**
1. **FFmpeg** exports to all platforms
2. **Ollama** generates captions/hashtags/threads
3. Everything ready to post

---

## 🎯 Total Time: ~45 Minutes
- 5 min: Ollama (script generation)
- 5 min: Piper (voice generation)
- 10 min: Images (you paste prompts in ComfyUI)
- 20 min: CapCut (you drag and sync)
- 5 min: Export (fully automatic)

---

## 📂 File Structure

```
New project/
├── START_VIRALFORGE.ps1 ............ Main launcher (use this!)
├── START_VIRALFORGE.bat ............ Double-click launcher
├── viralforge_automation.ps1 ....... Core automation pipeline
│
├── artifacts/
│   └── run_[timestamp]/
│       ├── 01_script.md ............ Generated script
│       ├── 02_image_prompts.md .... Image generation prompts
│       ├── 03_assembly_plan.md .... CapCut instructions
│       ├── voice_output.wav ....... Generated voice file
│       ├── images/ ................ Place generated images here
│       ├── video_draft.mp4 ........ Your edited video (you create)
│       └── repurpose/
│           └── content_pack.md .... Auto-generated captions/hashtags
│
└── exports/
    ├── tiktok_[timestamp].mp4 ..... Ready to post
    ├── shorts_[timestamp].mp4 ..... Ready to post
    ├── reels_[timestamp].mp4 ...... Ready to post
    ├── youtube_[timestamp].mp4 .... Ready to post
    └── twitter_[timestamp].mp4 .... Ready to post
```

---

## ⚙️ System Requirements

### **Must Be Running (in background)**
1. **Ollama** - Local LLM
   ```powershell
   ollama serve
   ```
   
2. **ComfyUI** (optional, for image generation)
   ```
   Run ComfyUI normally, leave it running
   ```

### **Must Be Installed**
- ✓ Python 3.10+
- ✓ Piper TTS (voice generation)
- ✓ FFmpeg (video export)

---

## 🔧 Usage Examples

### **Simple TikTok**
```powershell
.\START_VIRALFORGE.ps1
# Follow prompts:
# Topic: 5 AI productivity hacks
# Duration: 45
# Platform: tiktok
# Tone: motivational
```

### **Direct Command Line**
```powershell
.\viralforge_automation.ps1 `
    -Topic "5 AI hacks" `
    -Duration 45 `
    -Platform "tiktok" `
    -Tone "motivational"
```

### **YouTube Short**
```powershell
.\START_VIRALFORGE.ps1
# Topic: Why AI will change work
# Duration: 60
# Platform: shorts
# Tone: clean
```

---

## 🎨 Image Generation Workflow

### **Option A: ComfyUI (Best Quality)**
1. Open ComfyUI (leave running)
2. When pipeline reaches "Image Generation" phase
3. Copy prompts from: `artifacts/run_[timestamp]/02_image_prompts.md`
4. Paste into ComfyUI
5. Generate images
6. Save to: `artifacts/run_[timestamp]/images/` as `image_1.png`, `image_2.png`, etc.

### **Option B: Ollama (Integrated)**
1. Setup Ollama with image model
2. Pipeline will attempt auto-generation
3. Check `artifacts/run_[timestamp]/images/` for results

### **Option C: Manual/Stock**
1. Use your own images from stock sites
2. Save to: `artifacts/run_[timestamp]/images/`
3. Follow the naming: `image_1.png`, `image_2.png`, etc.

---

## 🎬 CapCut Workflow

### **When Pipeline Reaches "Video Assembly"**

1. **Open CapCut Desktop**
2. **Create new project** - 9:16 aspect ratio (for TikTok)
3. **Add audio track**
   - Import: `artifacts/run_[timestamp]/voice_output.wav`
4. **Add images as clips**
   - Import all images from: `artifacts/run_[timestamp]/images/`
   - Arrange them on timeline to match script sections
5. **Sync to voice**
   - Match image timing to voice segments
   - Use assembly plan as guide
6. **Add transitions** (optional but recommended)
   - Cross-fade: 0.2 seconds between clips
7. **Export**
   - Format: MP4
   - Save to: `artifacts/run_[timestamp]/video_draft.mp4`

The pipeline will then:
- Detect the video file
- Export to all platforms automatically
- Generate repurposing content (captions, hashtags, threads)

---

## 🚨 Troubleshooting

| Problem | Solution |
|---------|----------|
| "Ollama not running" | Open new terminal, run: `ollama serve` |
| "Connection refused localhost:11434" | Same as above - Ollama not started |
| "Piper not found" | Install: `pip install piper-tts` |
| "FFmpeg not found" | Install: `choco install ffmpeg` |
| Pipeline hangs at "Waiting for video" | CapCut: Follow assembly plan, save video to exact path |
| Images not generating | Check ComfyUI is running, copy prompts manually |
| CapCut freezes | Restart CapCut, ensure video format is MP4 |

---

## 💡 Pro Tips

### **Batch Multiple Videos**
```powershell
# Run 1
.\START_VIRALFORGE.ps1  # Topic 1

# While waiting for CapCut, open another terminal:
# Run 2
.\START_VIRALFORGE.ps1  # Topic 2

# You can work on multiple videos in parallel
```

### **Reuse Successful Layouts**
1. Save CapCut project after first video
2. For next video: Open project, replace images + voice
3. Saves 15 minutes per video

### **Monitor Performance**
- Post video, track metrics
- Note which hooks perform best
- Use top-performing hooks for future videos
- Iterate based on data

### **Speed Up Iteration**
- Keep Ollama running between batches
- Keep CapCut open
- Create CapCut templates
- Scripts take ~5 min to generate
- Main time is CapCut editing (20-30 min)

---

## 🎯 Workflow Shortcuts

### **Fastest Path** (30 min videos)
1. Use existing CapCut template
2. Skip custom image gen → use stock images
3. Swap voice + images only
4. Export

### **Quality Path** (60 min videos)
1. Generate unique script
2. Custom AI images (ComfyUI)
3. Professional CapCut edit
4. A/B test hooks
5. Export all formats

### **Batch Path** (2 hours for 4 videos)
1. Generate 4 scripts (5 min each)
2. Generate 4 voice files (5 min each)
3. Generate images for all 4 (20 min)
4. Edit 4 videos in parallel (60 min)
5. Export all (automatic)

---

## 📊 System Architecture

```
┌─────────────────────────────────────────────────────┐
│         Your Content Brief (Platform, Topic, Tone)  │
└────────────┬────────────────────────────────────────┘
             │
    ┌────────▼────────┐
    │   Ollama LLM    │ ← Generates Script (Local)
    └────────┬────────┘
             │
    ┌────────▼────────┐
    │   Piper TTS     │ ← Generates Voice (Local)
    └────────┬────────┘
             │
    ┌────────▼────────────┐
    │ Image Prompts (via  │ ← You use ComfyUI
    │ Ollama, exec local) │
    └────────┬────────────┘
             │
    ┌────────▼────────┐
    │    CapCut       │ ← You assemble (manual)
    │ (you edit here) │
    └────────┬────────┘
             │
    ┌────────▼────────────┐
    │ FFmpeg Export       │ ← Exports all platforms (Auto)
    │ + Repurpose (Ollama)│
    └────────┬────────────┘
             │
    ┌────────▼────────────┐
    │ Ready to Post:      │
    │ - TikTok.mp4        │
    │ - Shorts.mp4        │
    │ - Reels.mp4         │
    │ - YouTube.mp4       │
    │ - Captions.md       │
    │ - Hashtags.md       │
    │ - Threads.md        │
    └─────────────────────┘
```

---

## ✅ Checklist Before You Start

- [ ] Ollama installed and working (`ollama serve` runs)
- [ ] ComfyUI downloaded (optional, but recommended)
- [ ] CapCut Desktop installed
- [ ] Python 3.10+ installed
- [ ] Piper TTS installed (`pip install piper-tts`)
- [ ] FFmpeg installed (`choco install ffmpeg`)
- [ ] This script is in your project directory

---

## 🎬 First Time Setup (5 minutes)

1. **Terminal 1**: Start Ollama
   ```powershell
   ollama serve
   ```

2. **Terminal 2**: Run launcher
   ```powershell
   cd C:\Users\justi\OneDrive\Documents\New project
   .\START_VIRALFORGE.ps1
   ```

3. **Follow the prompts** - answer 4 questions

4. **When it reaches "Image Generation":**
   - Open ComfyUI
   - Copy prompts from the script
   - Generate images

5. **When it reaches "Video Assembly":**
   - Open CapCut
   - Follow the assembly plan
   - Drag voice + images to timeline
   - Save to: `artifacts/run_[timestamp]/video_draft.mp4`

6. **Pipeline finishes:**
   - Check `exports/` folder
   - Videos are ready to post!

---

## 🔄 Repeat Workflow

After first video, next videos are faster:

```powershell
# Just run this each time
.\START_VIRALFORGE.ps1

# Answer 4 questions
# Follow the same CapCut flow
# 40 minutes later: New video ready
```

**That's it. Scale infinitely. No clicking around. Everything automated.**

---

## 📞 Questions?

All tools are open-source and documented:
- **Ollama**: https://ollama.ai (LLM)
- **ComfyUI**: https://github.com/comfyorg/ComfyUI (images)
- **CapCut Desktop**: https://capcut.com (video editing)
- **Piper**: https://github.com/rhasspy/piper (voice)
- **FFmpeg**: https://ffmpeg.org (export)

All 100% free, local, unlimited.

**Now go make videos. 🎬**
