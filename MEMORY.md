# MEMORY.md — persistent project memory

Update at the end of every work session. Newest entries on top of each section.

## Goal

Build a skill that performs video editing by driving **Blender MCP** (blender runs live, Python via `bpy`, render via Blender) instead of a three.js background renderer.

## Decisions

- 2026-12-15: Repo initialized. Rendering engine = Blender MCP, explicitly NOT three.js.
- 2026-12-15: Every task must be decomposed into small chunks and executed via subagents (see AGENTS.md Rule 1).

## Research findings (2026-12-15, deep dive — 6 docs in `research/`)

- **HyprFrames does not exist.** User meant **HyperFrames by HeyGen**: 105k★, HTML→MP4 via headless Chrome, Apache-2.0, 10 agent skills + MCP connector. Steal: lint→preview→render loop, golden-frame QA, agent-skills packaging. (`research/hyprframes.md`)
- **Remotion**: 79.6k★, React→frame→Chrome render. 2026 = agent-skills pivot (`npx remotion skills add`, 14 skills). License trap: source-available, paid >3 seats, automation = paid. Steal frame-as-function contract + one-command low-res preview. (`research/remotion.md`)
- **Blender MCP**: `mcp-for-blender` (ahujasid, 39.1k★, 13 tools, port 9876 JSON-over-TCP). Render cost real: ~7s/frame EEVEE → 2016 frames ≈ 4h; need `--resume`. Prior-art AI-video-skills thin = our gap. (`research/blender-mcp-video.md`)
- **Community**: Kiln launch video (audio drives timing, 2 days→2 hours), Roboto anti-slop skill system (pinned brief, 3 approval gates), AI-gen limits for product video (consistency, text rendering). (`research/community-practices.md`)
- **Local skills**: 47 inventoried. Top HIGH-reuse: `video-director` (phase gates + QA scripts), `take-one` (studio pipeline), `rossark-motion-skill` (numeric motion recipes); `earshot`+`real-sound` for audio. (`research/local-skills-inventory.md`)
- **Positioning decision**: gap = agent skill treating Blender as video engine with Remotion-grade contracts, free renderer. 42 steal items, P0–P8 pipeline (audio→storyboard→spec→lint→build→stills→render→sound), golden-frame QA bars (≤2% mismatch, PSNR>35dB), 5 milestones smallest-first. (`research/SYNTHESIS.md`)

## Progress

- 2026-12-15: Project structure created: AGENTS.md, MEMORY.md, README.md, docs/, reference/, .opencode/skills/. GitHub repo created.
- 2026-12-15: Deep research complete — 5 parallel subagents → 6 docs in `research/` (~156KB, 180+ citations).
- 2026-12-15: 4 reference videos downloaded + frame-analyzed, logged in `reference/README.md`.

## Open tasks

- Build the Blender-MCP video-editing skill, start at SYNTHESIS milestone 1 (skeleton + render cost baseline).

## Reference material

- `reference/`: anthropic-keep-thinking-launch.mp4 (launch-film grammar), zach-d-rope-around-earth.mp4 (9:16 3D explainer captions), kurzgesagt-how-small-atom.mp4 (flat vector pacing), videowright-prompt-to-video.mp4 (code-rendered product video). Analysis per video in `reference/README.md`.

## Notes for future sessions

- "Fable mode" skill was requested by user on 2026-12-15 but does not exist in installed skills — ask user what they meant if it comes up again.
- Remotion/HyperFrames agent skills exist as external prior art — load/consult before building ours: `npx remotion skills add`, `npx skills add heygen-com/hyperframes`.
