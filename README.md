# edit.it

Video-editing skill project. The skill drives **Blender MCP** as its render/animation engine — Blender runs live, scenes are built through Python (`bpy`), and video is rendered by Blender itself.

## Layout

```
edit.it/
├── AGENTS.md            # Agent operating instructions (read first — includes Rule 1)
├── MEMORY.md            # Persistent memory across sessions
├── README.md            # This file
├── opencode.jsonc       # Project config (skill permissions)
├── docs/
│   ├── SKILL-STANDARD.md  # How skills are written and tested here
│   └── WORKFLOW.md        # Task decomposition + subagent execution standard
├── reference/
│   └── README.md          # Example videos to learn from
└── .opencode/
    └── skills/            # Project skills (each: <skill-id>/SKILL.md)
```

## Rules that never change

1. Every task gets broken into small chunks and executed with subagents (AGENTS.md Rule 1).
2. Skills are test-first: no untested skill ships (`writing-skills` iron law).
3. Nothing is "done" until verified with visible evidence.

## Adding reference videos

Drop files into `reference/` and log them in `reference/README.md`. Conventions live there.
