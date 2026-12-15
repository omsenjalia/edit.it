# MEMORY.md — persistent project memory

Update at the end of every work session. Newest entries on top of each section.

## Goal

Build a skill that performs video editing by driving **Blender MCP** (blender runs live, Python via `bpy`, render via Blender) instead of a three.js background renderer.

## Decisions

- 2026-12-15: Repo initialized. Rendering engine = Blender MCP, explicitly NOT three.js.
- 2026-12-15: Every task must be decomposed into small chunks and executed via subagents (see AGENTS.md Rule 1).

## Progress

- 2026-12-15: Project structure created: AGENTS.md, MEMORY.md, README.md, docs/, reference/, .opencode/skills/. GitHub repo created.

## Open tasks

- Build the Blender-MCP video-editing skill (user's first real task, pending).

## Reference material

- `reference/` holds example videos to learn from (style, timing, structure). See `reference/README.md` for conventions.

## Notes for future sessions

- "Fable mode" skill was requested by user on 2026-12-15 but does not exist in installed skills — ask user what they meant if it comes up again.
