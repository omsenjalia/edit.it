# Case 3 — Absorbed skill (`editit-studio`)

- **Skill under test:** `.opencode/skills/editit-studio/SKILL.md` — our engine/pipeline + vendored Cinetic Studio v3 craft references and QA/motion/sound tools (see `UPSTREAM.md` in the skill folder).
- **Engine:** Blender MCP / Blender 5.3 for VSE/EEVEE; Cinetic tools for review, tempo, sound, motion/type plates.

## Run rules
- Load ONLY the skill in this folder, plus `../BRIEF.md`. Do not read `../1-legacy`, `../2-cinetic-v3`, or the repo's other skills.
- Footage: `footage/1.mp4` … `11.mp4`.
- Outputs: `output/`.
- Fill `RUNLOG.md` as you go.

## Environment facts (identical for all cases)
- Windows, Git Bash. Blender 5.3, Python 3.13, Node 26, ffmpeg 9.1 with ffprobe.
- Python packages available: numpy, scipy, opencv-python-headless, skia-python, uharfbuzz.
