# edit.it

Video-editing skill project: agents edit raw vlog footage and direct product/launch films.
**Blender 5.3** (VSE + EEVEE, MCP + headless CLI) is the render/animation engine — never three.js/Remotion.
**Cinetic Studio v3** (MIT, vendored in the test skills) is the directing/QA layer.

## Layout

```
edit.it/
├── AGENTS.md              # agent rules: subagents, Graphify-first code search, Blender MCP paths
├── MEMORY.md              # persistent decisions / research findings / progress (newest on top)
├── README.md
├── docs/                  # SPEC.md, SKILL-STANDARD.md, WORKFLOW.md
├── .opencode/skills/
│   └── video-edit-blender/   # legacy Flow A/B skill (P0–P8 pipeline + gates)
├── assets/                # local media cache (gitignored — b-roll, SFX, .blend packs, fonts)
├── output/                # rendered deliverables
├── graphify-out/          # generated code graph (graphify hooks refresh on commit)
└── testing/               # 3-way→4-way vlog edit experiment (see testing/README.md)
    ├── BRIEF.md              # shared brief: FHD @ 60 fps, 16:9 + 9:16 from one pass
    ├── RUN_PROMPT.md         # identical isolated-run prompt
    ├── footage/              # drop zone 1.mp4 … 11.mp4 (gitignored)
    ├── 1-legacy/             # video-edit-blender snapshot
    ├── 2-cinetic-v3/         # pure Cinetic Studio v3 (vin. ba59853, MIT)
    ├── 3-absorbed/           # editit-studio v1 (merge attempt — failed on craft, kept as record)
    └── 4-absorbed-v2/        # editit-studio v2 (Cinetic-first + shipped editit_* tools) → vlog-engine
```

## What was learned (vlog test, 11 Gujarati clips, FHD60)

- **Cinetic Studio v3** felt best overall (story, pacing, shorts); **legacy** had the best motion graphics in places; the first merge attempt (`3-absorbed`) failed because it had no centre and named tools it never shipped.
- `4-absorbed-v2` fixes that with a thin binding `SKILL.md` + shipped scripts (`editit_intake`, `editit_asr`, `editit_lint`, `editit_conform`, `editit_assemble`, `editit_sfx`, `editit_mix`, `editit_qc`) and is published as [vlog-engine](https://github.com/omsenjalia/vlog-engine).
- Working direction: use **Cinetic Studio v3** as the personal video-editor base ([fork](https://github.com/omsenjalia/cinetic)) and improve it with small owned tweaks.

## Rules that never change

1. Every task gets broken into small chunks and executed with subagents (AGENTS.md Rule 1).
2. Skills are test-first: no untested skill ships (`docs/SKILL-STANDARD.md`).
3. Nothing is "done" until verified with visible evidence (measured numbers, decoded exports, contact sheets).

## Related repos (all public)

- [omsenjalia/edit.it](https://github.com/omsenjalia/edit.it) — this repo
- [omsenjalia/cinetic](https://github.com/omsenjalia/cinetic) — fork of Leonxlnx/cinetic (Cinetic Studio v3 personal base)
- [omsenjalia/vlog-engine](https://github.com/omsenjalia/vlog-engine) — absorbed v2 skill (work in progress)
