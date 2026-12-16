# edit.it — Product Spec (v1)

Date: 2026-12-15. Status: draft for user review. Source: verbatim user briefing + `AGENTS.md` + `research/SYNTHESIS.md`.
Engine: Blender MCP (VSE for footage editing, Blender/EEVEE for generated scenes). Renderer = Blender only; never three.js, never a competing render CLI.

---

## 1. Audiences

Three audiences, in priority order. All three share one acceptance object: a playable, verified video file plus its QA numbers — never a "looks good" claim.

### 1.1 Vlog makers

| Dimension | v1 position |
|---|---|
| Who | Solo creators with camera-roll dumps (talking-head A-roll, phone clips, B-roll snippets). Low edit skill, high volume, publishing daily/weekly. |
| Jobs-to-be-done | (a) Turn hours of raw footage into publishable cuts without learning an NLE. (b) Get both a vertical short and a horizontal long video from one effort. (c) Make the video "pop" — hook, pacing, color, sound — at a level they can't produce by hand. |
| Done = | Two MP4 files (9:16 + 16:9) + `timeline.json` + QA report. Short ≤ target-platform max; long = full edit. Both play at correct fps, loudness-normalized, captions readable at 360 px. |
| Quality bar they notice | First 3 seconds (hook), jump-cut jank, color shifts between clips, music ducking under speech, caption typos/missed beats, vertical crop cutting heads off. |
| Success criteria | They publish without a re-edit pass. Re-edit rate (same video returned for fixes) is the north-star metric. |

### 1.2 Product owners

| Dimension | v1 position |
|---|---|
| Who | Founders, indie hackers, marketing leads. Own a product, not a timeline. Brief in words and links. |
| Jobs-to-be-done | (a) Explain what the product does in ≤60 s. (b) Launch: a punchy hero video for a landing page or social post. (c) Iterate fast when the product changes (copy, UI, price). |
| Done = | One MP4 (target aspect chosen at intake) + `.blend` project + script/storyboard as text. Explainer and launch both derivable from the same brief. |
| Quality bar they notice | Does it say the value prop in one sentence? Does text render correctly (no garbled Blender text)? Is the product name/logo right? Is it shareable without embarrassment? |
| Success criteria | They can put it on a landing page unedited. Correct product facts — a wrong price or feature name is a hard failure, not a polish issue. |

### 1.3 Video editors (power users)

| Dimension | v1 position |
|---|---|
| Who | Working editors and post pros. Have a project, a style, a client. Want acceleration, not replacement. |
| Jobs-to-be-done | (a) Kill the boring 80%: sync, selects, proxies, conform, rough cut. (b) Style-match: "make this cut like the reference." (c) Batch: apply one approved treatment to N clips. |
| Done = | Interchange artifacts they can take into Premiere/Resolve/Final Cut: EDL/XML/AAF export (v1 target: EDL + FCPXML draft), proxies, plus whatever MP4 they asked for. |
| Quality bar they notice | Frame-accurate cuts, no silent trim errors, no hidden re-encode quality loss, predictable timing (±80 ms), anything that loses their existing grading. |
| Success criteria | They trust it with a real client job. They use it again because it saved hours, not because it made decisions for them. |

Shared rule: **the agent never claims success without a number or a file.** QA gates from `SYNTHESIS.md` §3C apply to all three audiences.

---

## 2. Flow A — raw footage auto-edit

The flagship. One analysis pass → two aspect-ratio deliverables.

### 2.1 Input contract

| Input | Required | Notes |
|---|---|---|
| Footage files | yes | Local paths (mp4/mov/mkv). Agent probes duration, resolution, fps, audio channels before anything else. |
| Platform target | yes | e.g. `youtube-long + tiktok` — drives aspect, length caps, caption style. |
| Target length | no | Defaults: short = 15–60 s (platform max), long = natural cut length capped at footage-derived sensible max. |
| Notes / must-keeps | no | "Keep the part at 12:40", "don't use clip 3", brand colors, banned words. |
| Style reference | no | Path to a reference video → `reanimate`-style measurement, not imitation-by-vibes. |
| Music/SFX preference | no | Licensed track provided, or skill picks from its own cleared library. Never unlicensed commercial music. |
| Max footage length | assumed ≤ 60 min total v1 | See open question 2. |

Refusal conditions (agent stops, asks, does not guess): zero usable footage, no audio anywhere and music licensing unresolved, platform target ambiguous between short-only and long-only.

### 2.2 Pipeline stages

Every stage has: what happens, what the agent sees, acceptance signal. Stages run in order; each gate blocks the next.

| # | Stage | What happens | What agent sees | Acceptance signal |
|---|---|---|---|---|
| 1 | **Ingest** | Probe all files: duration, fps, resolution, codec, audio presence. Build manifest. Generate proxies (low-res copies) for analysis. | `manifest.json` (paths, specs, durations), proxy files | Every file probed, zero unreadable; proxy generated for each; total footage duration recorded |
| 2 | **Watch / analyze** | Frame-by-frame + audio pass: shot-boundary detection, scene labels, speech transcript with word timestamps, usable/filler classification (um, false starts, dead air), b-roll candidate list, audio quality flags (clipping, noise). | Transcript with timestamps, shot list with in/out, label per shot, audio stats | Every shot has in/out + one-line label; ≥95% of speech has word timestamps; filler intervals explicitly marked, not deleted silently |
| 3 | **Edit plan** | Choose hook (first 0–3 s drawn from strongest moment), build beat map for long edit, select b-roll to cover jump cuts and add cutaways, assign each cut a reason. Write `timeline.json` before touching a cut. | Full shot list + ranked hook candidates + b-roll picks + `timeline.json` draft | Hook exists and is <3 s; every planned cut cites its source timecodes; b-roll covers ≥ the flagged jump-cut seams; plan passes lint (no consecutive identical framings, no ending on a static card) |
| 4 | **Cuts** | Execute plan in Blender VSE: hard cuts, trims, ripple of the timeline, audio clip placement. Preserve original clips untouched (non-destructive — VSE references sources). | VSE timeline object, `timeline.json` final | Timeline duration = plan duration ±1 frame; every cut lands on the planned timecode ±80 ms; no gap frames (black flashes) anywhere |
| 5 | **Color** | Per-clip correction: white balance + exposure match across clips, one grade LUT/look applied globally, skin-tone sanity check. Numbers, not "make it pop." | Frame stills before/after per clip (contact sheet), measured scopes (luma/RGB histogram) | No clip's mean luma deviates from grade target beyond stated tolerance; no clipped highlights/shadows introduced; A/B stills reviewed; grade identical across both aspect outputs |
| 6 | **SFX + music** | Music bed placed first (audio drives timing); speech ducking applied; poppy SFX placed on measured peaks — hits land ~80 ms before picture events, 1–4 standout effects per section, most cuts get NO effect (earshot doctrine). | `cues.json` (frame-numbered sound events), waveform view | Every cue has a frame number; loudness mastered to −14 LUFS integrated / ≤−1 dBTP; SFX do not overlap speech words; measured, not asserted ("never say how audio sounds without a number") |
| 7 | **Captions** | Burned-in captions for shortform (word-timed, 1–3 words per card, safe margins); sidecar `.srt` for longform (default — see open question 3). | Word timestamps from stage 2, caption cards in VSE | Captions exist for ≥95% of speech; no caption overlaps another; text readable at 360 px width (measured contrast, not eyeballed); no off-screen text in 9:16 |
| 8 | **Reframe 9:16 + 16:9** | From the SAME cut plan: 16:9 built as-is; 9:16 built with per-shot reframing — subject tracking for talking head, keyframed crop pans for wide shots, safe-margin check. One pass, two sequences. | Both sequences in the `.blend`, framing keyframes | Both deliverables cut on identical timecodes; 9:16 has zero frames where the speaker's face exits frame (verified on sampled stills); no stretched/scaled-distorted frames |
| 9 | **QA** | Automated checks + fresh-eyes reviewer subagent (never the builder): contact sheets, energy-curve (hook <3 s, burst, stop, peak, landing), audio measurements, caption lint, golden-frame diff if revising. | QA report with numbers, contact sheets, 360 px phone sheet | All numeric gates pass (LUFS, ±80 ms sync, contrast floor); reviewer restates the video's message from frames alone and scores ≥8/10; exactly ≤2 review rounds — then report and stop |
| 10 | **Deliver** | Render both MP4s (headless Blender CLI, flags before `-a`, `--resume` supported), write receipt. | Two MP4s, `timeline.json`, `cues.json`, QA report, SHA-256 receipt | Files exist, playable, correct duration/fps/resolution; receipt hash recorded; any post-receipt edit invalidates the review and triggers re-QA |

### 2.3 Explicit coverage of briefed features

- **Hooks** — stage 3 requires a <3 s hook, selected from ranked candidates, not the footage head by default.
- **B-roll** — stage 3 selects it; stage 4 places it; acceptance = covers flagged seams + adds at least one cutaway per 20 s of long edit where footage allows.
- **Color correction** — stage 5, per-clip match + global look, measured scopes.
- **Poppy SFX** — stage 6, frame-numbered cues, sparse (1–4 per section), 80 ms pre-hit.
- **Music** — stage 6 lands music BEFORE cuts are finalized (audio drives timing).
- **Captions** — stage 7 (implied by "shortform" briefing; burn-in short, sidecar long).
- **Both aspects from one pass** — stage 8; both derive from one `timeline.json`, never two independent edits.

---

## 3. Flow B — product explainer / launch video

### 3.1 Input contract

| Input | Required | Notes |
|---|---|---|
| Product description | yes | What it is, what it does, who it's for — 1 paragraph minimum. |
| Links (site, docs, repo) | yes | Agent fetches for facts; every claim in the script must trace to provided material. |
| Assets (logo, screenshots, UI clips, brand colors, fonts) | strong yes | Missing logo/screenshots → agent asks; it does not invent the product's appearance. |
| Video type | yes | `explainer` or `launch` (see 3.3). |
| Length / aspect / platform | yes | e.g. `60 s, 16:9, landing page` or `30 s, 9:16, X`. |
| Voice | no | Voice-over: provided audio, licensed TTS, or silent + captions. Decision recorded at intake. |
| Reference video | no | "Like X" → measured first (`reanimate` fidelity contract). |

Refusal conditions: product facts unverifiable from provided material (agent asks, never fabricates a feature/price), no brand assets and product visual unknown (agent asks for a screenshot).

### 3.2 Pipeline stages

| # | Stage | What happens | Acceptance signal |
|---|---|---|---|
| 1 | **Research** | Fetch links, extract claims, log every fact with its source URL. | Every script claim has a source; unknowns listed explicitly for the user |
| 2 | **Concept + script** | Pick one core message; write VO script at ~2 words/s; words timed BEFORE storyboard (take-one rule). | Script ≤ length budget (words × 0.5 s ≈ duration ±10%); single core message restatable in one sentence |
| 3 | **Storyboard** | `timeline.json`: named beats, seconds per beat, shot descriptions, `cues.json` draft. Audio/temp track placed first if VO exists. | Every beat has name + duration + visual intent; lint passes (no empty shots, no 3 consecutive push-ins, no ending on a text card); 3 approval gates hit (brief → storyboard → style frame) |
| 4 | **Blender scenes** | Per-beat scene built via MCP: gray-box blockout → `look()` verify → materials/lighting. Parallel subagent per scene, each ends with a `.blend` checkpoint. | Gray-box screenshot reviewed per scene before detail; scene loads from checkpoint alone (MCP statelessness rule) |
| 5 | **Motion** | Keyframes from the timing vocabulary (`sequence/interpolate/spring`), rossark numeric recipes, seeded/deterministic. | Render frame N twice → identical pixels; motion amplitudes within recipe ranges (halve if unsure) |
| 6 | **Sound** | `cues.json` from scene events → music/SFX → VO sync; measured QA. | −14 LUFS / ≤−1 dBTP; cues frame-accurate; hit starts ~80 ms before picture |
| 7 | **Render** | Stills gate first (2–4 full-size + 360 px sheet per beat), then preview range, then full headless render. | Stills gate passed BEFORE any range render; pinned version/samples/denoiser; `--resume` works |
| 8 | **QA** | Numeric gates + fresh-eyes reviewer (score ≥8/10, ≤2 rounds), golden-frame diff on revisions, fact-check pass against stage-1 sources. | All numbers reported, not adjectives; zero unattributed product claims; out-of-scope frame diff pixel-identical |
| 9 | **Deliver** | MP4 + `.blend` + script + storyboard as text + QA report + SHA-256 receipt. | Files exist and play; `.blend` reopens; receipt recorded |

### 3.3 Explainer vs launch

| Dimension | Explainer | Launch |
|---|---|---|
| Length | 60–120 s | 15–40 s |
| Tone | Calm, instructive, one idea per beat | High-energy, fast cuts, hook in first 2 s |
| Structure | Problem → how it works (2–3 features) → CTA | Tease → hero shot → 1–2 features → name + CTA |
| Audio | Measured VO, music bed low | Music-led, SFX-driven, VO optional |
| Product visuals | Screenshots/UI clips in Blender panels, labeled | Hero product shot, motion-blurred reveals, minimal text |
| Success | Viewer can explain the product afterward | Viewer remembers the name and wants the link |

Both flows share stages 1–9; the concept/storyboard stage branches on type.

---

## 4. Flow C — video editors as power users (assist mode)

User gave no example. Proposed interpretation: the editor keeps creative control; the skill does the measured, mechanical work on request. Full auto (Flow A) is available but is the exception for this audience.

### 4.1 Modes

| Mode | What it does | Editor control |
|---|---|---|
| **Assist (default)** | Named sub-tasks only: auto-sync (multi-cam or scratch-audio sync), selects pass (mark usable takes from transcript), rough cut to a paper edit, proxies, transcript-based text editing ("cut everything after 'um'"), conform (rebuild timeline from EDL/XML), batch color-match across clips, style-match to a reference video | Editor approves the plan before execution; nothing renders without a go |
| **Full auto** | Flow A runs end-to-end | Editor reviews QA report, fixes in their NLE via exported interchange |
| **Reference mode** | "Make this cut like `<reference>`" → measured fidelity (motion-faithful ±80 ms + easing family, or pixel-faithful ≤2% mismatch — chosen at intake) | Fidelity bar fixed at intake; agent reports residuals, never lowers the bar |

### 4.2 Assist-mode deliverables

- **Interchange**: EDL + FCPXML draft out of the Blender VSE timeline; proxies; `timeline.json` as a readable paper edit.
- **Partial automation**: any single pipeline stage from Flow A (ingest, analyze, color, SFX, captions) callable alone, producing that stage's artifact only.
- **Batch**: one approved treatment (grade, caption style, SFX set) applied to N clips in one run, with a per-clip report.
- **Non-destructive always**: sources never modified; VSE references files; every run writes a new sequence name, never overwrites.

### 4.3 What this audience gets that others don't

Numbers exported with every run: cut-accuracies (±ms), loudness, contrast, sync offsets — so the editor can verify in their own tools. Their trust metric: zero silent changes.

---

## 5. Non-goals (v1)

1. **No competing render engines** — no three.js, Remotion, HyperFrames, or ffmpeg-as-editor. Blender (VSE + render) is the engine. ffmpeg only for proxy generation/measurement if needed, not for editing.
2. **No generative video models** (Veo/Seedance/Sora) as a pipeline stage. Photographic hero shots via gen-model is a possible later add-on; v1 is Blender + real footage only.
3. **No live/real-time editing** — no scrubbing, no interactive timeline UI. Batch, preview-still, render.
4. **No NLE plugin or GUI** — no Premiere/Resolve panel. Interchange files only.
5. **No asset generation for product visuals** — v1 does not invent a product's look; screenshots/logo come from the user. No AI-generated fake UI screenshots.
6. **No unlicensed music/sound handling** — no ripping, no "find me this song." Cleared library or user-provided files only.
7. **No multilingual caption/VO translation in v1** — one language per run (the brief's). See open question 4.
8. **No distributed/cloud render farm** — single local machine, headless CLI with `--resume`. No RenderRanch integration.

---

## 6. Open questions for the user

Each answer changes design, not just docs.

1. **Target platforms — which ones are v1 for?** (TikTok/Reels/Shorts vs YouTube vs X vs landing page.) Decides aspect presets, length caps, caption style defaults, and whether 9:16 reframe tracking needs to be robust on day one.
2. **Max footage length per Flow A run?** (30 min? 2 h? 10 h?) Decides proxy strategy, analysis-pass architecture (single pass vs chunked), and whether shot detection can be exhaustive or needs sampling. `SYNTHESIS.md` warns render/analysis cost is the #1 risk — this bounds it.
3. **Captions: burned-in or sidecar `.srt`?** (And for which output?) Decides whether captions are VSE text objects (reflow for 9:16, re-render cost) or a separate deliverable, and whether caption QA measures pixels or just timing.
4. **Language support — English only, or the brief's language at runtime?** Decides whether transcript/word-timing is pinned to one ASR model and whether caption fonts must handle non-Latin scripts.
5. **Hardware/GPU assumptions — what machine does this run on?** (Windows GPU + EEVEE? M-series? CPU-only?) Decides render tier defaults, per-frame cost budget (measured in M1), preview latency targets, and whether Cycles is in scope at all for v1.
6. **Flow B voice-over: TTS allowed, or human/provided audio only?** Decides whether VO generation is in v1 (adds a dependency + voice-casting gate) or script-only with the user recording themselves.

---

### One-line summary

v1 = three audiences, two flagship flows (plus an assist mode for editors), one Blender engine, ten gated stages in Flow A, nine in Flow B, eight explicit non-goals, six answers needed before build starts.
