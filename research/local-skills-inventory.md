# Local skills inventory — video / motion / sound / presentation

Date: 2026-12-15. Read-only survey of installed skills for the new edit.it Blender-MCP video skill.
Searched: `C:\Users\Om Senjalia\.config\opencode\skills\` (OP), `C:\Users\Om Senjalia\.claude\skills\` (CL), `C:\Users\Om Senjalia\.agents\skills\` (AG).
Every video/motion/sound/presentation skill found in the three roots appears below (47 rows). Ratings: HIGH = steal directly, MED = adapt pattern, LOW = unrelated.

Path legend: `OP\…` = `C:\Users\Om Senjalia\.config\opencode\skills\…`, `CL\…` = `C:\Users\Om Senjalia\.claude\skills\…`, `AG\…` = `C:\Users\Om Senjalia\.agents\skills\…`.
Notes: `CL\.trash\` holds a deleted `awwwards-animation` (not active). Project-local `edit.it\.opencode\skills` was out of scope for this survey.

## Inventory table

| Skill | ID | Path | What it does | Reuse | Why (one line) |
|---|---|---|---|---|---|
| video-director | video-director | OP\video-director\video-director\SKILL.md | Direct/build/verify coded short films: phase gates, 13 principles, QA scripts | **HIGH** | Whole workflow + numeric gates port to Blender; scripts are ffmpeg/python, engine-agnostic |
| take-one | take-one | CL\take-one\SKILL.md | 12-job studio pipeline from brief to delivered short film, with fresh-eyes review | **HIGH** | Best process/review/revision discipline found; scripts (audits, springs, review pack) reusable |
| rossark-motion-skill | rossark-motion-skill | OP\rossark-motion-skill\SKILL.md | "Bring anything to life": motion recipes by subject, acting math, reference-video measurement | **HIGH** | Numeric motion craft (amplitudes, curves, follow-through formulas) is engine-agnostic |
| huashu-motion | huashu-motion | OP\huashu-motion\skills\huashu-motion\SKILL.md | Director-first launch/explainer films as code; CLI with QA, beats, sound, studio point-at-frame | **HIGH** | Gates + energy-curve QA + beat-locked sound doctrine transfer; CLI is HTML-bound but patterns not |
| reanimate | reanimate | OP\reanimate\skills\reanimate\SKILL.md | Clone any reference animation frame-by-frame, verify with diff sheets until numbers pass | **HIGH** | The verify-loop contract (spec rows → capture → compare → fix) is the model for "make it like X" |
| earshot | earshot | OP\earshot\skills\earshot\SKILL.md | Make + measure + listen to sounds locally; motion-video SFX study with measured numbers | **HIGH** | Only skill that lets a deaf agent judge audio by measurement; SFX numbers measured on 39 videos |
| real-sound | real-sound | OP\earshot\skills\real-sound\SKILL.md | Professional soundtrack pipeline from real recordings: cues → source → mix → QA → master → mux | **HIGH** | Cue-list-from-picture + deterministic mixer + measured QA is exactly the Blender audio plan |
| huashu-art-motion | huashu-art-motion | OP\huashu-art-motion\SKILL.md | Art-style animation: storyboard lint, style recipes, film gates, deliver gate (Chinese) | **MED** | Storyboard lint + red-light delivery gates + "six ways to fail" checklist adapt well |
| explainroo | explainroo | OP\explainroo\skills\explainroo\SKILL.md | One CLI turns script.md + scenes.js into narrated MP4 (local TTS, word alignment, verify) | **MED** | Pipeline order (narration first, stills, check, verify) is the pattern; the tool itself is not Blender |
| argo-guide | argo-guide | OP\argo\skills\argo-guide\SKILL.md | Playwright-scripted product demo videos with AI voiceover and overlay blocks | **MED** | Overlay/transition/freeze-frame vocabulary + scenes-manifest idea transfer; screen-recording core does not |
| video-explainer | video-explainer | CL\video-explainer\SKILL.md | Strategy-adaptive explainer production; objective MP4 verify + SHA-256-bound independent review | **MED** | Receipt/stale-gate pattern (changed artifact invalidates review) is a strong acceptance idea |
| design-motion | design-motion | CL\gstack\design-motion\SKILL.md | Loop an approved design as MP4/GIF: rebuild frame, fake-clock capture, seam/rest/overflow checks | **MED** | Loop-seam + rest-state + overflow motion checks are directly portable verification ideas |
| slack-gif-creator | slack-gif-creator | OP\anthropics-skills\skills\slack-gif-creator\SKILL.md | Animated GIFs for Slack: GIFBuilder, validators, easing lib, animation concepts | **MED** | `core/easing.py` + named animation vocabulary (pulse, bounce, explode) are small reusable assets |
| remotion-markup | remotion-markup | CL\remotion-markup\SKILL.md | Index of Remotion craft: timing, sequencing, VO, captions, transitions, motion blur, FFmpeg | **MED** | Cross-cutting technique names + timing/sequencing rules transfer; React API specifics do not |
| remotion-captions | remotion-captions | CL\remotion-captions\SKILL.md | Generate/display/import captions (transcribe, SRT) | **MED** | Caption workflow (transcribe → style → time to words) is engine-agnostic |
| remotion-render | remotion-render | CL\remotion-render\SKILL.md | Export strategy incl. transparent video | **MED** | Encode/transparent-output notes adapt to Blender encode settings |
| remotion-best-practices | remotion-best-practices | CL\remotion-best-practices\SKILL.md | Router page linking all remotion-* skills | **MED** | Router pattern (thin index → deep files) is how our skill should structure references |
| remotion-interactivity | remotion-interactivity | CL\remotion-interactivity\SKILL.md | `interpolate()` animation rules, path morphing, editable markup | **MED** | Easing/interpolation guidance transfers; DOM interactivity does not |
| remotion-create | remotion-create | CL\remotion-create\SKILL.md | Scaffold a new Remotion project, design a multi-scene video | LOW | Scaffolding is React-project specific |
| remotion-docs | remotion-docs | CL\remotion-docs\SKILL.md | Search/fetch Remotion docs | LOW | Docs lookup for another engine |
| remotion-maps | remotion-maps | CL\remotion-maps\SKILL.md | Map animation techniques (Mapbox/MapLibre/Cesium/static) | LOW | Map rendering only; useful if a future map shot is needed |
| remotion-multimedia | remotion-multimedia | CL\remotion-multimedia\SKILL.md | Probe audio/video duration and dimensions (Mediabunny) | LOW | 13-line API note for one library |
| remotion-saas | remotion-saas | CL\remotion-saas\SKILL.md | Embed Remotion player in an app | LOW | In-player playback, not video production |
| remotion-studio | remotion-studio | CL\remotion-studio\SKILL.md | Preview flags for Remotion Studio | LOW | Tool-specific preview |
| remotion-upgrade | remotion-upgrade | CL\remotion-upgrade\SKILL.md | Upgrade Remotion packages | LOW | Version bump instructions |
| explainroo engine | — | (bundled in OP\explainroo) | Not a separate skill; listed for completeness | — | — |
| take-one styles | — | (CL\take-one\references\styles\*) | 21 style recipe files (see detailed section) | (HIGH) | Counted under take-one |
| anthropic | anthropic | CL\anthropic\SKILL.md | Locked-horizon Anthropic-style launch film (9:16, three.js, spec.json→build.py) | **MED** | Reel recipe + Spec/Taste doc structure; renderer is three.js not Blender |
| kurzgesagt | kurzgesagt | CL\kurzgesagt\SKILL.md | Flat-vector space explainer shot, planets to scale | MED | Style recipe + "Taste" gate structure; engine not Blender |
| vox | vox | CL\vox\SKILL.md | Vox paper-collage explainer shot with style kit + map data | MED | Style-kit structure ("Write a new scene") is a good recipe format |
| ps2 | ps2 | CL\ps2\SKILL.md | PS2-era game scene on an old TV, with HUD | MED | Retro-look recipe; timing/caption conventions transfer |
| minecraft | minecraft | CL\minecraft\SKILL.md | Blocky voxel build animation, procedural 16×16 textures | MED | Staged "drop with bounce" choreography pattern transfers to Blender rigid motion |
| low-poly | low-poly | CL\low-poly\SKILL.md | PS1/N64 low-poly short: dithering, wobbly vertices, yellow captions | MED | Retro grade recipe; caption style spec transferable |
| graph | graph | CL\graph\SKILL.md | Line graph draws itself while a number counts with the tip | MED | Data-story shot recipe (counter lands on final value) transfers directly |
| minimalistic-graphics | minimalistic-graphics | CL\minimalistic-graphics\SKILL.md | Calm B/W line-art one-dot animation | MED | Minimal motion grammar; structure of Spec/Taste transferable |
| dan-koe | dan-koe | CL\dan-koe\SKILL.md | B/W line-art compounding tree, pulse ring, spark | MED | Same reel format; quiet-motion pacing notes |
| stick-figure | stick-figure | CL\stick-figure\SKILL.md | Stick-figure explainer reel, VO word-timed shots, synth SFX, parallel render | **MED** | VO-warp timing (shots re-timed to new take) + caption-band safe zones are directly stealable |
| roblox | roblox | CL\roblox\SKILL.md | Roblox-style blocky character short with character/pose/prop kit | MED | Character kit + pose library pattern matches Blender armature work |
| zach-d-films | zach-d-films | CL\zach-d-films\SKILL.md | 3D cartoon "what if" explainer (three.js engine: shots, human rig, props, DOF/bloom) | **MED** | Shot-list-as-code structure (`SHOTS[{start,end,build}]`) + caption beats = our scene model |
| zach-3d-films | zach-3d-films | CL\zach-3d-films\SKILL.md | Alias of zach-d-films (12-line pointer) | LOW | Duplicate pointer, no content of its own |
| map-route | map-route | CL\map-route\SKILL.md | 3D map route draws itself, pin drops, ETA card counts down | MED | Card/counter choreography transfers |
| sims | sims | CL\sims\SKILL.md | The Sims-style room scene, need bars, pop-up message | MED | UI-overlay-in-scene recipe + all-procedural textures note |
| breakdown | breakdown | CL\breakdown\SKILL.md | Exploded-view 3D teardown with leader lines and labels | MED | Exploded-view choreography + label leader lines map to Blender directly |
| slides | slides | AG\slides\SKILL.md | Strategic HTML presentations (Chart.js, tokens, copywriting formulas) | LOW | Presentation, not motion; only structure/copy formulas overlap |
| design | design | AG\design\SKILL.md | Brand/logo/banner/social design suite incl. HTML presentations | LOW | Static brand design; no motion craft |
| canvas-design | canvas-design | OP\anthropics-skills\skills\canvas-design\SKILL.md | Static poster/art PNG+PDF with a "design philosophy" step | LOW | Static composition only; the philosophy-then-build idea is noted below |
| pptx | pptx | OP\anthropics-skills\skills\pptx\SKILL.md | Create/edit/analyze PowerPoint decks, with QA gates | LOW | Deck production; QA-gate shape is the only transferable bit |
| theme-factory | theme-factory | OP\anthropics-skills\skills\theme-factory\SKILL.md | Apply one of 10 color/font themes to any artifact | LOW | Theming only |
| algorithmic-art | algorithmic-art | OP\anthropics-skills\skills\algorithmic-art\SKILL.md | p5.js generative art, seeded randomness, parameter exploration | LOW | Seeded-random discipline overlaps; art style unrelated |

## Detailed sections — HIGH skills

### 1. video-director (OP\video-director\video-director\SKILL.md, 321 lines + METHODOLOGY.md, references/, scripts/)

One-line: the harness for directing coded films — "the prompt is 10%, the harness is 90%."

Technique inventory:
- **Phase gates with cheap artifacts first**: Intake → Treatment (`TREATMENT.md`) → Timeline (`timeline.json`, every beat in seconds) → Look proof (2–4 full-size stills) → Build (one shot at a time, transition strips) → Sound → Render & measure → Independent review → Deliver. Each phase gates the next.
- **Dials decided before treatment**: clock (music grid / voice / reads, with precedence rules), continuity mode (one-shape / journey / morph-chain / cut-on-beat / chaptered + coupling rules), register (4 presets with fps, spring ζ, blur, grain numbers), text policy (type-as-hero / in-world / none).
- **13 principles, each with rule + why + check**: hook by 3 s readable muted (84 px hook / 48 px CTA floors, 7:1 contrast), one constant + one hero moment at 60–90 %, cue every reveal (anti-slideshow/screensaver), reads set shot length, vary pace (interval halving, new info every 2–4 s), objects carry continuity, one accent colour, phone legibility (measure rendered pixels at 360 px), motion weight (easing by role: entrance strong ease-out, exit ease-in at half duration, springs for mass, children lag parents 2–4 frames, one overshoot per move), sound on the same clock, truth on screen (FACTS.md), escape the default (benchmark + 3 structures, ban AI fingerprints), say searchable terms.
- **Build contract (any engine)**: time is the only input (no `Date.now()`, seeded PRNG, seekable libs only), one timeline file drives picture/SFX/score/captions/checks, page contract `DUR/FPS/seek(t)/READY/TEXTS(t)/CUES`.
- **Prompt structure**: `<inputs> <direction> <structure> <truth> <build> <checks> <start>`; "numbers, not adjectives" (0.6 s ease-out, ζ 0.8, 64 px).
- **Quality gates**: `scripts/check_timeline.py` (hook legibility by 3 s, size floors, terms said+shown), `scripts/qa_video.py` (contact sheets per beat, 360 px phone sheet, hook sheet, render vs plan, font size/contrast, pops/flashes/frozen stretches, cut detection vs plan, loudness/true peak/loudest moment/silences, loop seam), transition strips, independent fresh-context critic that must restate the film's message from frames alone.
- **Revision discipline**: fix card (timecode scope, must-not-change, observable target, fake-shortcuts), fix worst three, **frame-diff outside scope must be pixel-identical before encoding** (never diff MP4s).
- Definition-of-done checklist (14 items, all measurable).

Bundled scripts: `scripts/check_timeline.py` (14 KB), `scripts/qa_video.py` (34 KB; needs ffmpeg/ffprobe, numpy, Pillow) — both engine-agnostic on MP4 input, directly runnable against Blender renders. `tests/` proves them (pytest).

Reuse: **HIGH** — steal the phase-gate table, the 13 checks, the build contract, and both QA scripts as-is.

### 2. take-one (CL\take-one\SKILL.md, 202 lines, 47 KB + 40 references + 60 scripts)

One-line: a studio of twelve named jobs (strategist → creative director → writer → voice director → art director → storyboard artist → cinematographer → composer → sound designer → editor → reviewer → social copywriter) run as one pipeline.

Technique inventory:
- **Intake discipline**: one plain question ("finished first take or in stages?"), cost always stated before spend, spend ledger `spend.md`, token-size estimates, stop points listed.
- **Brand pack before pitch** (measured palette, fonts, exact lines, claims check) — no build starts without it.
- **Words timed before storyboard** (~2 words/s + gaps); shot times come from the word count.
- **Storyboard as a table** (time | what happens | read(s) | on-screen words | transition out) then **storyboard drawn** (one rough frame per shot on one sheet, `scripts/storyboard-sheet.sh`).
- **Character department**: real skeleton, fixed bone lengths, joint limits, 2-bone IK, foot planting, pose library, motion tests approved before scenes animate ("stills approved, film failed" lesson).
- **Route pitch best-first** with ceiling + price per route (code+pictures+moving shots / code+pictures / code only).
- **Stills gate before first export**: one frame per beat, full size + 360 px sheet; `scripts/text-audit.mjs` (every drawn word: phone size, time on screen, corners, overlap, NaN), `plate-audit.mjs`, `edge-audit.mjs`, `before-the-first-cut.md` walk.
- **Review**: own pass (2 fix rounds max) then **fresh-eyes reviewer who saw none of the work**; bar = 8 on every axis; reviewer pack via `scripts/review-pack.sh`; score honestly from the exported MP4; 2 reviewer rounds max, stop when score doesn't move.
- **Render+sound**: parallel render (`render-parallel.sh`), subframe motion blur `SUB=8` for smooth styles only, music cut so drop/silence land on beats, SFX hits on visual events.
- **Deliver**: honest report, POSTS.md social copy, review room (user pins notes on frames), notes = next take.
- Lessons: never cover a face (face audit per aspect ratio), vertical = recompose not crop, reference beats written brief, show-don't-tell (capture the real product).

Bundled scripts (reusable): `text-audit.mjs`, `plate-audit.mjs`, `edge-audit.mjs`, `gate.mjs` (determinism, contract, dead air, pops), `springs.js` (closed-form springs), `life.js` (blinks/eyes/limbs), `frames.mjs`/`contact-sheet.sh`/`storyboard-sheet.sh`, `review-pack.sh`, `review-room/` (local note-on-frame page), `songmap.py` (tempo/beats/loudness/silences), `music/` engine (deterministic score to exact length), `vo.py`, `analyze-style.mjs`.

Reuse: **HIGH** — process, review contract, audits, springs, review room.

### 3. rossark-motion-skill (OP\rossark-motion-skill\SKILL.md, 346 lines + MOTION.md, templates/, tools/)

One-line: numeric recipes for making drawn things feel alive — calm, believable, no teleporting.

Technique inventory:
- **12 principles**: never teleport, calm by default, small amplitudes (halve when unsure), arcs and pivots (rotate around joint, never slide), overlap/follow-through via phase delay along chain, seeded per-item variety (never `Math.random()` per frame), one main action + 2–3 idle loops, opacity only to appear/disappear, layout never moves, reduced-motion = still, nothing runs unseen, minimum frame counts (≥100 ms fast moves; 60 fps for flicker-free).
- **Engine abstraction**: loop clock vs one-shot clock; keyframe `track()` (stops at keys — one move) vs `flow()` (passes through — acting); helpers `wave/loop/bell/seg/seeded`; curve rules: travel = ease-in-out `bezier(0.77,0,0.175,1)`, arrive = ease-out `bezier(0.23,1,0.32,1)`, leave = ease-in, endless loops linear.
- **Recipe table by subject** with amplitudes/periods: breathing 1–2 units/3–5 s, blink every 3–4 s (close 110 ms, hold 30–50 ms, reopen 190 ms), plant sway 1.5–4°, fire two-period flicker (700+1100 ms), rain seeded ±20 % speed, gears by tooth ratio, chart draw-on with 40–80 ms stagger, etc.
- **Acting section**: poses flow (never `track` for acting), moving holds (idle layer on every channel), layering formula `final = pose + idle + follow-through + accents`, follow-through by delay (60–150 ms, 0.3–0.6 strength, explicit counter-motion/trailing formulas), two-segment limb angles (a,e) with gesture table (wave 60°/+110°…), 2.5D yaw turn slide percentages, weight shift, landing (air time, squash 15–20 %, volume keep `width = 1/sy^0.6`), symmetry breaking, hanging feet in air, height-scaled shadow, prop rules (enters moving, rolling angle=Δx/r, strike contact mid-swing), camera-angle-as-build (head-width ratios), "alive" checklist (9 items).
- **Working from a reference video** (section 10): ffprobe → full-fps contact sheets (`tools/sheet.sh`) → **measure motion numerically with `tools/track_edges.py`** (1–5 % amplitudes invisible on sheets) → beats as data → part-by-part audit → proportions as head-width ratios → grid overlay for exact drawing → `tools/sample_colors.py` → side-by-side vstack compare, run tracker on your own render too.
- **UI motion durations table** (press 100–160 ms, menus 150–250 ms, sheets 200–500 ms), frequency-decides-motion table, asymmetric timing (exit faster than entrance), interruptibility, glitch = trust cost.

Bundled: `tools/sheet.sh`, `tools/track_edges.py`, `tools/sample_colors.py` (ffmpeg + Python stdlib only — portable), `templates/react-native/motion.ts` + `templates/swiftui/Motion.swift` (the engine math to port), `MOTION.md` (project motion-notes convention), `demo/` offline render examples.

Reuse: **HIGH** — the entire recipe/acting math transfers to Blender keyframes; tools measure any MP4.

### 4. huashu-motion (OP\huashu-motion\skills\huashu-motion\SKILL.md, 121 lines + 29 references + full `om` CLI)

One-line: director-first film production with an `om` CLI that checks, QA's, scores and renders, plus a studio where the user points at frames to request edits.

Technique inventory:
- **Three tests in order films fail them**: (1) is it this product? (2) does the energy have a shape — hook <3 s, burst, one stop, peak, landing; `om qa` prints motion-per-second, flat line = flat film; (3) is any stretch a slide?
- **Fixed gates**: real material in `materials/` before design → three directions (exactly one depth/3D) → `treatment.md` before build → `om check` 0 errors → own notes on stills/contact sheet before user sees render → `om qa` clean on final → nothing published by agent.
- **Contract**: composition variables (editable values), `data-om-id` on everything pointable, scenes as timeline labels, sound declared not placed (`OM.sfx(name, at)` returns `at`, `OM.music` + beat map written by `om sound`), one paused GSAP timeline, everything a function of time, `OM.spring` closed-form, `OM.camera`/`OM.space` camera API, `OM.random(seed)`.
- **Point-at-frame loop**: `om inbox --wait` prints comment + object under pointer + source line → `om look <id>` sees the frame → minimal edit at that place/time → `om done <id> --note` → history in `.om/history`, `om undo`.
- **Sound doctrine**: no film shown without music; track before cuts (`om beats --plot` reads real bar lines; scene labels from `OM.downbeat(n)`/`OM.drop(0)`); music ducks at −18 LUFS, effects 8 dB lighter, one effect per cut max; cuts >80 ms off a beat flagged; fit table (film lengths needing no join); low-confidence tracks cut by sections.
- **QA vocabulary**: single-frame pops, dead time, empty frame 0 (poster), flat opening, "film that barely moves", contact-sheet tiles for dead runs/slide scenes/ugly half-frames; motion rules (transform-only animation, no left/top/width, history-dependent warnings).
- **Learning loop**: `om learn` preference/observed/verified experience entries, harvested after each film; a tool that could catch it gets a check instead of a note.

Bundled: full Node CLI (`cli/lib/`: check, qa, beats, score, sound, voice, render, frames, still, arrange) + runtime engines (`om.js`, camera rig, three.js bridge) + grammar templates (3b1b, keynote, finance chart, kurzgesagt, vox, whiteboard, storytime, kinetic type).

Reuse: **HIGH** for patterns (gates, energy-curve QA, beat-locked sound, point-at-frame editing); the CLI itself is HTML/GSAP-bound.

### 5. reanimate (OP\reanimate\skills\reanimate\SKILL.md, 68 lines + references/ + scripts/)

One-line: rebuild a reference animation and prove it with frame-by-frame numeric comparison, looping until rows pass.

Technique inventory:
- **Fidelity levels as contract**: motion-faithful (default; timing ±80 ms, easing family, direction/distance relative to element size) vs pixel-faithful (mean frame mismatch ≤2 %) vs mixed — decided at intake, decides what gets verified.
- **Workflow**: scope 3 lines (target/destination/fidelity) → capture reference (`capture.ts` gives video, frames, `inspect.json` with declared durations/keyframes/easings, `track.json` per-frame element states; virtual clock for WebGL) → **motion spec = one row per element per property** (trigger, start, duration, delay/stagger, from→to, easing) → build → `compare.ts` + `sheet.ts` + `easing.ts` until every row passes → report with last-round numbers.
- **Rules**: same viewport/crop/trigger/fps on both sides or the comparison measures the setup; read middle frames (easing lives there); expect 2–5 rounds; after 5 failing rounds stop and report numbers, never lower thresholds quietly.
- Pitfalls list: fonts, cold vs warm start, scroll-driven = position not time, library springs need `track.json` not playback-rate, screen recordings need crop + threshold, capture canvas on virtual clock with same seed, shaders come from trace not screenshots.

Bundled scripts (Bun + Playwright + ffmpeg + pixelmatch): `capture.ts` (40 KB), `compare.ts`, `easing.ts`, `frames.ts`, `sheet.ts`, `gl.ts` (WebGL trace/compare), `setup.sh`.

Reuse: **HIGH** — the spec-rows-as-checks + capture-same-way + diff-sheets loop is the pattern for "match this reference" tasks in Blender.

### 6. earshot (OP\earshot\skills\earshot\SKILL.md, 476 lines + full Python package)

One-line: make, measure and *hear-by-measurement* sound when you cannot hear — local models, no network.

Technique inventory:
- **Measured motion-video SFX study** (39 reference videos, `docs/motion-sfx-study.md`): music carries the film (34/35 music-led); 1–4 effects stand out; pick 2–5 moments; most cuts get no sound; "stop before a reveal" is the most used move (cut music 0.15–0.5 s, hit on return); card appears = 50 ms low thump; UI click = bright dry tick; whoosh peaks on fastest frame; hit starts ~80 ms *before* picture, peaks ~60 ms after; hits ~18 dB over music median, word ticks ~8 dB; never marimba/bells/braams/explosions unless picture shows them; end at body level with logo hit.
- **Length/level/peak placement**: sound lengths by kind (tick 0.04 s, whoosh 0.4 s, riser 2.5 s…), single-file loudness norms, **place by measured `peak_s` not file start**.
- **Listen loops**: `rank`/`find`/`describe`/`realness`/`ab`/`match` to choose assets; `timeline` (event transcript + sync stats vs picture cuts, offset_ms, chance baseline), `sheet` (annotated PNG: frames, spectrogram, loudness, beats, sync-coloured cues), `critique` (scorecard vs professional launch-film ranges, verdict), `measure` (LUFS, dBTP, LRA, bands).
- Doctrine: "you cannot hear — never say how audio sounds without a reading, and quote the number."

Bundled: full `earshot` Python package (`timeline.py`, `critique.py`, `realness.py`, `make.py`, `build.py`, `mcp_server.py`, sound atlas npz), CLI `python -m earshot …`, MCP server.

Reuse: **HIGH** — the audio QA half of our skill can literally call earshot; the SFX numbers are free craft knowledge.

### 7. real-sound (OP\earshot\skills\real-sound\SKILL.md, 175 lines + templates/prompts + scripts)

One-line: sound supervisor for a film you cannot hear — real recordings only, placed by a deterministic mixer, measured, five critics, one fixer, mastered, credited, muxed.

Technique inventory:
- **11-step process table** with roles and gates: cue list (`out/cues.json` — every sound sits on a frame the *picture code computes*: contact frame, pop-in 50 % frame, move velocity peak, wordmark-readable frame; stable ids `act:thing:n`) → brief (`SOUND_BRIEF.md` = contract given verbatim to sub-agents) → per-category parallel sourcing with `realness` gate → licence audit (CC0/CC-BY only, script exit 0) → music edit (`arrange.py`: grid on measured attacks, drop on hero frame, splices at bar lines) → design fragments (JSON per category) → integrate/mix → QA + listening → **five read-only critics in parallel** (sync, edges, masking, tonal, director), each testing fixes as variants → **ONE fixer** merges operations → master (−14 LUFS, TP ceiling, gate ±0.5 LU / ≤−1.5 dBTP) + credits + mux.
- **Launch-video sound map table**: what sound each picture event gets and which frame it sits on (click = press frame, card = 50 % of travel, whip = velocity peak, hard cuts = nothing, hero = music DROP, logo = near-silence then one note in key).
- Levels: −14 LUFS, TP ≤−1 dBTP after AAC, LRA 5–9, loudest on the drop (30–60 % in), logo 8–20 dB under, ~5 designed effects per 10 s, effects dry and centred.

Bundled scripts: `analyze.py`, `audit.py`, `arrange.py`, `mix.py` (solo/dump/trace), `qa.py` (--layers: clicks, edges, audibility, harshness, loudness, coverage, sync, density), `master.py`, `variant.py`, `credits.py`, `mux.mjs`, prompt templates for every sub-agent role.

Reuse: **HIGH** — cue-list-from-picture + JSON design + measured QA is the audio architecture for the Blender skill; scripts run against any WAV/MP4.

## Detailed sections — MED skills (condensed)

### Reel family (CL, 16 skills: anthropic, kurzgesagt, vox, ps2, minecraft, low-poly, graph, minimalistic-graphics, dan-koe, roblox, zach-d-films, zach-3d-films, map-route, sims, breakdown, stick-figure)

All share one format: `First use` (setup) → `Steps` (script → project → voice → captions → shots → **stills** → render → hand over) → `Spec` (the scene recipe) → `Make another scene` → `Taste` (style gate checklist). Most bundle `build.py` + `template.html` driving a shared `kit/` (spec.json → render, `anim.build`); zach-d-films ships a full three.js engine (`shots.js` = edit with `SHOTS[{start,end,build}]`, `CAPTIONS[[start,text,end]]`, poseable `human.js`, `anim.js` kf/easings/IK); stick-figure ships `make.sh` (voice → word align → mix → parallel shot render) with **shot warping onto a new VO take** and caption-band safe zones (y 1250–1420, IG safe area x 100–980); breakdown is an exploded-view + leader-line label recipe.

Technique worth stealing: shot-list-as-data, captions timed to word beats (1–3 words), stills step before render, Spec/Taste doc split, one built-in worked example per skill, "make another scene" extension protocol.
Reuse: **MED** — recipe and documentation structure yes; three.js/canvas engines no (we render in Blender).

### huashu-art-motion (OP\huashu-art-motion\SKILL.md, 111 lines + references/ + scripts/, Chinese)

Storyboard-first for art-style animation: shot table (镜头表) with locked style/palette/character before any code → `storyboard_lint.py` (red lights block coding: empty shots, consecutive push-ins, ending on a text card, style/palette not locked, VO numbers ≠ on-screen numbers) → per-shot render → concat → `qa.py` → `deliver.py` which runs `film_gate.py` (fast-motion frame ratio <0.035 red, >0.06 yellow; 0.3 s+ near-empty mid-film frames red; blue-purple backgrounds >30 % red) and writes a fingerprinted delivery note; independent reviewer must write to `审片/*.md` first; "six ways to fail" checklist (PPT-page-film, copying demos, no concrete object, dead background, drawing what real footage exists for, AI-slop look). Also: camera-language rules (camera is punctuation — slow moves for transitions, fast moves only for accents, never three pushes in a row, one rhythm per film), deterministic seeded renders, 3-direction hard gate.
Reuse: **MED** — lint/gate/checklist design and camera doctrine adapt directly; scripts are Python+ffmpeg so partially portable.

### explainroo (OP\explainroo\skills\explainroo\SKILL.md, 186 lines + full CLI/engine)

Local explainer factory: `script.md` (narration first — it sets all timing) → `voice` (Kokoro TTS, whisper word timings) → plan pictures on spoken words → `scenes.js` per scene tied to word cues → `check` (fix every error/warning) → `still`/`sheet` (look like a viewer) → `render` → `verify` (loudness, black frames, voice clarity; pass/fail line). Hard limits stated up front (languages, keys, costs), one-message asking rule, budget caps (`clipBudget`), publish only on request with `--dry-run`.
Reuse: **MED** — the ordering (narration → word cues → scenes → check → stills → render → verify) is the pipeline shape for our VO videos; the tool itself is a competing renderer, reference only.

### argo-guide (OP\argo\skills\argo-guide\SKILL.md, 442 lines + CLI)

Playwright demo videos: demo scripts with camera/effects/pseudo-cursor APIs, scenes manifest, overlay templates triggered on events, transitions + speed ramps + multi-format export, freeze-frame holds, AI music, post-export camera moves, preview-iteration workflow, mixing in compositions.
Reuse: **MED** — overlay/transition/speed-ramp/scene-manifest vocabulary and the "scenes JSON + demo script" separation adapt to Blender shot definitions; screen recording does not apply.

### video-explainer (CL\video-explainer\SKILL.md, 97 lines + references/)

Strategy-adaptive production: capability challenge first (direct_artifact / agent_orchestrated / legacy_remotion), all converging on **strategy-independent acceptance**: objective MP4 verification (`verify-shorts.mjs`: canvas, duration, scene rhythm) + independent final-artifact review **bound to the MP4's SHA-256** (any edit makes the receipt stale). Stop conditions enumerated (missing gates, failed verify, before any upload/paid call). `motion-storyboard.json` requires per-scene information purpose / visual metaphor / motion grammar; bans default title+card+bullets and generic fade/slide/zoom as "information models".
Reuse: **MED** — receipt-banning-stale-on-change and the motion-storyboard fields are strong acceptance-gate ideas.

### design-motion (CL\gstack\design-motion\SKILL.md, 159 lines + sections/)

Loop an approved design: exact frame fidelity (PSNR >35 dB vs reference, blur-tolerant compare) → motion plan (layout, background, choreography, one story per visual, 12 s cycle phases) → **capture contract** (`?capture` stops rAF, exposes `__start()/__tick(dt)` — fake clock, never real-time record) → motion checks before export: **seam** (first frame = frame one cycle later), **empty-beat** (state fully reset), **rest** (last frame before dissolve = the still), **overflow** (nothing outside mask moves) → contact sheet read → export (H.264 60 fps CRF 15 + GIFs).
Reuse: **MED** — seam/rest/overflow checks and the fake-clock capture contract port directly to Blender loop verification.

### remotion-* (CL, 12 skills)

`remotion-markup` is the valuable one: a 30-topic technique index (timing, sequencing, delays/trimming, voiceover, captions, transitions, motion blur, sfx, silence detection, FFmpeg, measuring text/DOM, visual checks) as one-file-per-topic deep references. `remotion-captions` = transcribe/display/import captions. `remotion-render` = export incl. transparent. `remotion-best-practices` = thin router. Others (create/docs/maps/multimedia/saas/studio/upgrade) are tooling.
Reuse: **MED** for markup/captions/render/router; **LOW** for the rest. Steal the *structure*: thin SKILL.md router → per-topic reference files.

### slack-gif-creator (OP\anthropics-skills\skills\slack-gif-creator\SKILL.md, 192 lines + core/)

GIF constraints + `core/gif_builder.py`, `core/validators.py`, `core/easing.py` (linear, ease in/out/in-out, bounce_out, elastic_out, back_out), `core/frame_composer.py`; named animation concepts (shake, pulse, bounce, spin, fade, slide, zoom, explode) with recipes.
Reuse: **MED** — easing module + concept vocabulary are small, dependency-free assets to crib.

### canvas-design / pptx / theme-factory / algorithmic-art / slides / design (LOW)

Static art philosophy (canvas-design), PowerPoint production with QA gates (pptx), theme application (theme-factory), p5.js generative art (algorithmic-art), HTML presentations (slides), brand/logo/banner suite (design). None encode motion craft; only shared ideas worth a line each: pptx's three-gate QA (content/file/visual), canvas/algorithmic-art's "write the philosophy before the pixels" (mirrors video-director's treatment), slides' copywriting formulas.

## Cross-cutting patterns worth stealing

1. **One timeline file drives everything.** video-director `timeline.json` (beats in seconds; picture, SFX, captions, checks all read it), huashu rhythm sheet + scene labels, rossark beats-as-data `{enter:[300,900],…}`, take-one storyboard table, reanimate `spec.md` rows, real-sound `cues.json` computed by picture code. Never bare frame numbers in components — reference named beats.
2. **Stills gate before any full render.** video-director look-proof phase, take-one "no full export until every beat's still is right", huashu `om still`, zach/stick-figure `render stills`, design-motion Step 3 (PSNR vs reference), reanimate sheets. Stills cost seconds; exports cost minutes; composition/type/contrast bugs are visible in stills.
3. **Look at contact sheets after render, every time.** `qa_video.py` sheets (0.3 s inside each beat + 360 px phone sheet + hook sheet), `om qa --sheet`, rossark `sheet.sh` full frame rate, earshot annotated sheet PNG, huashu-art-motion tiled sheet. Numbers tell you something is off; sheets tell you what.
4. **Deterministic frames: time is the only input.** No `Date.now()`, timers or carried state; seeded PRNG; `seek(t)`; render twice → identical pixels (video-director contract, huashu contract, reanimate virtual clock, design-motion fake clock, rossark `seeded(i)`). Mandatory for Blender frame-parallel rendering and revision diffs.
5. **Independent fresh-eyes reviewer, numeric bar, artifact-bound.** video-director critic must restate the message from frames alone; take-one "the reviewer is never the maker", bar 8/10, 2 rounds max; huashu-art-motion 独立审片; real-sound 5 parallel critics + 1 fixer; video-explainer SHA-256-bound receipt (edit → stale). Never claim passed when it didn't.
6. **Numeric gates, not adjectives.** 84/48 px hook floors at 7:1 contrast, read at 360 px; −14 LUFS / ≤−1 dBTP; timing ±80 ms; PSNR >35 dB frame fidelity; mean mismatch ≤2 %; motion-per-second energy curve; fast-motion ratio 0.035; "0.6 s ease-out, ζ 0.8" instead of "smooth".
7. **Sound rules measured from real films.** Cues computed from picture events; place by measured peak, not file start; hit starts ~80 ms before picture; music-led, most cuts silent; stop 0.15–0.5 s before a reveal; loudest moment on the payoff with real silence before it; music ducks under voice; effects ~5 per 10 s, dry, centred.
8. **VO first, measured word timings.** Script before storyboard (take-one: ~2 words/s sets shot times); estimate 2.5–2.8 words/s marked `ESTIMATED`, replace with real timestamps before look-proof (video-director); explainroo narration sets all timing; stick-figure warps shots onto a new take when only the voice changes.
9. **Caption/typography prompt-shape.** 1–3 words, white bold, lower third, no punctuation; keep faces + key props out of the caption band (zach y≈950–1030, stick-figure y≈1250–1420 of 1280 wide) and inside platform safe areas; measure *rendered* pixels after transforms; hook + CTA readable by 3 s with sound off.
10. **Point-at-frame / note-on-frame revision loops.** huashu studio (`inbox → look → minimal edit → done --note`, history + undo), take-one review room (user clicks a frame, note becomes next take), video-director fix cards (scope by timecode + observable target + named fake-shortcuts). Change only what notes ask; diff every out-of-scope frame as pixel-identical.
11. **Reference-clone verification.** reanimate: capture both sides identically, spec rows become checks, 2–5 rounds, report residual numbers. rossark section 10: full-fps sheets + edge tracking to measure 1–5 % motion invisible to eyes. Applies whenever the brief says "like X".
12. **Doc structure that scales.** Thin SKILL.md router → per-topic reference files (video-director reference map, remotion-* one-file-per-topic, take-one `references/styles/*`); every style recipe carries provenance + a proof render (take-one's two PAPER BOAT frames); "Spec" (how) + "Taste" (what good looks like, checklist) per recipe.

## Takeaways — what the new skill should absorb vs ignore

1. **Absorb video-director as the skeleton**: phase gates (intake → treatment → timeline → stills → build → sound → render+measure → independent review → deliver), the build contract (pure function of time, one timeline file, `seek(t)`), and ship `check_timeline.py` + `qa_video.py` almost unchanged — they consume MP4 + JSON and know nothing about the renderer. Add Blender equivalents: a stills gate command and a frame-diff-outside-scope check for revisions.
2. **Absorb rossark's motion math as the craft core**: recipe table (amplitudes/periods per subject), curve-by-role rules, follow-through-by-delay formulas, moving-holds rule ("nothing frozen while on screen"), landing/squash/volume rules, and its reference-measurement tools (`track_edges.py`, `sheet.sh`) for "make it move like this" briefs. These are numbers in drawing units + ms — they map straight onto Blender F-curves and keyframe spacing.
3. **Adopt the sound architecture from real-sound + earshot**: compute `cues.json` from Blender scene events (contact frame, velocity peak, wordmark-readable frame), place by measured peak, follow the measured SFX map (music-led, 2–5 hero moments, stop-before-reveal, hit ±80 ms), then QA with earshot (`timeline`, `sheet`, `critique`, `measure`) instead of trusting our ears. Skip building a synthesizer — use earshot's catalogue/CLI.
4. **Steal the verification culture wholesale**: stills gate → contact sheets at 360 px and full size → numeric gates written into the timeline → a fresh-eyes subagent reviewer with a rubric and a score bar → exactly one fix round → pixel-identical out-of-scope diff. Combine with take-one's audit scripts (`text-audit`, `gate.mjs`, `springs.js`) adapted to Blender-rendered frames.
5. **Ignore**: React/DOM specifics of the remotion-* family (keep only its router→references doc structure and caption workflow), the explainroo/argo/Slides/PPTX/tool CLIs (they are competing renderers — reference for pipeline ordering and vocabulary only), and the reel family's three.js engines (keep their Spec/Taste doc format, shot-list-as-data, caption band rules and word-timed captions — but every scene we build is Blender, not `template.html`). Do not copy style recipes wholesale: video-director's "escape the default / ban the model's fingerprints" rule says the harness must supply craft, not a library of shots to copy.
