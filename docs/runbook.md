# Runbook (How to Repeat This Build)

## What I did
1) Turned the “content engine” into **two roles** (ScriptForge + VideoForge) so outputs stay consistent.
2) Designed a **tool abstraction layer** (Voice/Visual/Edit slots) so you can swap tools without breaking the workflow.
3) Standardized **inputs + outputs** so every run produces a repeatable bundle (script, prompts, filenames, edit steps).

## Why I did it
- Role separation prevents messy prompts and missing assets.
- Slots prevent tool lock-in and quota surprises.
- A fixed output bundle makes automation easy later.

## How to repeat (simple steps)
1) Copy the system prompt: `prompts/ViralForge_Brothers_SYSTEM.md`
2) In a fresh chat, paste it as the **system** message.
3) Provide this brief (one message):
   - Platform:
   - Duration:
   - Topic:
   - Tone:
   - “Do not do” list:
   - Available hardware (CPU / GPU / none):
   - Voice cloning? (yes/no)
4) Run the pipeline in order:
   - Generate voice files → generate images/clips → assemble in editor → export.
5) Save the artifacts listed in `docs/architecture.md` so you can iterate.

## Fast defaults (when you don’t want to think)
- Editor Slot: CapCut Desktop
- Voice Slot: Piper (fast) or XTTS‑v2 (clone-capable, if installed)
- Visual Slot: ComfyUI (SDXL/Flux/your model of choice)
- Motion Slot: b‑roll + kinetic captions (always works)

