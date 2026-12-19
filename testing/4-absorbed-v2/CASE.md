# Case 4 — Absorbed v2 (`editit-studio`)

- **Skill under test:** `.opencode/skills/editit-studio/SKILL.md` — v2 rewrite: Cinetic Studio v3 craft as the directing base + shipped `editit_*` tools + mandatory motion-graphics layer (legacy's win) + Gujarati ASR defaults. See `V2-CHANGES.md` inside the skill.
- **Built after the first 3-way test** (legacy / cinetic-v3 / absorbed v1). Run this in a fresh separate test after the others finish.

## Run rules
- Load ONLY the skill in this folder, plus `../BRIEF.md`. Do not read `../1-legacy`, `../2-cinetic-v3`, `../3-absorbed`, or the repo's MEMORY.md / other skills.
- Footage: `footage/1.mp4` … `11.mp4` (speech is Gujarati).
- Deliverables: FHD @ 60 fps — `output/` longform 1920×1080 and shortform 1080×1920.
- Outputs: `output/`; keep rebuild source in `work/`. Fill `RUNLOG.md` as you go.

## Environment facts (identical for all cases)
- Windows, Git Bash. Blender 5.3.1, Python 3.13, Node 26, ffmpeg 9.1 with ffprobe.
- Python packages: numpy, scipy, opencv-python-headless, skia-python, uharfbuzz, soundfile, faster-whisper (models cached), librosa, PIL.
- Blender MCP socket 127.0.0.1:9876 when Blender GUI is open; headless: `"/c/Program Files/Blender Foundation/Blender 5.3/blender.exe" -b`.
