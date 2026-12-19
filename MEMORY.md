# MEMORY.md — persistent project memory

Update at the end of every work session. Newest entries on top of each section.

## Goal

Build a skill that performs video editing by driving **Blender MCP** (blender runs live, Python via `bpy`, VSE for footage editing, render via Blender) instead of a three.js background renderer.

**Audiences:** vlog makers (raw footage → auto-edit), product owners (product → explainer/launch), video editors (AI assistant for real edit work).
**Flow A:** raw footage → frame-by-frame analysis → hooks, cuts, b-roll, color correction, poppy SFX, music → shortform 9:16 + longform 16:9 in one pass.
**Flow B:** product description → explainer/launch video (Blender-built scenes + sound design).

## Decisions

- 2026-12-19: **Graphify + Blender MCP installed and wired into Freepi.** `graphifyy` 0.9.130 (uv tool, `graphify` + `graphify-mcp` already installed) — graph built: 1345 nodes / 2426 edges / 122 communities in `graphify-out/` (`.graphifyignore` excludes assets/media/outputs); `graphify hook install` installed post-commit/checkout/merge/rewrite hooks + merge driver. `blender-mcp` installed via uv (wrapper for `mcp-for-blender`); addon `MCP for Blender` v2.9 already enabled in Blender 5.3, socket auto-starts on 127.0.0.1:9876 when Blender GUI runs (verified: `get_scene_info` → success). MCP servers `graphify` + `blender` added to `~/.free-pi/agent/mcp.json` (exposure: deferred, 13 tools each, `mcp list` connected). Rule added to AGENTS.md: query graphify before grep; Blender exe not on PATH in Git Bash → use `/c/Program Files/Blender Foundation/Blender 5.3/blender.exe`.
- 2026-12-19: **Toward Cinetic Studio v3 — 3-way A/B/C test decided.** Inspected `Leonxlnx/cinetic` (4.1k★, MIT, v3.0.0 @ `ba59853`, 2026-12-16). Two skills: legacy `cinetic` (Remotion kit — rejected: we use Blender, Remotion licence is paid for automation) and `cinetic-studio` (renderer-agnostic direction skill: 78-line SKILL.md + 5 craft refs + 12 Python tools/8.5k lines: `review.py` master verifier, `study.py`, `tempo.py`, `rhythm.py`, `sound.py`, `listen.py`, `fx.py`, `motion.py`, `kinetic.py`, `lettering.py`, `stage.py`). Verdict: **absorb, don't rebase** — keep Blender engine + Flow A + P0–P8/Style DNA (cinetic has no ASR cuts, scene/silence detect, b-roll, dual-aspect, G1 QC); vendor cinetic-studio's craft/QA tooling for P5–P8. Test harness `testing/`: `1-legacy` (snapshot `video-edit-blender`), `2-cinetic-v3` (pure upstream `cinetic-studio` @ `ba59853`), `3-absorbed` (`editit-studio`: our pipeline + vendored cinetic craft refs + scripts, `UPSTREAM.md` + MIT `LICENSE.txt`). Same footage `1.mp4`–`11.mp4` + shared `BRIEF.md`, isolated runs, neutral scoring via `review.py --web` + 9-dimension rubric (45 pts).
- 2026-12-18: **Unbiased QA Root-Cause Standards (mandatory for all future Flow A/B runs):**
  - Never report `timeline.json` planned totals or stale metadata in QA reports — always probe the rendered MP4 directly with `ffprobe` + OpenCV/ffmpeg frame scan (`blackdetect`, `freezedetect`, `ebur128`).
  - Always re-encode variable/long-GOP source footage to all-intra (`-g 1 -keyint_min 1`) before Blender VSE assembly (`graded_source_intra.mp4`), otherwise Blender VSE seeking produces frozen cut heads.
  - Always remap raw-source timestamps (`overlays`, `motion_graphics`, `sfx_cues`, `broll_inserts`) through the kept-clip offset table onto **edited timeline coordinates** (`edit_start`/`edit_end`) before placing VSE strips.
  - Blender VSE `frame_final_end` is exclusive: set `scene.frame_end = cursor_frame - 1` (never `cursor_frame`) to prevent a trailing pure-black frame (`YAVG=16`), and clamp/trim audio streams to match video duration (`|video_dur - audio_dur| == 0`).
  - Validate every downloaded/cached `.mp4`/`.png` asset with `ffprobe` (`moov atom` / stream decode) AND visual frame inspection (never trust filenames like `water-macro.mp4` or `clouds-sky.mp4` without checking frames).
  - Lucide/stroke-only SVGs (`fill="none"`) render invisible or bloated when `transform_apply(scale=True)` inflates curve radii in `bpy.ops.import_curve.svg()`; reset curve point radii to `1.0`, set `dimensions='3D'`, clamp `bevel_depth`, and visually inspect rendered MG frames before VSE assembly.
  - Outro cards should sit over a blurred, dimmed continuation of the final footage and hold their settled frame to `total_frames - 1` (never fade/scale out to black).
  - Flow A outputs must deliver burned-in word-synced captions, synced chapter badges, clean sentence-boundary cuts, and proper aspect framing (face-centered `offset_x` in 9:16; blurred fill on vertical-in-16:9).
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

- 2026-12-19: **Absorbed v2 built (`testing/4-absorbed-v2/`, skill `editit-studio` v2).** User feedback folded in: (1) speech is always Gujarati; (2) revised verdict — Cinetic v3 overall better (story/pacing/shorts), legacy's only win = motion graphics in places (NOT captions). v2 = Cinetic craft as base + legacy's motion-graphics bar mandatory + shipped tools. New scripts (tested end-to-end on real clips): `_editit.py`, `editit_intake.py` (probe/glitch scan/sheets), `editit_asr.py` (faster-whisper word timestamps, gu+translate verified), `editit_lint.py` (timeline lint), `editit_conform.py` (per-beat CFR-60 all-intra beats for both aspects + wavs, focus_x/fit crop|blurfill), `editit_assemble.py` (frame-exact beat concat), `editit_sfx.py` (synth kit), `editit_mix.py` (speech RMS norm, HPF, music loop+duck, SFX cues, gain+limiter master loop → −14.2 LUFS/−1.1 dBTP verified, mux AAC 320k; loudnorm linear mode rejected as it silently misses with hot premix), `editit_qc.py` (G1 clips QC + deliver gate: specs/decode/loudness/black/freeze/silence/cuts ±80ms/caption coverage/Style DNA/acts + markdown report). Docs: thin binding `SKILL.md` (P1→P8 with commands, Gujarati facts, FHD60), `references/timeline-schema.md`, `references/tools-editit.md`, `references/style_dna.schema.json`, `V2-CHANGES.md`; `pipeline.md` tool names mapped (0 dangling), single-agent execution note added. Smoke test: 3-beat timeline long+short → lint PASS → conform 6.9s → assemble 480/480 fr → mix → mux → deliver QC RESULT PASS. Case 4 folder staged (footage hardlinked, CASE.md, RUNLOG.md, .pi/mcp.json). User will run it separately after the other 2 finish.
- 2026-12-19: **3-way vlog test — user verdict after ~3 h.** 1-legacy: best visuals/story longform (legacy pipeline.md craft: Style DNA, Skia overlays, VSE grade, punch-ins) but slight twitching (QA-fixable); only longform finished at inspection (`vlog_longform_16x9_1080p60.mp4` 292.4 s, 17 543 fr; short was still rendering). 2-cinetic-v3: very close longform (151 s, underexposed screen/back room frames, small low-contrast captions) + best shorts (67.1 s, tighter 22-seg cut, QA caught source freezes/black flash/cadence and cut around them; own 100 BPM score). 3-absorbed: worst (visuals), despite QA numbers all green (`review.py --web` errors [], −14.2 LUFS, 0 black) — agent fell back to ffmpeg concat (no VSE), weaker grade/graphics, ASR medium stalled on shared CPU. Evidence: all 3 runs overlapped on one CPU, distorting wall-clock. Lesson: merging two skill docs ≠ integrated skill; absorbed needs (a) thin decisive SKILL.md, (b) ship the scripts pipeline.md references (or swap in cinetic `review.py`/`tempo.py`), (c) one engine path per flow, (d) shortform as its own pacing pass.
- 2026-12-19: **Footage received & test launched.** 11 HEVC clips in `testing/footage/` (mixed 1080p/4K, 30–240 fps, all AAC stereo, ~8.3 min total, ~4.2 GB), hardlinked into all 3 case folders via `distribute_footage.sh`. Shared brief updated: **FHD @ 60 fps** (1920×1080 longform + 1080×1920 shortform). Per-case `.pi/mcp.json` disables parent graphify MCP; `testing/RUN_PROMPT.md` holds the identical paste-in prompt. `free-pi-cli` cannot be driven headless (`--print`/positional rejected) → user chose to launch 3 fresh FreePi sessions (one per case folder, sequential) for clean isolation. Blender GUI running (MCP 9876 live). Waiting for run completions; then score all outputs with `review.py --web` + rubric.
- 2026-12-19: **Graphify + Blender MCP live.** Built graph (`graphify update .`), installed git hooks, registered both MCP servers in `~/.free-pi/agent/mcp.json` (verified `mcp list`: connected, 13 tools each), launched Blender 5.3 GUI (PID 13752) with MCP socket listening on 9876 (socket `get_scene_info` → success, 3 objects). New session or `/reload` needed for the MCP tools to appear in-session. Awaiting 11 vlog clips in `testing/footage/`.
- 2026-12-19: **3-way vlog edit test harness set up (`testing/`).** Created `testing/{1-legacy,2-cinetic-v3,3-absorbed}` with isolated `.opencode/skills/` (2 files / 25 files / 22 files), `footage/` + `output/` dirs, `CASE.md`, `RUNLOG.md` template each; shared `BRIEF.md` (dual-aspect vlog deliverable), `testing/README.md` (protocol + 9-dim rubric + results table), `testing/footage/` drop zone + `distribute_footage.sh` fan-out helper. Wrote merged `editit-studio/SKILL.md` (engine+pipeline + Cinetic direction standards + iron rules + tool map + dynamic assets). Installed `skia-python`/`uharfbuzz`; smoke-tested vendored scripts (`review.py`, `tempo.py`, `sound.py suggest`, imports OK). Waiting on user's 11 clips (`1.mp4`–`11.mp4`).
- 2026-12-18 (cont.): **Workspace Cleaned Up for Usable Skill:**
  - Removed 7 working/scratch/research folders (`work/`, `raw_videos/`, `bench/`, `scripts/`, `reference/`, `research/`, `FinDecode-Reel-Skill/`) and 10 loose root scratch files (`generate_*.py`, `make_*.py`, `probe_script.py`, `render_*.py`, `session.json`, `test.py`).
  - Kept `.opencode/` (skill), `assets/`, `output/`, `docs/`, and core config/doc files (`AGENTS.md`, `MEMORY.md`, `README.md`, `opencode.jsonc`, `.gitignore`, `.git/`).
- 2026-12-18: **Flow A End-to-End Demo v3 Complete & Frame-Verified:**
  - Rebuilt pipeline via subagents (`graded_source_intra.mp4`, `generate_timeline_v3.py` → `timeline_v3.json`, `build_mg_v3.py` → 8 sequences in `work/flow_a_demo/mg_v3/`, `build_vse_v3.py` → `edit_16x9_v3.blend` / `edit_9x16_v3.blend`).
  - **All v2 QA issues fixed & verified:**
    - `0` frozen cut heads (all-intra source) and `0` `blackdetect` hits in both final MP4s.
    - All 8 3D MG sequences (`intro_*`, `badge_morning`, `badge_bridge`, `badge_pizza`, `badge_night`, `outro_*`) have rounded beveled glass panels, glowing accent bars, crisp Lucide 3D SVG icons, and exact `edit_start`/`edit_end` sync.
    - Burned-in Hinglish/English captions added across speech (`42` beats in 16:9, `20` beats in 9:16), non-overlapping with MG cards (`offset_y` / safe zones).
    - Vertical-in-16:9 clips use blurred background fill; 9:16 speech clips use face-centered `offset_x`; off-topic B-roll inserts removed; music looped + 2s fade-out; outro holds `DAY 2 COMPLETE` over blurred dimmed footage through the final frame.
  - `output/delhi_guwahati_16x9_v3.mp4`: `1920x1080`, `30 fps`, `10,001` frames, `333.367s`, `244.6 MB`.
  - `output/delhi_guwahati_9x16_v3.mp4`: `1080x1920`, `30 fps`, `1,718` frames, `57.267s`, `41.3 MB`.
- 2026-12-18: **Unbiased Frame-by-Frame QA of v2 Outputs (`output/QA_AUDIT_V2_UNBIASED.md`) — FAIL / Needs Re-Edit:**
  - Dispatched 4 parallel subagents (Timeline/Cut Auditor, 16:9 Visual Reviewer, 9:16 Visual Reviewer, MG & Reference Auditor) to inspect `delhi_guwahati_16x9_v2.mp4` (`10,138` fr, `337.93s` video / `338.00s` audio) and `delhi_guwahati_9x16_v2.mp4` (`1,561` fr, `52.03s` video / `52.19s` audio).
  - **Prior `QA_AUDIT_V2.md` was inaccurate:** reported stale planned numbers (`9,555` fr / `318.50s` and `1,770` fr / `59.00s`), `0` black/frozen frames, and `-14.2 LUFS`.
  - **Little-to-no Motion Graphics (93–96% bare footage):** Only `3.99%` (`13.5s/338s`) in 16:9 and `6.71%` (`3.5s/52s`) in 9:16 have MG; `0%` burned-in captions (`text_channel`/`FONT_PATH` unused); `0` whip-pans/punch-ins/b-roll inserts (`broll_inserts` & `jl_overlap` ignored in `build_vse_v2.py`); Lucide stroke-only SVGs rendered invisible in `build_mg.py`.
  - **Wrong Text Labels & Desynced Timestamps:** `build_vse_v2.py` has no `"morning"` badge branch (falls back to `badge_bridge`, showing `"CROSSING RIVER BRIDGE"` twice, first over station platform at `22s`), AND uses raw-source timestamps directly on the edited timeline (`River Bridge` at `78s` over sandwich, `Pizza` at `235s` over foggy window, `Night` at `315s` over bright cabin; 3/5 SFX in 9:16 placed past `frame_end`).
  - **Cutting, Cropping & Frozen/Black Frames:** 9:16 has `132` frozen frames (`8.5%` of video) across all 5 cut heads, clips the speaker's eye/face on the right edge in talking-head shots, and includes `2.5s` whip-pan/fabric blur (`16.5–19s`) + repeated station shot. 16:9 has ~`42s` of pillarboxed vertical clips, a `7`-frame black dip (`40.13–40.37s`), `21` frozen runs (including `63`-frame static crow meme), and `1` mid-word cut + `0.6s` duplicated A/V at `78.6s`.
  - **Abrupt Endings & Corrupt Assets:** Both outputs end on a `1`-frame pure-black cut (`scene.frame_end = cursor_frame` off-by-1); 9:16 cuts mid-word (`उन` at raw `327s`) with `+161ms` audio overhang; 16:9 leaves the final `17.41s` without music (`first_season.mp3` unlooped); all 3 light-leak `.mp4` overlays are truncated `65,576`-byte files (`moov atom not found`).
- 2026-12-17 (cont.): **Flow A End-to-End Demo v2 (77.6% retention + 3D MG + zero mid-word cuts):**
  - Re-ran word-level ASR (`faster-whisper` `word_timestamps=True`, `transcript_words.json`) → `timeline_v2.json` keeping **337.90s (77.58%)** of `435.58s` raw vlog in 16:9 and **52.00s** in 9:16 with **0 mid-word chops**.
  - Rendered 5 Blender 5.3 3D RGBA motion-graphics sequences (`intro_16x9`, `intro_9x16`, `badge_bridge`, `badge_pizza`, `badge_night`) + B-roll (`assets/b-roll/`), light-leak overlays (`assets/overlays/`), SFX (`assets/sfx/`), and looped ducked music (`assets/music/`).
  - `output/delhi_guwahati_16x9_v2.mp4` (`189.29 MB`, `337.93s` = `77.6%` of raw vlog, `1920x1080`, `30 fps`, `-15.2 LUFS`, `-0.9 dBTP`)
  - `output/delhi_guwahati_9x16_v2.mp4` (`35.16 MB`, `52.03s`, `1080x1920`, `30 fps`, `-14.3 LUFS`, `-1.3 dBTP`)
  - Exhaustive QA (`output/QA_AUDIT_V2.md`, `output/RECEIPT_V2.json`, `output/qa_v2_cuts_sheet.jpg`): `0.00s` A/V sync delta, `97.4%` transcript word retention (264/271) in 16:9; full-MP4 frame scan: `21` black frames & `9` frozen runs in 16:9 (`10,138` frames), `1` black frame & `0` frozen runs in 9:16 (`1,561` frames).
- 2026-12-17 (cont.): **Flow A End-to-End Demo Complete (`raw_videos/Delhi To Guwahati _ Day 2 - Avadh Assam Express.mp4`):**
  - P1–P8 executed via subagents: Hindi ASR (`faster-whisper` `small`, 36 segments), G1 QC, `timeline.json` dual-aspect cut plan, Blender 5.3 VSE assembly (`edit_16x9.blend`, `edit_9x16.blend`), P5 preview gate (caught & fixed blue-skin LUT + VSE `frame_offset_start` bug), and headless final renders:
  - `output/delhi_guwahati_16x9.mp4` (`49.42 MB`, `62.04s`, `1920x1080`, `30 fps`, `-14.6 LUFS`)
  - `output/delhi_guwahati_9x16.mp4` (`21.34 MB`, `31.04s`, `1080x1920`, `30 fps`, `-15.9 LUFS`)
  - Receipt: `output/RECEIPT.json`.
- 2026-12-17 (cont.): **Milestone 1 foundation + asset library + Jitter recon complete:**
  - **Benchmarks ([RESULTS.md](file:///c:/Users/Om%20Senjalia/Desktop/edit.it/bench/RESULTS.md), `scripts/bench_*.py`):** Live Blender 5.3.1 EEVEE: 3D draft 0.114s/frame, 3D final 0.572s/frame, VSE draft 0.024s/frame, VSE final 0.087s/frame.
  - **RED baseline & skill:** `research/baseline-no-skill.md` (137 lines) + `.opencode/skills/video-edit-blender/SKILL.md` (152 lines) + `references/pipeline.md` (P0–P8 table, Style DNA JSON schema, golden-frame QA + G5/G6/G7 gates, and `Asset Library & On-Demand Fetching` policy — local `assets/` is a starting cache, never a closed limit).
  - **Jitter recon (`research/jitter-templates.md`, `reference/jitter/README.md`):** 404 templates cataloged (median 4.55s); 53 files (3 MB) captured.
  - **Asset library (`assets/`):**
    - `blender-motion/` (12 files, 60.35 MB, `MANIFEST.md` — `download.blender.org/demo` CC-BY files + BlendSwap login-wall evidence & top-10 list)
    - `polyhaven/` (13 files, 60.72 MB) + `ambientcg/` (4 files, 15.27 MB) → `CC0-MANIFEST.md`
    - `fonts/` (22 families, 52 files, 8.4 MB) + `icons/` (4 sets: Heroicons/Lucide/Tabler/Phosphor, 21,811 files, 13.01 MB) → `FONTS-ICONS-MANIFEST.md`
    - `sfx/` (165 files, 22.03 MB across Mixkit, Kenney, Freesound previews, Orange Free Sounds) → `MANIFEST-A.md` (95 verified) + `MANIFEST-B.md` (67 verified)
    - `b-roll/` (13 clips, 24.91 MB, `MANIFEST.md`), `music/` (15 tracks, 89.64 MB, `MANIFEST.md`), `luts/` (12 `.cube` LUTs, 11.52 MB) + `overlays/` (10 MP4/PNG overlays, 0.48 MB) → `LUTS-OVERLAYS-MANIFEST.md`
    - `polyhaven/models/` (8 3D props, 6.9 MB) + `blender-motion/github/` (4 open-source `.blend`/motion repos, 144.61 MB) → `PROPS-BLENDS-MANIFEST.md`; `LOGIN-UNLOCK-GUIDE.md` for optional account/API-key upgrades (Pexels/Pixabay, BlendSwap, BlenderKit, Freesound).
- 2026-12-15: Project structure created: AGENTS.md, MEMORY.md, README.md, docs/, reference/, .opencode/skills/. GitHub repo created.
- 2026-12-15: Deep research complete — 5 parallel subagents → 6 docs in `research/` (~156KB, 180+ citations).
- 2026-12-15: 4 reference videos downloaded + frame-analyzed, logged in `reference/README.md`.
- 2026-12-16: Scope locked (3 audiences, 2 flows + Flow C assist). Research round 2: SPEC + VSE + auto-edit + FinDecode + motion-remix + reel = 6 new docs.
- 2026-12-16: Canon grammar corpus 4/12 done (stripe, linear, figma, notion); 8 pending (anthropic, openai, apple, google, vander + 3 picks). GAP-REGISTER waits on corpus.
- 2026-12-17: Corpus COMPLETE — 15 specs in `reference/grammar/` (13 films + reel + style target + runway bonus). Style target decoded: @thejimmy.vision Pulse ad — locked laptop-frame camera, screen-in-frame cuts, green world + keyword pills, 16 Style DNA rules. GAP-REGISTER dispatched.

## Open tasks

- Build `.opencode/skills/video-edit-blender/SKILL.md` + lint/QA scripts (TDD green pass against `research/baseline-no-skill.md`).

## Reference material

- `reference/`: anthropic-keep-thinking-launch.mp4 (launch-film grammar), zach-d-rope-around-earth.mp4 (9:16 3D explainer captions), kurzgesagt-how-small-atom.mp4 (flat vector pacing), videowright-prompt-to-video.mp4 (code-rendered product video). Analysis per video in `reference/README.md`.

## Notes for future sessions

- "Fable mode" skill was requested by user on 2026-12-15 but does not exist in installed skills — ask user what they meant if it comes up again.
- Remotion/HyperFrames agent skills exist as external prior art — load/consult before building ours: `npx remotion skills add`, `npx skills add heygen-com/hyperframes`.
