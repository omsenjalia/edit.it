# GAP-REGISTER — new gaps edit.it can own (not stated in baseline)

Date: 2026-12-17. Author: subagent synthesis pass.
Baseline read before writing: `research/SYNTHESIS.md`, `remotion.md`, `hyprframes.md`, `community-practices.md`, `blender-mcp-video.md`, `local-skills-inventory.md`, `blender-vse.md`, `auto-edit-landscape.md`, `motion-remix.md`, `findecode-reel-skill.md`, `docs/SPEC.md`, `AGENTS.md`, `MEMORY.md`, and all 15 files in `reference/grammar/`.
Rule applied: any item already stated as known or planned in those files is NOT registered here (see "Rejected candidate territories" at the bottom for what was probed and dropped).

---

## Leverage rank table (sorted high → low)

Formula: **Leverage = (Audience pain × Our unfair advantage) ÷ Effort**, each scored 1–5 (5 = worst pain / strongest unique edge / least effort). Ties go to higher pain.
Audience pain = how visibly the miss hurts the delivered video or blocks a paying audience. Unfair advantage = how much our existing corpus/engine position makes this cheaper for us than anyone else. Effort = build cost to a working gate.

| Rank | ID | Gap | Pain | Advantage | Effort | Leverage |
|---|---|---|---|---|---|---|
| 1 | G1 | Technical-footage QC gate before edit planning | 5 | 4 | 2 | **10.00** |
| 2 | G2 | Style-DNA conformance compiler + rendered-output QA | 5 | 5 | 3 | **8.33** |
| 3 | G3 | Reference-to-caption-style transfer | 5 | 4 | 3 | **6.67** |
| 4 | G4 | 3D look-dev continuity tokens + cross-scene lint | 4 | 5 | 3 | **6.67** |
| 5 | G5 | Silence punctuation as a timed, checked edit asset | 4 | 3 | 2 | **6.00** |
| 6 | G6 | Platform-packaging QA (cover frame, UI-occlusion safe zones, delivery caps) | 4 | 3 | 2 | **6.00** |
| 7 | G7 | Loudness arc shaped by edit energy (not one LUFS number) | 4 | 4 | 3 | **5.33** |
| 8 | G8 | Reference-video → grammar compiler + edit-constraint emitter | 5 | 4 | 4 | **5.00** |
| 9 | G9 | Automated keyword-emphasis selection per caption sentence | 3 | 3 | 2 | **4.50** |
| 10 | G10 | Open raw-footage→edit benchmark and regression corpus | 3 | 5 | 4 | **3.75** |

---

## G1 — Technical-footage QC gate before edit planning

- **Gap name:** No auto-editor scores raw clips for technical usability (defocus, clipped exposure, shake, stutter/rolling-shutter) and rejects bad takes before planning; perception is content-only.
- **Evidence:** `research/auto-edit-landscape.md` §2 product table — every product's "Perception method" column is transcript, virality score, audio energy or take quality (OpusClip "Transcript + virality scoring", TimeBolt "On-device audio energy + transcript", Gling "Transcript + take quality", Descript "Full transcript as timeline"). None lists video-quality scoring. `docs/SPEC.md` Flow A stage 1 probes only "duration, fps, resolution, codec, audio presence"; stage 2 flags "audio quality (clipping, noise)" — audio only, zero video-quality flags. `reference/grammar/dtc-beauty-ugc-2026.md` Visual style: "locked frame in sink macros, fixed tripod for shot 7" vs "hand-held micro-shake in selfie shots"; `reference/grammar/runway-gen-4-5.md` Hook: "First proof shot … deliberately weird … capability, not beauty" — shot choice assumes an implicit quality judgment the products never make explicit.
- **Why nobody closes it:** auto-edit vendors are transcript/SaaS-centric and cost-averse; frame-level quality scoring at scale needs decoded pixels and per-clip thresholds nobody has packaged. It is unglamorous compared to "AI picks viral moments".
- **Capability our skill must own:** `editit-qc` stage between Ingest and Watch: per-clip metric sheet — sharpness (Laplacian variance), exposure (clipped-pixel %, mean luma), stability (global motion/MTI), strobe/cadence flag — emitting `{usable, at_risk, unusable}` per clip plus a reason line; plan lint refuses an unusable clip unless the user explicitly overrides, and chooses alternate b-roll automatically. Testable: inject one blurred clip, one overexposed clip, one shaky clip into a known-good dump; gate must flag all three with numbers and not flag the clean takes; median runtime ≤ one sampled frame/sec of proxy.
- **Flow hit:** A (primary: vlog dumps), C (batch selects / technical triage). B only if user-supplied assets.
- **Falsification test:** find one shipping auto-editor or agent skill that ingests raw clips and emits per-clip focus/exposure/shake scores used to exclude clips before planning. If found, close G1.
- **Leverage:** Pain 5 × Advantage 4 ÷ Effort 2 = **10.00, rank 1**.
- **Baseline checked against:** auto-edit-landscape §1–§2, SPEC Flow A stages 1–2, SYNTHESIS §3C, local-skills-inventory cross-cutting 4–6.

## G2 — Style-DNA conformance compiler + rendered-output QA

- **Gap name:** The 14-file grammar corpus is write-only: nothing compiles a Style DNA spec into renderer constraints and nothing scores the finished MP4 back against the rules that generated it.
- **Evidence:** `reference/grammar/insta-reel-Dg04oxdtgW2-style-target.md` "Style DNA — THE EXTRACTION SECTION" has 16 falsifiable rules (rule 1: 34 beats in 52.7 s, avg 1.55 s; rule 3: 0.00–0.75 s macro-pull, audio < −55 dB until 0.90 s; rule 8: one green keyword pill per sentence; rule 15: −14.3 LUFS, LRA 3.2 LU). `reference/grammar/insta-reel-dgpy3pwgbiL.md` Text & typography gives timestamped caption geometry; `reference/grammar/dtc-beauty-ugc-2026.md` gives 9-shot structure. None of the 15 specs references a consumer; `research/SYNTHESIS.md` #15 says "measure the reference frame instead of saying 'premium'" and #38 gives golden-frame diff (pixel identity to self), not conformance to a style spec. `docs/SPEC.md` stage 9 QA gates check loudness/contrast/sync and a reviewer 8/10 — no style-rule check.
- **Why nobody closes it:** Style specs are prose/markdown everywhere (brand books, design systems); turning them into executable checks needs a measurement deck (ffmpeg scene/audio + frame probes) most teams never build. Existing QA tools compare render-vs-golden-self (HyperFrames, our #38) or benchmark code correctness (Cliphouse), not render-vs-style-grammar.
- **Capability our skill must own:** `style_dna.schema.json` + `editit-style-check`: compile each rule into a check with threshold, measurement method and tolerance (ASL distribution, per-100 ms audio RMS floor for silence rules, keyword-pill count per sentence, caption box height/position, dominant-colour share, text-area %, cut-on-audio-peak rate). Runs on rendered MP4 + timeline.json, emits per-rule measured value and pass/fail; also runs on a reference MP4 to calibrate the rule set. Testable: score the 15 corpus deliverables; tags the two known outlier films (runway 1.07 s ASL, notion 3.95 s ASL, zero-silence vs silence-punctuated) correctly; a hand-broken render fails the specific rule.
- **Flow hit:** all (A, B, C — every deliverable and every "like X" brief).
- **Falsification test:** find one open tool/skill that consumes a machine-readable style spec (not a code repo, not a goldens folder) and scores an arbitrary MP4 for conformance with per-rule numbers. If found, close G2.
- **Leverage:** Pain 5 × Advantage 5 ÷ Effort 3 = **8.33, rank 2**.
- **Baseline checked against:** SYNTHESIS #15–#18, #37–#39, §3C, §4 golden-frame strategy; SPEC Flow A stage 9 / Flow B stage 8; hyprframes.md §2.3–2.4; local-skills-inventory cross-cutting 4–6; all 15 grammar specs.

## G3 — Reference-to-caption-style transfer

- **Gap name:** Nobody ingests a reference video and reproduces its caption treatment (box geometry, font weight/case, stroke/shadow, highlight token, word-switch cadence) on new speech; caption styling is sold only as manual template presets.
- **Evidence:** `research/auto-edit-landscape.md` §2 Submagic row: "AI captions (visual differentiation)… caption styling leads the market" — via a template library, not extraction. `reference/grammar/insta-reel-dgpy3pwgbiL.md` Text & typography: burned-in captions "white, bold, italic, sans, centered lower-third, 1–2 lines, Hinglish romanized, switch every ~0.5–1.2 s (word-group pace)", plus a black rounded topic pill top-center persistent 0.0–~7.4 s. `reference/grammar/dtc-beauty-ugc-2026.md` Text & typography: split-screen "BEFORE"/"AFTER" captions 31.67–35.83 s — heavy rounded sans caps, white fill, thick black outline + soft shadow, ~6 % frame height at ~75 % frame height, only 2 text events in 40.6 s. `reference/grammar/insta-reel-Dg04oxdtgW2-style-target.md` rules 4, 8, 12: hook pill (white box, radius 12 px, top 14 %, 60 px at 720 w), green keyword pill, dark stat badges. Our docs never propose extracting caption style from a reference: SYNTHESIS #11/#17 cover caption timing and numeric gates, remotion-captions covers generic workflow.
- **Why nobody closes it:** caption tools sell their preset packs as the product (Submagic's moat); measuring another video's caption pixels to rebuild the style is reverse-engineering work nobody ships. It also needs OCR/frame measurement plus a renderer that can reproduce arbitrary type styles.
- **Capability our skill must own:** `caption_style_measure.py` → `caption_style.json` (safe-area box, font class/weight/italic/case, fill/stroke/shadow, max lines, chars-per-card, switch cadence s, highlight token rule, optional top pill geometry); renderer imports the JSON as caption preset for both 9:16 burn-in and 16:9 sidecar style. Testable: measure dgpy3pwgbiL and dtc-beauty specs, rebuild captions on a new audio, re-measure rebuilt output: box position ±2 % height, switch cadence ±80 ms, colour ΔE, stroke presence = match; judge sheet reviewed.
- **Flow hit:** all (A shortform burn-ins, B launch-style reels, C batch style application).
- **Falsification test:** find one shipping tool/skill that takes a reference MP4 and automatically outputs a reusable caption style applied to new audio without hand-building a preset. If found, close G3.
- **Leverage:** Pain 5 × Advantage 4 ÷ Effort 3 = **6.67, rank 3** (tie broken on pain).
- **Baseline checked against:** auto-edit-landscape §2, SYNTHESIS #9/#11/#17/#30, local-skills-inventory cross-cutting 9, remotion-captions row, all insta/dtc grammar specs.

## G4 — 3D look-dev continuity tokens + cross-scene lint

- **Gap name:** Our 2D scene kit locks type/spacing/tint tokens, but parallel Blender subagents each build their own scene with no shared contract for lens, light temperature, world values or material response — the 3D equivalent of the documented font-size drift.
- **Evidence:** `research/community-practices.md` §2 r/Remotion post: agent-built scenes drifted "font sizes 14→19 px for the same role, gaps 2→22 px, tint opacity 8→18 %" until tokens were moved into code. `research/SYNTHESIS.md` #10 and §4 plan "one scene/beat per file, scene-build subagents in parallel" with a scene kit of 2D tokens only; nothing locks 3D look-dev values. Yet the grammar corpus shows the top films lock them hard: `reference/grammar/apple-iphone17pro.md` Visual style — "near-total black field … studio product lighting … vignette-to-black on every product frame … no handheld"; `reference/grammar/google-pixel9-gemini.md` — recurring cream card colour (~#F4F1EC) and warm daylight palette; `reference/grammar/stripe-sessions-2024.md` — palette "locked to event gels: magenta/pink dominant"; `reference/grammar/dtc-beauty-ugc-2026.md` — white-on-white with one green accent. `research/blender-mcp-video.md` §5 notes each MCP exec is a fresh namespace, so each parallel builder reconstructs look from scratch unless it reads a saved contract.
- **Why nobody closes it:** Blender agent skills (arjun988 95-skill pack, RobLe3 cc-blender-skill) validate per-step or per-scene; look-dev continuity across separately built scenes is invisible until final assembly and needs renderer-aware tokens. 2D pixel-drift culture hasn't been ported to 3D.
- **Capability our skill must own:** `lookdev.tokens.json` (lens mm, camera height/angle role, f-stop/DOF class, key/fill/rim light colour temp + intensity ratios, world colour/strength, floor/backdrop material, grade look) loaded by every scene-build subagent; `editit-look-lint` extracts actual values from each saved `.blend` (`get_scene_info`-style read) and refuses scenes outside tolerance (e.g. light temp ±150 K, lens within declared set, world value ±10 %). Testable: two parallel builders produce shots that pass lint and whose measured render histograms fall within one stated band; deliberately off-token scene fails with the offending value.
- **Flow hit:** B (primary, multi-scene product films), A only if generated overlays/scenes are used.
- **Falsification test:** find a Blender-MCP skill/scene kit that ships a 3D look-dev token manifest and a cross-scene lint verifying lens/light/material/world continuity. If found, close G4.
- **Leverage:** Pain 4 × Advantage 5 ÷ Effort 3 = **6.67, rank 4**.
- **Baseline checked against:** SYNTHESIS #8–#14, §4 subagents, §5 risks; community-practices §2/§3; blender-mcp-video §4–§5; local-skills-inventory; all grammar specs.

## G5 — Silence punctuation as a timed, checked edit asset

- **Gap name:** Styles treat silence as an intentional anchor (muted cold open, negative space before a title, silent end card, sound trailing/leading picture); our pipeline only knows "duck before reveal" and one integrated loudness number.
- **Evidence:** `reference/grammar/insta-reel-Dg04oxdtgW2-style-target.md` Style DNA rule 3 + Sound design: "0.00–0.90 s effectively silent (−57 → −69 dB in 50 ms windows). The first sound … transient at 0.90 s". `reference/grammar/rivian-r1-favorite-things.md` Sound design: "Opening 0–0.45 s is deliberate near-silence before audio enters"; "End card audio gap: silence 99.89–100.53 s, then sound returns". `reference/grammar/vercel-ship-2024.md`: "0.00–2.25: quiet intro −18 → −26 dB"; "28.50–35.75: single 8 s exponential fade … film ends in near-silence, no button/sting at end". `reference/grammar/openai-sora2.md`: "1.1 s silence 122.54–123.66 cleanly separates title card from coda". `reference/grammar/linear-inspect-2026.md`: "exactly one silence: 234.64→236.79 (2.15 s) — the end card is silent". `reference/grammar/apple-iphone17pro.md`: audio runs to 54.47 s, ~4.4 s past picture cut to black (S34 starts 50.07), silence to 59.55 s. Contrast: `notion-what-is.md` "no fade-out — film ends at full level"; `runway-gen-4-5.md` "zero silence anywhere". Our docs: SYNTHESIS #30 covers "stop 0.15–0.5 s before a reveal"; auto-edit-landscape §4 targets −14 LUFS/−1 dBTP; neither defines pre-roll silence, pre-title negative space, end-card gap, or tail-over-black as planned, timed elements.
- **Why nobody closes it:** audio tools optimize a single loudness target and treat all silence as removable dead air (TimeBolt's whole product is removing silence); distinguishing *kept* silence as craft requires picture-aware timeline data.
- **Capability our skill must own:** `silence_plan` block in timeline.json (`muted_open_s`, `pre_title_dip_ms`, `endcard_silence`, `audio_out_tail_s`) emitted into `cues.json` and linted (`editit-lint` flags unprotected audio before a hook or over an end card); decoder measures RMS floor windows on the rendered master against the plan (±50 ms, ≤ −45 dBFS for muted open). Testable: a B-flow short with muted-open and end-card silence passes measured envelope; removing the plan fails the same check.
- **Flow hit:** A and B (both sound-designed outputs); C when applying a house style.
- **Falsification test:** find one auto-editor or agent skill that encodes planned silence positions (open/negative space/end card/tail) and verifies measured RMS against them. If found, close G5.
- **Leverage:** Pain 4 × Advantage 3 ÷ Effort 2 = **6.00, rank 5** (tie broken on flow centrality).
- **Baseline checked against:** SYNTHESIS #29–#32; auto-edit-landscape §4; earshot / real-sound rows in local-skills-inventory; SPEC Flow A stage 6 / Flow B stage 6; all grammar specs.

## G6 — Platform-packaging QA: cover frame, real UI-occlusion safe zones, delivery caps

- **Gap name:** No QA gate checks the first frame as a cover image, validates layout against the platform's actual overlay zones (top status, bottom caption/username), or enforces per-platform delivery caps before publish.
- **Evidence:** `reference/grammar/insta-reel-Dg04oxdtgW2-style-target.md` "Platform packaging": "Cover/first frame = blurred green keyboard with the white hook pill already readable at 0.00 s: cover image still communicates the hook before playback"; "Frame is composed for the IG UI: top 14 % is the hook pill zone (clear of the status/IG top bar), bottom 6 % is the desk (dark, low-detail, so IG's caption/username overlay sits on it without hiding content)." `reference/grammar/insta-reel-dgpy3pwgbiL.md` Text: topic pill top-center, CTA in three channels (spoken / caption / post caption). `docs/SPEC.md` Flow A stage 7 mentions "safe margins" and "no off-screen text in 9:16"; stage 9 QA lists contrast/energy/audio/golden-frame, no cover-frame or platform-UI overlay check; SPEC open question 1 leaves platform presets undecided — no gate anywhere validates them on the rendered file.
- **Why nobody closes it:** platform UI changes and vendors don't publish occlusion maps; caption editors only show generic safe zones. Packaging is treated as manual posting work, not a video artifact.
- **Capability our skill must own:** `platform_pack.json` per target (aspect, max duration, resolution/fps/bitrate ceiling, overlay rectangles, cover-frame rule) + `editit-pack-check` that composites the registered overlay masks over rendered frames at t=0 and across sampled beats, checks hook text visibility at frame 0 (contrast/size floor at 360 px), checks no key subject/caption under overlay rectangles, and fails on delivery caps. Testable: rendered 9:16 with caption in bottom 8 % fails under Reels/TikTok overlay mask; cover frame with no readable hook fails; pass variant reports measured margins.
- **Flow hit:** A (primary), B (launch reels/landing), C (batch delivery).
- **Falsification test:** find one shipping tool/skill that validates a rendered MP4 against platform UI-occlusion overlays plus cover-frame legibility plus delivery caps in one QA step. If found, close G6.
- **Leverage:** Pain 4 × Advantage 3 ÷ Effort 2 = **6.00, rank 6**.
- **Baseline checked against:** SPEC Flow A stages 7–10 + open question 1; SYNTHESIS #17/#21; local-skills-inventory caption bands; insta reel specs; auto-edit-landscape §2.

## G7 — Loudness arc shaped by edit energy (not one LUFS number)

- **Gap name:** Mastering in our spec is a single static target (−14 LUFS / −1 dBTP), while the strongest grammar films grade loudness over time in step with cut speed and act structure; no tool plans or checks a loudness envelope.
- **Evidence:** `reference/grammar/runway-gen-4-5.md` Sound design: "Loudness follows edit speed: −20 dB intro → −10 dB body → strobe crescendo peaks at −5.8 dB mean (shot 79) → hard drop to −20.7 for the portrait → endcard −16.1"; Cut rhythm: "Loudness curve tracks cut-speed curve." `reference/grammar/vercel-ship-2024.md`: bed builds to "loudest sustained section … −9.5 to −13.7 dB under the two plain text cards" then 8 s fade. `reference/grammar/figma-config-2025.md`: "soft intro mean −24 to −32 dB for 0–8.8 s, then a beat drop exactly at shot 8 (8.83 s) holding ~−17 dB mean for the body"; "quietest audio (−31.9 dB) sits right before the 'Figma Sites' title". `reference/grammar/stripe-sessions-2024.md`: per-10 s means −15.0 / −18.9 / −14.9 dB. `docs/SPEC.md` stage 6 acceptance: "loudness mastered to −14 LUFS integrated / ≤ −1 dBTP" only; SYNTHESIS #17 gate is the same single number; real-sound master is −14 LUFS/TP ceiling.
- **Why nobody closes it:** loudness normalisation standards (platform −14 LUFS) give one safe number; shaping an envelope requires per-section intent plus an analyzer that reports loudness over time (ebur128 momentary/short-term), which auto-editors don't wire into editing.
- **Capability our skill must own:** `loudness_arc` in timeline.json: named acts with target short-term LUFS bands (e.g. quiet open ≤ −30 for ≤1 s, body −16…−13, peak ≤ −10, landing ≤ −18) generated from measured motion/cut energy and checked by `editit-audio-check` (ffmpeg `ebur128` short-term series): every act's mean short-term within ±2 LU, integrated still −14±0.5 LUFS, TP ≤ −1 dBTP. Testable: one render per act plan passes bands; flat-mixed version fails the intro/peak band checks with numbers.
- **Flow hit:** A and B.
- **Falsification test:** find one tool/skill that accepts a time-varying loudness target keyed to timeline sections and masters or QAs a program against that curve. If found, close G7.
- **Leverage:** Pain 4 × Advantage 4 ÷ Effort 3 = **5.33, rank 7**.
- **Baseline checked against:** SPEC Flow A stage 6 / Flow B stage 6; SYNTHESIS #30–#32; auto-edit-landscape §4.4; earshot/real-sound rows; all grammar specs.

## G8 — Reference-video → grammar compiler + edit-constraint emitter

- **Gap name:** Extracting a usable grammar from a reference MP4 is still hand labour (detector passes, frame reads, manual cut consolidation), and nobody turns those measurements into constraints for cutting *new raw footage* ("edit this like that reel").
- **Evidence:** `reference/grammar/notion-what-is.md` Cut rhythm: "threshold 0.3 found 1 cut; 0.12 found 4; 0.05 found 18 … 4 cuts hand-counted"; `reference/grammar/linear-inspect-2026.md`: "~14 further joins are slow cross-dissolves that never trip scene detection … hand-merged"; `reference/grammar/anthropic.md` header: "ffmpeg select='gt(scene,0.3)' → 36 cuts … 12 shots are hand-counted"; `MEMORY.md` 2026-12-17 method note: "0.3 threshold under-counts rapid micro-cut sequences … pair 0.3 with 0.12 + manual verification"; `research/SYNTHESIS.md` #26–#27 and SPEC Flow C "Reference mode" define measured fidelity for motion rows (reanimate) but nothing that converts a reference into an edit-timeline constraint set (ASL distribution, burst cadence, act lengths, cut-on-audio-peak rate, cut-to-accent alignment, silence positions). HyperFrames `/reverse-any-video` rebuilds the source project (see hyprframes.md) rather than applying its grammar to other footage; take-one's `analyze-style.mjs` is internal to that skill.
- **Why nobody closes it:** multi-pass shot detection fails on dissolves, micro-cuts and strobe sequences; mapping rhythm stats onto a different footage dump is an editing decision problem, not a vision problem, so video-model teams and NLE vendors skip it.
- **Capability our skill must own:** `ref_grammar.py`: multi-threshold cut merge (0.3 + 0.12 + frame-diff confirmation) + built-in audio beat/energy + `text_area` sampling → `reference_grammar.json`; `editit-plan --like reference_grammar.json` constrains timeline.json (ASL target ±25 %, mandatory burst windows, cut-on-accent ratio, act count) and lint enforces it before build. Testable: run on two different reference reels (e.g. dgpy3pwgbiL 1.59 s ASL, runway 1.07 s ASL), plan new footage; generated timeline's ASL/cut-on-peak stats land within tolerance, and lint rejects an unconstrained plan.
- **Flow hit:** A and C (reference mode, style-match), B (launch "like X").
- **Falsification test:** find an open tool/skill that outputs machine-readable edit-structure stats from an MP4 and applies them to cut a different clip set. If found, close G8.
- **Leverage:** Pain 5 × Advantage 4 ÷ Effort 4 = **5.00, rank 8**.
- **Baseline checked against:** SYNTHESIS #26–#27, §3D; SPEC Flow C Reference mode, Flow A input contract "Style reference"; rossark/reanimate rows in local-skills-inventory; hyprframes.md §2.4; MEMORY method note; all grammar specs.

## G9 — Automated keyword-emphasis selection per caption sentence

- **Gap name:** Caption tools highlight every word in karaoke style; none pick the one argument-carrying token per sentence for a distinct pill/colour treatment, even though the grammar target does exactly that.
- **Evidence:** `reference/grammar/insta-reel-Dg04oxdtgW2-style-target.md` Style DNA rule 8: "Keyword pill: exactly one highlighted token per sentence, white text on bright-green rounded rect (radius ~6–8 px, height 1.35× cap height) … Never more than one pill per sentence; never an outline or shadow", observed at 2 s ("22"), 7 s ("sent them?"), 12–13 s ("track conversions"), 24 s ("views."), 31 s ("Track"), 39 s ("every single step"), 44 s ("agency?"), 52 s ("Free trial."). Rule 4: persistent white hook pill top 14 %. `reference/grammar/insta-reel-dgpy3pwgbiL.md`: persistent black topic pill "Product saas videos dYs?" top-center 0.0–~7.4 s. `reference/grammar/google-pixel9-gemini.md`: prompt chips ("Reimagine as rocks" / "…dramatic sunset"). Our docs specify caption budgets (#11 shot-list captions 1–3 words, #17 numeric gates) and keyword pills are listed only as a steal item in the corpus, with no rule for *selecting* the word.
- **Why nobody closes it:** karaoke highlight is a deterministic per-word animation everyone ships; semantic emphasis needs the argument structure of the script, so caption SaaS would need an LLM pass and a style variant per preset.
- **Capability our skill must own:** `emphasis.py`: given caption script + word timestamps, select ≤1 keyword span per sentence (allowlisted POS/number/verb-object rules or LLM with strict schema), emit `emphasis.json` consumed by caption renderer (pill style from style tokens/caption_style.json) and checked by lint (0 or 1 span per sentence, span length ≤3 words, no overlap). Testable: on a 12-sentence launch script, every sentence gets exactly one span, numeric/claim terms chosen (₹ figure, product noun, CTA verb), rendered frames show pill geometry per style rule.
- **Flow hit:** A (shortform burn-ins), B (launch reels).
- **Falsification test:** find one caption tool/skill that automatically selects one emphasized keyword span per sentence from script/audio and renders it in a distinct style. If found, close G9.
- **Leverage:** Pain 3 × Advantage 3 ÷ Effort 2 = **4.50, rank 9**.
- **Baseline checked against:** SYNTHESIS #11/#17; local-skills-inventory cross-cutting 9, remotion-captions; grammar Dg04 rules 4/8, dgpy Text; auto-edit-landscape §2 caption rows.

## G10 — Open raw-footage→edit benchmark and regression corpus

- **Gap name:** The only public agent-video benchmark scores generative models writing Remotion motion graphics; there is no open benchmark for raw-footage editing quality, so neither our skill nor buyers can regenerate a measured quality claim.
- **Evidence:** `research/community-practices.md` §4: Cliphouse Motion Graphics Benchmark (14 models, three briefs, deterministic Remotion TSX, no `Math.random()`, fixed palette, 80 px safe margin) — scope is motion graphics, not footage editing. `research/auto-edit-landscape.md` §2: the only comparative auto-edit accuracy numbers are vendor-self-published (TimeBolt: "on 1-h test — TimeBolt 0 missed fillers … Descript 448 fillers … Gling 607 fillers" — labelled "Vendor benchmark (caveat: self-published)"). `docs/SPEC.md` §1.1 success metric is "Re-edit rate … north-star metric" with no dataset defined; `research/local-skills-inventory.md` cross-cutting 4–6 gives internal numeric gates but no corpus.
- **Why nobody closes it:** raw footage has consent, licensing and size costs; vendors prefer proprietary eval; researchers lack human-edited gold timelines with QA labels. HyperFrames' golden MP4s are code-regression fixtures, not editing-quality pairs.
- **Capability our skill must own:** `bench/`: ≥5 source dumps (30 s–5 min, mixed lighting/motion, talking-head + b-roll + filler) each with a licensed human-edited reference cut + rubric (hook ≤3 s with measured hook strength, cut accuracy vs reference, loudness/sync gates, reviewer 8/10 blind score) and a `editit-bench` runner reporting per-metric vector and regression delta between skill versions. Testable: run two skill versions and CI fails on any metric drop >2 %; published results carry command + hashes.
- **Flow hit:** A (primary), B (second corpus), internal M5 M3 regression.
- **Falsification test:** find an open dataset of raw footage + human reference edits + public baseline scores for auto-editors. If found, adopt it and close G10.
- **Leverage:** Pain 3 × Advantage 5 ÷ Effort 4 = **3.75, rank 10**.
- **Baseline checked against:** community-practices §4; auto-edit-landscape §2; SPEC §1.1 + stage 9; hyprframes.md golden-MP4 strategy; MEMORY progress.

---

## Grammar corpus measurement ledger (what the evidence base actually holds)

All 15 specs read in `reference/grammar/`. Columns show the measurements each gap draws from.

| Spec | Runtime | Shots / ASL | Evidence used by |
|---|---|---|---|
| `anthropic.md` | 72 s | 49 / 1.47 s | G8 (hand splits, 59 frame reads) |
| `openai-sora2.md` | 133.65 s | 90 / 1.49 s | G5 (1.1 s silence 122.54–123.66) |
| `apple-iphone17pro.md` | 59.55 s | 34 / 1.75 s | G5 (audio to 54.47 s vs cut to black 50.07 s), G4 |
| `google-pixel9-gemini.md` | 201.59 s | 121 / 1.67 s | G4 (cream card palette), G9 (prompt chips) |
| `stripe-sessions-2024.md` | 109 s | 85 / 1.28 s | G4 (event-gel palette), G7 (per-10 s means) |
| `linear-inspect-2026.md` | 236.8 s | 45 / 5.26 s | G5 (end card only silence 234.64–236.79), G8 (dissolves missed) |
| `vercel-ship-2024.md` | 35.9 s | 12 / 2.99 s | G5 (quiet intro, 8 s fade), G7 (build/drop) |
| `figma-config-2025.md` | 81 s | 52 / 1.56 s | G7 (drop at shot 8, 8.83 s) |
| `notion-what-is.md` | 87 s | 22 / 3.95 s | G5 (contrast: no fade), G8 (3 detection passes) |
| `hyperframes-studio.md` | 80.8 s | 34 / 2.38 s | G4 (off-white canvas, mint accent) |
| `rivian-r1-favorite-things.md` | 101.2 s | 62 / 1.63 s | G5 (0–0.45 s near-silence, end-card gap 99.89–100.53 s) |
| `dtc-beauty-ugc-2026.md` | 40.6 s | 9 / 4.51 s | G3 (BEFORE/AFTER 31.67–35.83 s), G4 (white-on-white) |
| `insta-reel-dgpy3pwgbiL.md` | 20.7 s | 13 / 1.6 s | G3 (Hinglish captions 0.5–1.2 s cadence), G6 (UI safe zones), G8 |
| `insta-reel-Dg04oxdtgW2-style-target.md` | 52.7 s | 34 / 1.55 s | G2 (16 Style DNA rules), G3, G5, G6, G7, G9 |
| `runway-gen-4-5.md` | 88.07 s | 82 / 1.07 s | G7 (loudness = cut speed), G5 (zero silence contrast) |

---

## How each leverage score was set (shared definitions)

- **Pain 5:** defect shows up in the delivered MP4 or blocks a named audience's publish decision (bad clip on screen, caption style mismatch, style drift). **Pain 3:** internal quality/trust benefit, buyer does not see it directly.
- **Advantage 5:** we already hold the raw material or engine seam (15-file corpus, Blender scene pipeline, measured epilogue tools). **Advantage 3:** generic scripting anyone could copy.
- **Effort 2:** one Python script/module on existing ffmpeg/proxy outputs, ≤1 day. **Effort 3:** script + schema + lint rule + test fixture, 1–3 days. **Effort 4:** new tooling/multi-stage pipeline or data collection, 3+ days.

---

## Falsification search playbook (run before closing any gap)

1. **G1:** search GitHub/npm for auto-editor "clip quality score" OR "sharpness exposure shake reject" video agent; check OpusClip/Descript/Gling/TimeBolt changelogs for video-QC.
2. **G2:** search for "style spec to video QA" / "design system video conformance" / "brand compliance video checker".
3. **G3:** search "caption style transfer from reference video" / "clone captions style"; check Submagic/OpusClip feature pages for "match reference captions".
4. **G4:** search GitHub `blender mcp lookdev tokens`, `blender scene lint lighting continuity`, `blender-mcp skill validate lens light`.
5. **G5:** search "silence as design timeline" / "planned silence video editing agent"; check earshot/real-sound issues for planned-silence checks.
6. **G6:** search "social video safe zone overlay validation tool" / "cover frame legibility checker".
7. **G7:** search "loudness automation curve timeline sections mastering tool" / "dynamic loudness target per act".
8. **G8:** search "reference video to edit decision list" / "video style grammar extractor" / "edit like this video tool".
9. **G9:** search "keyword emphasis caption selection LLM" / "auto highlight key word captions".
10. **G10:** search "open benchmark video editing agent raw footage" / "auto editor leaderboard dataset".

A hit that genuinely satisfies the capability column closes that gap (drop from register, note in MEMORY.md).

---

## Residual observations not registered (below gap floor or partly known)

- **Per-frame dual-aspect face/safe-zone audit** — SPEC stage 8 already promises zero frames with speaker face lost, "verified on sampled stills"; making the audit per-frame is an implementation upgrade, not an unrecognised gap.
- **Cut on measured music peak / beat grid** — covered by SYNTHESIS #7 (+80 ms rule) and huashu doctrine; no new register entry.
- **Color shot-matching measurement inside VSE** — absence of color automation is already known (auto-edit-landscape §2); we chose not to re-register it. If a gap is wanted later, measure-residual scope belongs to G2's measurement deck.
- **Text-card / chapter grammar as act punctuation** — observed in figma (black title cards), apple (alternation), notion (negation stack) but storyboard lint (#22) already forbids ending on text card and knows title mechanics; no new capability named.
- **Reuse of signature stings / motifs across acts** — grammar shows it (Dg04 logo vortex twice, vercel dust, hyperframes dots) but SYNTHESIS #19 "objects carry continuity" and corpus steal lists cover reuse; not registered.
- **Multilingual / Hinglish caption shaping** — SPEC open question 4 already owns the decision; not registered as a market gap.

---

## Rejected candidate territories (probed; already known/covered in baseline)

| Probe territory | Evidence it is already in baseline | Verdict |
|---|---|---|
| Preview-first / stills ladder / preview latency | SYNTHESIS §5.7, §3F #34; blender-mcp-video §6.3; hyprframes.md takeaway 5 | Known; do not register |
| Audio-first timing (VO/beat drives cuts) | SYNTHESIS #3, #5, #29–#31; community-practices §2 Kiln; SPEC stages 3/6 | Known; no new gap |
| Dual-output 9:16 + 16:9 from one timeline | SPEC stage 8 acceptance ("both deliverables cut on identical timecodes"); §2.3; stage 9 | Known; only sub-item "sampled reframe audit" noted, not registered as new |
| B-roll/color automation absence in products | auto-edit-landscape §2 ("Nobody … automates b-roll, color, sound design, or pattern-interrupt pacing") | Known; unfilled sliver registered as G1 (technical QC), not as b-roll selection |
| VSE slow render / proxies / CPU encode / no LUT / no ducking / no optical flow / static TextStrip | blender-vse §1 capability table rows 15, 24, 28, 18; §3 pain points 1–9 | Documented engine constraints, not new market gaps |
| Reference motion cloning / measurement | SYNTHESIS #26–#27; local-skills-inventory rossark §10 + reanimate; SPEC Flow C Reference mode | Known; new sliver is edit-grammar emitter G8 only |
| Fresh-eyes critic / anti-slop rules / "premium" adjectives | SYNTHESIS #15–#18; local-skills-inventory cross-cutting #5 | Known; new sliver is executable spec conformance G2 only |
| MCP statelessness, spatial reasoning, determinism drift, skill granularity | SYNTHESIS §5 risks 1–8 | Known |
| Interaction / point-at-frame / review room UI | local-skills-inventory cross-cutting #10; SPEC non-goal 3 (no live/real-time editing) | Known + deliberate non-goal |
| Language / Hinglish caption text handling | SPEC open question 4; findecode-reel-skill.md (Hinglish VO) | Known open question; not a new gap |

---

## One-line verdict

Ten new gaps, rank 1 **technical-footage QC** (10.00), rank 2 **Style-DNA conformance compiler** (8.33); each has a timestamped evidence base, a testable capability and a falsification check. Register closes anything above falsified; nothing recycled from SYNTHESIS/SPEC.
