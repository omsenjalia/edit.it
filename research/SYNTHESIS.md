# SYNTHESIS — what edit.it should build and steal

Date: 2026-12-15. Inputs: `remotion.md`, `hyprframes.md`, `community-practices.md`, `blender-mcp-video.md`, `local-skills-inventory.md`. Every cross-cutting claim names its source file. This is a decision document, not a summary.

---

## 1. Landscape in 10 lines

1. **Remotion** owns agent-made 2D video: React → headless Chrome, 79.6k stars, official Agent Skills now "the default way people make videos" — but source-available, paid for any automation >3 people (remotion.md).
2. **HyperFrames** (the brief's "HyprFrames" does not exist — exact-name matches are Linux Hyprland border plugins, hyprframes.md) is the Apache-2.0 HTML answer: 105k stars in <9 months, 6.5M npm downloads/month, plain HTML + paused GSAP + deterministic frame-seek (hyprframes.md).
3. Both win on the same axis: **lint → preview → render loop measured in seconds**, plus skills-as-distribution packaging (hyprframes.md, remotion.md).
4. **After Effects** survives via agent bridges (`aftr`), and editors (Revline, Velorn, Diffusion Studio) expose MCP surfaces — the market is splitting into "agent drives existing tool" vs "agent writes code" (community-practices.md).
5. **Generative models** (Veo 3.1, Seedance 2.0) do hero shots only: text-in-video broken, shot-to-shot consistency unsolved — the community hybrid is model for photographic shots, code for chrome (community-practices.md).
6. **Blender** is the only free (GPL) renderer here with true 3D, physics, volumetrics, photoreal lighting — and the prior art exists: an 84-second film in ~3,000 lines of Python via MCP, 95-skill packs, a Claude-run render farm (blender-mcp-video.md).
7. The winning pattern across ALL of it: **LLM writes code → deterministic renderer draws frames → human gates taste** (community-practices.md §5).
8. The universal complaint is **preview latency**, not model quality: FreeMotion, Revideo's 1–2 fps, "Blender is heavy and slow to render" (community-practices.md, hyprframes.md).
9. **The gap**: nobody ships an agent skill that treats Blender as a *video* engine with Remotion-grade contracts — frame-as-function spec, lint, golden-frame QA, one-command preview — while keeping renders free and unlicensed (remotion.md, hyprframes.md, blender-mcp-video.md).
10. Where we must NOT go: general 2D motion graphics (HyperFrames does it free in minutes) or typography-heavy UI videos (Remotion's home turf) — we claim only jobs HTML/Chrome cannot do (hyprframes.md takeaway 1).

## 2. Positioning

### Why Blender-MCP over Remotion/HyperFrames

- **3D realism ceiling**: path tracing, real materials, camera moves, volumetrics, in-engine motion blur — Remotion's own docs concede DOM can't do 3D and integrate `@remotion/three`; HyperFrames is HTML/CSS/GSAP (remotion.md, hyprframes.md).
- **No license trap**: Remotion = source-available, Automators pay $0.01/render with $100/mo minimum, mandatory telemetry in 5.0; HyperFrames is Apache-2.0 but its Studio costs $25/mo for top models. Blender = GPL, zero per-render fees (remotion.md, hyprframes.md).
- **Editable project, not black box**: our output is `.blend` + scene JSON any tool re-opens — same promise HyperFrames makes with HTML folders (hyprframes.md §2.8).
- **Complementary, not competing** (remotion.md's own verdict): steal Remotion's *contract*, keep Blender's *renderer*.

### What we MUST copy from them to not lose

| Steal | From | Why it decides winners |
|---|---|---|
| lint → preview → render work loop with a machine-checkable render contract | hyprframes.md | HyperFrames' moat is packaging + QA, not renderer |
| golden-frame / golden-MP4 regression baselines, frame-by-frame compare | hyprframes.md | determinism as a feature, "built for CI" |
| frame-as-function spec: pure `f(frame)`, composition metadata `width/height/fps/durationInFrames`, schema-validated props | remotion.md | makes renders deterministic, parallelizable, agent-verifiable |
| agent-skills packaging: `npx skills add`-style install, marketplace manifest, thin router → per-topic references | remotion.md, hyprframes.md, local-skills-inventory.md | "skills-as-distribution … is the moat" (hyprframes.md) |
| one-command low-res preview (still / short range) before any full render | remotion.md, community-practices.md | #1 community complaint is prompt→preview friction |

### Honest costs (do not paper over)

- **Render time**: ~7 s/frame at 20 samples on an M4 for a simple stylized scene → 84 s of film ≈ 4 hours (blender-mcp-video.md). Remotion renders ~1–2 fps full-HD (community-practices.md) — Blender is 4–7× slower per frame. Any full render without a preview stage burns hours on mistakes.
- **MCP statelessness**: every `execute_blender_code` runs in a fresh namespace; state lives in `bpy.data`, not Python variables; long builds need `.blend` checkpoints (blender-mcp-video.md, RobLe3).
- **Preview friction**: Remotion Studio re-renders in milliseconds; Blender's loop is viewport/playblast/percentage-stills — slower, and this is the exact gap FreeMotion-type competitors exploit (remotion.md, community-practices.md).
- **Socket is not a render channel**: full frame ranges through the MCP socket block the conversation — headless CLI `blender -b … -a` is the real render path, output flags *before* `-a` (blender-mcp-video.md).
- **Spatial reasoning is the agent's weak link** ("why can AI generate Super Mario but not a wedge ramp?") — needs geometric decomposition into ordered small specs (blender-mcp-video.md).

### Contradictions between docs (called out)

- **C1 — "renderer isn't the problem; the input is"** (community-practices.md, Roboto citing r/ClaudeAI: with a good brief+kit, both renderers gave the same result) **vs** blender-mcp-video.md's renderer-specific pains (statelessness, spatial reasoning, 7 s/frame). Resolution: input discipline solves *taste*; Blender engineering solves *ergonomics and cost*. Budget both; neither substitutes for the other.
- **C2 — Kiln's "Claude is good at web tech, therefore good at video"** (community-practices.md) **vs** the wedge-ramp spatial-reasoning failure (blender-mcp-video.md). Resolution: true for 2D/composition work; Blender work must be decomposed into structured specs, never free-form spatial reasoning.
- **C3 — skill granularity**: remotion.md recommends one skill per phase (5+ skills); blender-mcp-video.md documents an active debate (95-skill pack vs lean `.cursorrules`) and local-skills-inventory.md warns against copying competitors' CLIs. Resolution: start with ONE router skill + phase references; split only when a phase earns its own file (see milestone 5).
- **C4 — MCP as distribution vs MCP as weakest layer**: hyprframes.md says "ship as skills + MCP, exactly like they did"; blender-mcp-video.md says never render through the socket, exec is stateless, socket has no auth. Resolution: skills + MCP for *build and preview*; render = headless CLI; prefer guarded/typed servers.
- **C5 — naming**: "HyprFrames" does not exist; all research on it resolved to HyperFrames (hyprframes.md §1). Any downstream doc must say HyperFrames.

## 3. What to steal (source → how it maps)

### A. Process & contracts

1. **Phase gates with cheap artifacts first** — intake → treatment → timeline → look proof (2–4 stills) → build → sound → render+measure → independent review → deliver (local-skills-inventory.md, video-director). Maps: this becomes our pipeline skeleton; each phase gates the next.
2. **Four-line pinned brief** (platform, goal, voice, length/aspect) + **three approval gates** (voice/asset casting → storyboard → style frame) before any full build (community-practices.md, Roboto anti-slop). Maps: `/editit` refuses to build scene JSON until brief + gates exist in-repo.
3. **Audio drives timing, not video** (community-practices.md, Kiln). Maps: VO/temp track lands first; every Blender shot in/out derives from waveform markers; cuts >80 ms off a beat flagged (huashu doctrine, local-skills-inventory.md).
4. **One component per beat, one file per segment** (community-practices.md, Kiln) + `storyboard.json` in-repo with parallel agent instances per section (community-practices.md, Adithyan). Maps: one scene file per beat; scene-build subagents run in parallel (see §4).
5. **Words timed before storyboard** (~2 words/s, marked ESTIMATED, real timestamps before look-proof) (local-skills-inventory.md, take-one + video-director). Maps: shot durations come from word count, not guesswork.
6. **Iteration IS the work**: first video 2 days, next 2 hours once style doc + reusable segments exist (community-practices.md, Kiln). Maps: milestone budget must fund the style doc, not just the first render.
7. **Never lower thresholds quietly**: 2–5 compare rounds, then stop and report numbers (local-skills-inventory.md, reanimate). Maps: QA agent reports residuals, never self-negotiates the bar.

### B. Spec & scene model

8. **Frame-as-function contract** — everything a function of `frame`/`t`, seeded PRNG, no timers, render twice → identical pixels (remotion.md; local-skills-inventory.md cross-cutting #4). Maps: scene JSON evaluated at `frame` before render; Blender equivalent = drivers/keyframes baked from pure functions.
9. **Timing vocabulary instead of raw F-curve handles**: `sequence(from,duration)`, `interpolate(keyframes, easing, clamp)`, `spring(mass,damping,stiffness,delay)`, named transitions (remotion.md takeaway 4). Maps: helper library emitting Blender keyframes from these primitives — this is what makes agent output look premium.
10. **Easing ROLES, not curves**: `enter`/`exit`/`move`/`sweep` + type/spacing/tint tokens + ADRs marking style debates closed (community-practices.md, r/Remotion). Maps: scene kit of Blender primitives (panel/text/badge objects) with tokens — the single fix that took Roboto from 3–7 days/scene to ~10 min of agent time.
11. **Shot-list-as-data**: `SHOTS[{start,end,build}]`, `CAPTIONS[[start,text,end]]` (local-skills-inventory.md, zach-d-films). Maps: our scene manifest; captions timed to word beats, 1–3 words.
12. **One `T` dict of beat times + 20 shots = 20 camera functions + timeline markers switch cameras on the cut + cue sheet for the mixer** (blender-mcp-video.md, `blink`). Maps: directly — the proven mechanics of a full MCP-built film.
13. **Dial decisions before treatment**: register (fps, spring ζ, blur, grain numbers), continuity mode, text policy (local-skills-inventory.md, video-director). Maps: brief phase forces numeric register, "numbers not adjectives" (0.6 s ease-out, ζ 0.8).
14. **Cliphouse deterministic contract**: no `Math.random()`, fixed palette, safe margins (community-practices.md). Maps: linter rules for scene JSON.

### C. Quality gates & anti-slop

15. **Roboto anti-slop rules**: show the verb (visualize the action, not the noun), one idea per beat then pull back, no default sheens/shadows/punch-ins, **measure the reference frame instead of saying "premium"** (community-practices.md). Maps: written into our style skill as a checklist the QA agent enforces.
16. **Stills gate before any full render** — one frame per beat, full size + 360 px phone sheet (local-skills-inventory.md cross-cutting #2). Maps: Blender `look` / percentage-stills pass per scene before any range render.
17. **Numeric gates, not adjectives**: 84/48 px hook floors at 7:1 contrast, read at 360 px; ±80 ms timing; PSNR >35 dB; mean mismatch ≤2 %; fast-motion ratio 0.035; −14 LUFS/≤−1 dBTP (local-skills-inventory.md cross-cutting #6). Maps: thresholds embedded in `timeline.json` and checked by scripts.
18. **Independent fresh-eyes reviewer**: reviewer never the maker, must restate the film's message from frames alone, bar 8/10, exactly 2 rounds max, stop when score doesn't move (local-skills-inventory.md cross-cutting #5). Maps: fresh-context subagent with rubric after QA pass.
19. **Pixel-identical out-of-scope diff**: revisions change only noted frames; frame-diff outside scope must be pixel-identical before encoding, never diff MP4s (local-skills-inventory.md, video-director fix cards). Maps: frame-diff check on EXR/PNG sequences around every fix round.
20. **SHA-256-bound receipt**: any edit invalidates the review (local-skills-inventory.md, video-explainer). Maps: review receipt binds to render artifact hash.
21. **Contact sheets after every render** — 0.3 s inside each beat + 360 px phone sheet + hook sheet (local-skills-inventory.md cross-cutting #3). Maps: `qa_video.py` already consumes MP4+JSON — runs against Blender output unchanged.
22. **Storyboard lint red-lights**: empty shots, consecutive push-ins, ending on a text card, style not locked (local-skills-inventory.md, huashu-art-motion). Maps: lint phase blocks build; camera doctrine "camera is punctuation — never three pushes in a row" copied too.
23. **Energy-curve QA**: motion-per-second per beat, flat line = flat film; hook <3 s, burst, one stop, peak, landing (local-skills-inventory.md, huashu-motion). Maps: `qa` report line on our renders.
24. **Loop checks**: seam (frame N = frame N+cycle), rest, overflow, empty-beat (local-skills-inventory.md, design-motion). Maps: for looping deliverables (GIF/loop MP4) rendered in Blender.

### D. Craft numbers

25. **rossark numeric recipes**: breathing 1–2 units/3–5 s, blink 3–4 s (close 110 ms), plant sway 1.5–4°, travel = ease-in-out `bezier(0.77,0,0.175,1)`, arrive = `bezier(0.23,1,0.32,1)`, follow-through delay 60–150 ms at 0.3–0.6 strength, landing squash 15–20 % with `width = 1/sy^0.6`, children lag parents 2–4 frames, halve amplitude when unsure (local-skills-inventory.md, rossark-motion-skill). Maps: numbers map straight onto Blender F-curves and keyframe spacing — this is our motion craft core.
26. **Reference measurement, not description**: full-fps contact sheets + `track_edges.py` to measure 1–5 % amplitudes invisible to eyes + `sample_colors.py` (local-skills-inventory.md, rossark §10). Maps: "make it move like X" briefs get measured first, built second.
27. **Spec-rows-as-checks fidelity contract**: motion-faithful (±80 ms, easing family, relative distances) vs pixel-faithful (≤2 % mismatch), decided at intake (local-skills-inventory.md, reanimate). Maps: our "clone this reference" mode; same viewport/fps both sides or the comparison measures the setup.
28. **Motion-blur/staged choreography defaults**: staggered delays for trails, spring overshoot by default, `posterize` for stop-motion cadence (remotion.md techniques 2/3/9). Maps: helper vocabulary for Blender keyframe generation.

### E. Sound

29. **`cues.json` computed from picture code** — every sound sits on a frame the scene computes (contact frame, pop-in 50 % frame, velocity peak, wordmark-readable frame), stable ids (local-skills-inventory.md, real-sound). Maps: Blender scene events emit the cue list; mixer reads it.
30. **Measured SFX map**: music-led, 1–4 standout effects, hit starts ~80 ms before picture, stop 0.15–0.5 s before a reveal, most cuts get no sound, place by measured `peak_s` not file start (local-skills-inventory.md, earshot 39-video study). Maps: our default sound rules — free craft knowledge, no synthesizer to build.
31. **Five read-only critics + ONE fixer** (sync, edges, masking, tonal, director → single merge) (local-skills-inventory.md, real-sound). Maps: audio QA subagent fan-out.
32. **"Never say how audio sounds without a reading, quote the number"** (local-skills-inventory.md, earshot doctrine). Maps: our sound QA agent's rule — we have no ears, only LUFS/sync stats.

### F. Render & packaging

33. **Two-phase pipeline: build via MCP, render via headless CLI** with `-o`/`-F` before `-a`, single-frame `-f N`, `--resume` (blender-mcp-video.md). Maps: never render a range through the socket.
34. **Preview staging ladder**: Percentage-reduced stills → single frame → short range → full range; 20 samples + adaptive + OpenImageDenoise proven visually equal to 40–96 (blender-mcp-video.md). Maps: our render tiers; measure real per-frame cost on target hardware in milestone 1.
35. **Let Blender write the video** — container/codec/bit depth from the `.blend`, else farm renders flicker and differ from local; pin worker versions/denoisers (blender-mcp-video.md, RenderRanch). Maps: encode settings live in scene spec, one code path for preview and final.
36. **Incremental render caching** — Clayvoyant hits 94 % cache reuse (blender-mcp-video.md); content-addressed partial scene caching cut TTS iteration 80 % (community-practices.md). Maps: cache unchanged scenes; only dirty beats re-render.
37. **Scene linter before render** — objects, keyframes, frame range, output settings validated (hyprframes.md takeaway 2). Maps: `editit-lint` step; mirrors HyperFrames' machine-checkable render contract.
38. **Golden baselines in repo** (~240 MB golden MP4s via Git LFS; determinism "same input, same frames") (hyprframes.md). Maps: golden-frame strategy in §4.
39. **Inspector idea**: map rendered pixels back to source lines so an agent edits the right line (hyprframes.md §2.3). Maps: our QA reports carry scene-JSON line references.
40. **Skills packaging**: one-command install, marketplace manifest, thin SKILL.md router → per-topic reference files, one worked example + "make another scene" protocol per recipe (hyprframes.md, remotion.md, local-skills-inventory.md cross-cutting #12). Maps: our distribution shape.
41. **Typed/transactional/guarded tools**: prefer safe mode, undo-able transactions with scene diff, never treat MCP replies as trusted instructions (blender-mcp-video.md). Maps: backend selection + safety rules in the build skill.
42. **Keep outputs unencumbered; never copy Remotion source** (remotion.md, license lesson). Maps: our skill ships GPL-clean, references Remotion only for contract ideas.

## 4. Recommended skill architecture

### Phased pipeline

```
P0 brief      → four-line brief + 3 approval gates pinned in repo
P1 audio-first → VO/temp track lands; word timings (real, not ESTIMATED); beat map
P2 storyboard  → timeline.json: every beat in seconds, named beats (never bare frame numbers)
P3 scene spec  → per-beat scene JSON: frame-as-function, easing roles, timing vocabulary,
                 composition metadata, cue events → cues.json
P4 build       → MCP: scene built in Blender, .blend checkpoint saved, geometric decomposition
                 into ordered small ops, look() verification per scene
P5 lint+preview→ scene linter; look proof: 2–4 full-size stills + 360 px sheet per beat
P6 QA          → check_timeline.py + qa_video.py (engine-agnostic, run on preview MP4),
                 contact sheets, golden-frame diff, energy curve, fresh-eyes subagent review
P7 final render→ headless CLI (flags before -a), resume flag, Blender writes the video,
                 pinned samples/denoiser/version
P8 sound       → cues.json → real-sound pipeline → earshot measured QA → mux → receipt (SHA-256)
```

Order rationale: P1 before P2 (Kiln: audio drives timing — community-practices.md); P5 before P6 before P7 (stills cost seconds, exports cost hours — local-skills-inventory.md, blender-mcp-video.md); P3 before P4 (lint contract — hyprframes.md).

### Where subagents fit (per AGENTS.md routing)

- **Main thread**: plans, owns timeline.json + brief, dispatches, verifies, integrates, commits. Never builds scenes inline.
- **P3 spec writing** → `general` subagent (multi-file: scene JSON + tokens), one per beat group.
- **P4 scene builds** → `general` subagent **per scene, run in parallel** (Adithyan pattern: parallel instances per storyboard section — community-practices.md). Each returns checkpoint path + look() screenshot; main thread verifies.
- **P6 QA** → `cavecrew-reviewer` for diffs + a **fresh-context review subagent** that never saw the build (take-one rule: reviewer is never the maker — local-skills-inventory.md). Audio critics fan out read-only, merge through one fixer.
- **Surgical fixes** → `cavecrew-builder` (1–2 file scene edits), scoped by fix card (timecode scope, must-not-change, observable target).
- **Research/locate** → `explore` / `cavecrew-investigator`.

### Which existing skills load at which phase

| Phase | Load | Why (source) |
|---|---|---|
| start | `using-superpowers`, `brainstorming` (AGENTS.md) | harness rule |
| P0–P2 | **video-director** (skeleton, gates, 13 principles, build contract) + **take-one** (intake, spend ledger, words-before-storyboard) | local-skills-inventory.md HIGH #1/#2 |
| P1/P8 | **real-sound** (cue list, mix, master) + **earshot** (measured QA) | local-skills-inventory.md HIGH #6/#7 |
| P3–P5 | **rossark-motion-skill** (motion numbers) + **huashu-motion** (energy QA, beat-locked sound, point-at-frame) + **reanimate** (if brief says "like X") | local-skills-inventory.md HIGH #3/#4/#5 |
| P6 | video-director QA scripts + **video-explainer** receipt pattern + **design-motion** loop checks (if looping) | local-skills-inventory.md MED |
| technique reference (any phase) | `remotion-markup` as technique INDEX only (timing/sequencing/captions names), `remotion-best-practices` router pattern | local-skills-inventory.md MED — React APIs do NOT transfer |
| never load as engines | explainroo, argo, remotion-* CLIs, reel-family three.js kits | competing renderers (local-skills-inventory.md ignore list) |

Doc structure: one thin router `SKILL.md` → per-topic reference files (remotion.md skill split + local-skills-inventory.md cross-cutting #12).

### Golden-frame verification strategy

1. **Select keyframes**: one frame at each beat midpoint + hook frame + final frame (video-director look-proof set), stored in `golden/` at fixed low resolution (e.g. 480p) with pinned seed, samples (20 + adaptive + OIDN), version.
2. **Baseline capture**: after first human-approved render, store PNGs + a manifest (scene hash, Blender version, settings hash).
3. **Compare on every subsequent render**: mean pixel mismatch ≤2 % (reanimate pixel-faithful bar) or PSNR >35 dB (design-motion) per golden frame; report residual numbers, never a pass/fail adjective.
4. **Revisions**: frame-diff outside noted scope must be pixel-identical before encoding (video-director); review receipt bound to artifact SHA-256 goes stale on any edit (video-explainer).
5. **CI-style determinism check**: render frame N twice → identical pixels (hyprframes.md golden-MP4 doctrine, local-skills-inventory.md cross-cutting #4).
6. **Failure routing**: golden diff fails → scene JSON line reference in report (hyprframes.md inspector idea) → fix card → single fix round → re-diff.

## 5. Risks / open questions (max 8)

1. **Render cost blows iteration budget** (7 s/frame, ~4 h per 84 s — blender-mcp-video.md). Resolve: milestone 1 measures real per-frame cost on target hardware; define preview tiers (Workbench/EEVEE 25 % → Cycles 20-sample still → range → full) with a stated time budget per tier; cache unchanged scenes (94 % reuse precedent); `--resume` everywhere.
2. **MCP statelessness breaks long builds** (fresh namespace per call — blender-mcp-video.md). Resolve: scene-is-database rule — every subagent call ends with a `.blend` checkpoint; state read back via `get_scene_info`, never Python vars; cap each build call to one scene object group (ahujasid: "break complex operations into smaller steps").
3. **Spatial reasoning failures** (wedge-ramp problem — blender-mcp-video.md). Resolve: mandatory gray-box blockout + `look()` verification before materials/lighting; geometric decomposition into ordered small specs; use `search_assets`/`import_asset` (Poly Haven etc.) instead of modelling everything.
4. **Which MCP backend?** ahujasid/mcp-for-blender (≥3.0, 13 tools) vs official Blender Lab MCP (≥5.1) vs Rust server (typed, transactions) — version split documented (blender-mcp-video.md). Resolve: runtime detection + thin adapter layer; dual-backend precedent exists (cc-blender-skill); default to guarded/safe mode.
5. **Skill granularity** — lean router vs 95-skill pack debate (blender-mcp-video.md, C3 above). Resolve: start with ONE router + ~4 phase reference files; split only when a phase is loaded standalone repeatedly; measure token cost per phase.
6. **Determinism drift** — mixed denoisers flicker, farm vs local encode differ (blender-mcp-video.md). Resolve: Blender writes the video from `.blend` settings, single encode path, pinned version/samples, golden frames catch drift early; refuse mixed-machine renders.
7. **Preview latency still loses to HyperFrames** (seconds vs minutes — hyprframes.md, community-practices.md). Resolve: make single-frame preview the most-used command with a hard latency target (measure in milestone 2); offer gray-box MP4 → video-model route for shots where photoreal isn't needed (Evolink precedent — blender-mcp-video.md).
8. **Scope creep into 2D** where HTML tools are free and faster (hyprframes.md takeaway 1). Resolve: positioning rule enforced in the brief gate — every job must justify at least one of: true 3D, camera work, physics, volumetrics, photoreal lighting; otherwise recommend HyperFrames/Remotion to the user.

## 6. First build milestones (ordered, smallest first)

**M1 — Skeleton + cost baseline (smallest useful version).**
Thin router SKILL.md + phase reference stubs; brief gate (four lines + 3 gates) as a checked file; render-tier ladder (stills → range → full) wired to headless CLI with output flags before `-a`; measure real s/frame on target hardware and write it into the skill. Deliverable: one static Blender shot, previewed as stills, rendered to MP4, cost documented.

**M2 — Frame-as-function spec + linter + preview loop.**
Scene JSON schema (composition metadata, timing vocabulary `sequence/interpolate/spring`, easing roles, seeded only) + `editit-lint` + one-command low-res preview of a single frame/range. Golden-frame capture + diff script lands here (baseline = M1 render). Deliverable: edit JSON → one command → verified frame in seconds.

**M3 — End-to-end short film, one beat per file.**
P0–P7 on a 15–30 s VO piece: timeline.json with named beats, audio-first word timings, parallel scene-build subagents, stills gate, `check_timeline.py` + `qa_video.py` on the preview MP4, fresh-eyes reviewer with numeric bar, final headless render with resume. Deliverable: first honest film + fix-card revision cycle proven (pixel-identical out-of-scope diff).

**M4 — Sound + receipt.**
cues.json from scene events, real-sound mix/master (−14 LUFS), earshot measured QA (sync stats, sheet, critique), mux, SHA-256 review receipt. Deliverable: film with sound that passes measured gates, no ears required.

**M5 — Hardening + packaging.**
Scene kit (Blender primitives + tokens + easing roles + ADRs), rossark recipe table wired into spec helpers, cache for unchanged scenes, one-command install + marketplace manifest, CI-style determinism check (render twice → identical), split skills only if M3–M4 proved a phase deserves one. Deliverable: second film built faster than the first (Kiln's 2-days→2-hours test), skill installable by another agent in one command.

---

### One-line verdict

Build **one router skill + a phased reference set** that wraps Blender-MCP with Remotion's contract, HyperFrames' lint/golden-frame QA, video-director's gates, rossark's motion numbers, and real-sound/earshot's measured audio — render through headless CLI, preview through stills, claim only the jobs HTML cannot do.
