# Architecture (Simple + Repeatable)

## The build (what it is)
This system is a **prompt-driven production pipeline**. The agent outputs a complete “work order” plus the exact assets to generate and how to assemble them.

## Why it’s built this way
- **Tool-agnostic:** you can swap engines (voice/video/edit) without rewriting the whole system.
- **Local-first:** unlimited runs, privacy, no quotas.
- **Fail-soft:** if gen video is weak/unavailable, you still ship using b‑roll + kinetic text + strong editing.

## High-level diagram
```mermaid
flowchart LR
  A["User brief\n(platform, length, topic, tone)"] --> B["ViralForge Brothers\n(ScriptForge + VideoForge)"]
  B --> C["Artifacts Bundle\n(script, shotlist, prompts, edit plan)"]

  C --> V["Voice Slot\n(local TTS/clone)"]
  C --> I["Image Slot\n(SD via ComfyUI/A1111)"]
  C --> M["Motion Slot\n(video model OR b-roll plan)"]

  V --> E["Editor Slot\n(CapCut/Resolve/FFmpeg)"]
  I --> E
  M --> E

  E --> O["Exports\n(Shorts/Reels/TikTok/YouTube)"]
  O --> P["Repurpose Pack\n(thread, captions, hashtags, titles)"]
```

## Data artifacts (what you save every run)
- `01_brief.md` (inputs + constraints)
- `02_script.md` (timecoded)
- `03_shotlist.md` (shots + prompts)
- `04_voice_plan.md` (lines → filenames)
- `assets/voice/*.wav`
- `assets/images/*.png`
- `assets/video_clips/*.mp4`
- `exports/*.mp4`
- `repurpose/*.md`

## “Upgrade points” (where you improve quality later)
- Better hooks (more niche specificity)
- Better voice (cleaner sample + consistent settings)
- Better shots (fewer, stronger, longer holds)
- Better edit (sound design + pacing + captions)

