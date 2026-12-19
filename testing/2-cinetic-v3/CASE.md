# Case 2 — Pure Cinetic Studio v3 (`cinetic-studio`)

- **Skill under test:** `.opencode/skills/cinetic-studio/SKILL.md` — upstream Leonxlnx/cinetic v3.0.0 (`ba59853`, MIT), unmodified.
- **Renderer:** renderer-agnostic per the skill (Python/Skia/FFmpeg stage tools, or any renderer it chooses — e.g. Blender).

## Run rules
- Load ONLY the skill in this folder, plus `../BRIEF.md`. Do not read `../1-legacy`, `../3-absorbed`, or the repo's other skills.
- Footage: `footage/1.mp4` … `11.mp4`.
- Outputs: `output/`.
- Fill `RUNLOG.md` as you go.

## Environment facts (identical for all cases)
- Windows, Git Bash. Blender 5.3, Python 3.13, Node 26, ffmpeg 9.1 with ffprobe.
- Python packages available: numpy, scipy, opencv-python-headless, skia-python, uharfbuzz.
