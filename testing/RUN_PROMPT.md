# Identical run prompt (paste into each case session — only the cwd differs)

You are running one isolated case of a 3-way video-edit experiment. Your working
directory is the case folder. Work ONLY inside it.

1. Read `CASE.md`, then `../BRIEF.md` (the shared brief), then the skill file
   `CASE.md` names. Load and follow that skill.
2. Edit `footage/1.mp4` … `footage/11.mp4` (in order) into the deliverables the
   brief asks for, **FHD @ 60 fps** (1920×1080 longform + 1080×1920 shortform).
3. Do not read anything outside this folder except `../BRIEF.md` and your own
   skill folder. Ignore any `AGENTS.md` / `MEMORY.md` belonging to a parent
   repo. Do not use the `graphify` MCP server (it points at the parent repo).
   Blender MCP is available on 127.0.0.1:9876; headless Blender is at
   `/c/Program Files/Blender Foundation/Blender 5.3/blender.exe`.
4. Put all outputs in `output/` (videos, `QA_REPORT.md`, `CREDITS.md`), keep
   working files inside `work/`, and fill `RUNLOG.md` as you go.
5. Verify the actual decoded exports before you finish.
