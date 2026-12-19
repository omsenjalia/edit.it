# Case 1 — Legacy skill (`video-edit-blender`)

- **Skill under test:** `.opencode/skills/video-edit-blender/SKILL.md` — verbatim snapshot of the repo skill at `eb44587` (current legacy state, unmodified).
- **Engine:** Blender MCP / Blender 5.3 (`bpy`, VSE + EEVEE) as the skill specifies.

## Run rules
- Load ONLY the skill in this folder, plus `../BRIEF.md`. Do not read `../2-cinetic-v3`, `../3-absorbed`, or the repo's MEMORY.md / other skills.
- Footage: `footage/1.mp4` … `11.mp4`.
- Outputs: `output/`.
- Fill `RUNLOG.md` as you go.

## Environment facts (identical for all cases)
- Windows, Git Bash. Blender 5.3, Python 3.13, Node 26, ffmpeg 9.1 with ffprobe.
- Python packages available: numpy, scipy, opencv-python-headless, skia-python, uharfbuzz.
