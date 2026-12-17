# MEMORY.md — persistent project memory

Update at the end of every work session. Newest entries on top of each section.

## Goal

Build a skill that performs video editing by driving **Blender MCP** (blender runs live, Python via `bpy`, VSE for footage editing, render via Blender) instead of a three.js background renderer.

**Audiences:** vlog makers (raw footage → auto-edit), product owners (product → explainer/launch), video editors (AI assistant for real edit work).
**Flow A:** raw footage → frame-by-frame analysis → hooks, cuts, b-roll, color correction, poppy SFX, music → shortform 9:16 + longform 16:9 in one pass.
**Flow B:** product description → explainer/launch video (Blender-built scenes + sound design).

## Decisions

- 2026-12-15: Repo initialized. Rendering engine = Blender MCP, explicitly NOT three.js.
- 2026-12-15: Every task must be decomposed into small chunks and executed via subagents (see AGENTS.md Rule 1).

## Research findings (2026-12-17, launch-film grammar specs)

- **4 launch-film grammar specs in `reference/grammar/`**: `anthropic.md` (pre-existing, 72s, 59 frame reads, untouched) + 3 new:
  - `openai-sora2.md` — OpenAI "Sound on for Sora 2" (1PaoWKvcJP0, 133.65s, 90 shots, ASL 1.49s, opening 5.0s, text-only black cold open → crew inserts → Sam/Bill 2-voice → 3 vignette acts → stop-motion/stadium fast-cut → mid-film "Sora 2" card → no-VO night-car coda).
  - `apple-iphone17pro.md` — Apple iPhone 17 Pro (TNhX1uR2vO8, 59.55s, 34 shots, ASL 1.75s, opening 3.0s, zero VO/music-only, macro+centered-claim card alternation, 11-cut zoom ladder 13MM→200MM in 4.1s, 9.5s black tail).
  - `google-pixel9-gemini.md` — Made by Google Pixel 9 / Gemini (MsAPm8TCFhU, 201.59s, 121 shots, ASL 1.67s, opening 8.84s, repertory cast demo sketches: prompt→UI load→result held ≥2.5s, 11-step lens morph, 10-frame strobe, word-cloud spec field, 19.6s end card).
- Method: ffmpeg `select='gt(scene,0.3)'` + `0.12` refine + hand-verified sub-cuts; contact-sheet tile reads + 960px detail frames (≥40 reads); faster-whisper `small.en` via ffmpeg-extracted wav (direct mp4 decode fails on PyAV `metadata_errors`), `silencedetect -40dB d=0.35`, `volumedetect`. All temp pulls/frames/transcripts deleted (340 MB freed).
- Caveat: 0.3 threshold under-counts rapid micro-cut sequences (zoom ladder, strobe, lens morph) — pair 0.3 with 0.12 + manual verification on flow A/B cuts.

## Research findings (2026-12-17, GAP-REGISTER — 10 new gaps, `research/GAP-REGISTER.md`)

- Top 5 by leverage: **G1 technical-footage QC gate** (no tool scores raw clips for focus/exposure/shake; SPEC only flags audio) · **G2 Style-DNA conformance compiler + output QA** (16 rules from style target sit unconsumed; nothing scores rendered MP4 against style spec) · **G3 reference-to-caption-style transfer** (caption styling sold as presets; grammars hold exact cadence/geometry) · **G4 3D look-dev continuity tokens + lint** (parallel Blender subagents have no lens/light/material/world contract) · **G5 silence punctuation asset** (grammar films time muting/negative space; our audio gate is one −14 LUFS number).
- Next 5: G6 platform-packaging QA · G7 loudness arc · G8 reference→grammar/constraint emitter · G9 keyword-emphasis selection · G10 open editing benchmark.
- Rejected probes (already covered): preview-first, audio-first, dual-output coherence, b-roll/color absence, VSE constraints, reference motion clone, fresh-eyes critic, MCP statelessness.

## Research findings (2026-12-16, scope + prior-art round)

- **Product spec written** (`docs/SPEC.md`): 3 audiences, Flow A 10-stage (acceptance signal each), Flow B 9-stage, Flow C assist-mode (EDL/FCPXML interchange), 8 non-goals, 6 open questions for user (platforms, footage cap, caption burn-in, language, GPU, TTS VO).
- **Flow A engine split decided** (`research/blender-vse.md`, 35-row capability table): Blender VSE owns assembly/grading/titles/audio/export; ffmpeg keeps scene+silence detection, optical-flow retime, .cube LUTs (VSE has NO native LUT), hardware encode (no NVENC in API). Pin bpy API to 5.x `Strip`. Prior art to inspect: `BlenderMCP-VSE` fork (30+ VSE tools), `blender-vse-pipeline` skill.
- **Auto-edit market gap confirmed** (`research/auto-edit-landscape.md`): all 10 products (OpusClip/Descript/Gling/TimeBolt/...) stop at transcript→cut→reframe→caption; NONE automate b-roll/color/sound = Flow A's exact territory. Order of operations locked: transcript → dead-air cuts → structure → picture craft → sound last. Perception math: 5-min vlog ≈30k video tokens OK; 60-min never raw (transcript 30× cheaper). Craft: 12 sourced rules (hook ≤3s, visual change every 2-4s, J/L-cuts, correction-before-grade). Sound: duck 15-25dB under voice, −14 LUFS/−1 dBTP YouTube verified.
- **FinDecode-Reel-Skill found IN our repo** (`FinDecode-Reel-Skill/`, user-placed; report `research/findecode-reel-skill.md`): production manual for @findecode.in Hinglish fintech reels — ElevenLabs VO → silencedetect sentence cuts → cut-synced SFX → −14 LUFS → render → 3×3 contact-sheet QA. 13 steal items (sync snap, dual-polarity color, banned AI-slop gradients, 2-5 words/beat rule).
- **motion-remix** (`research/motion-remix.md`): 3-day-old MIT Python+OpenCV template — adapt 4 micro-patterns (ONE cue list drives cuts AND SFX; named-frame preview; text-fit contract; audio length clamp), ignore as system (no lint/QA/schema).
- **Instagram reel watched** (`reference/grammar/insta-reel-dgpy3pwgbiL.md`): 20.7s DSLABS reel, 13 shots ASL 1.6s, 3 whip-pans, faster-whisper Hindi VO + 83 burned-caption frames as ground truth. Structure: 0.25s artifact flash → question-hook → 6s demo → 6.6s uncut CTA.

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
- 2026-12-16: Scope locked (3 audiences, 2 flows + Flow C assist). Research round 2: SPEC + VSE + auto-edit + FinDecode + motion-remix + reel = 6 new docs.
- 2026-12-16: Canon grammar corpus 4/12 done (stripe, linear, figma, notion); 8 pending (anthropic, openai, apple, google, vander + 3 picks). GAP-REGISTER waits on corpus.
- 2026-12-17: Corpus COMPLETE — 15 specs in `reference/grammar/` (13 films + reel + style target + runway bonus). Style target decoded: @thejimmy.vision Pulse ad — locked laptop-frame camera, screen-in-frame cuts, green world + keyword pills, 16 Style DNA rules. GAP-REGISTER dispatched.

## Open tasks

- Build the Blender-MCP video-editing skill, start at SYNTHESIS milestone 1 (skeleton + render cost baseline).

## Reference material

- `reference/`: anthropic-keep-thinking-launch.mp4 (launch-film grammar), zach-d-rope-around-earth.mp4 (9:16 3D explainer captions), kurzgesagt-how-small-atom.mp4 (flat vector pacing), videowright-prompt-to-video.mp4 (code-rendered product video). Analysis per video in `reference/README.md`.

## Notes for future sessions

- "Fable mode" skill was requested by user on 2026-12-15 but does not exist in installed skills — ask user what they meant if it comes up again.
- Remotion/HyperFrames agent skills exist as external prior art — load/consult before building ours: `npx remotion skills add`, `npx skills add heygen-com/hyperframes`.
