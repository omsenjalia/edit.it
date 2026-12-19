---
name: editit-studio
description: Absorbed edit.it skill. Edits raw vlog footage into finished dual-aspect videos (Flow A), directs product explainers/launch films (Flow B) and surgical editor assists (Flow C). Blender MCP (VSE + EEVEE) renders; Cinetic Studio v3 craft standards, motion primitives, sound workflow and review tools (MIT, vendored) direct, score and verify. Use for raw-footage auto-edit, launch/product films, motion graphics, kinetic type, pacing, sound pass and master QA.
---

# Edit.it Studio (`editit-studio`)

Two layers, one skill:

- **Engine & pipeline (ours):** Blender MCP / Blender 5.3 (`bpy`, VSE for footage, EEVEE for 3D) + the P0–P8 phase gates in [`references/pipeline.md`](references/pipeline.md).
- **Craft, motion & QA (Cinetic Studio v3, MIT, vendored — see `UPSTREAM.md`):** directing standards, motion/compositing/type primitives, sound workflow and the `review.py` master verifier under [`references/craft/`](references/craft/) and `scripts/`.

**Precedence.** Cinetic governs *taste* (pacing, type, motion, sound direction, review method). `references/pipeline.md` governs *process and technical gates* (phase ordering, Style DNA, Blender rules, delivery receipts). Blender is the renderer — ignore Cinetic's Remotion mentions; the Studio tools are renderer-agnostic.

---

## 1. Flow routing & P0–P8

| Flow | Description | Craft / tool overlay |
|---|---|---|
| **A — Raw footage auto-edit** | raw footage → hook, cuts, b-roll, grade, captions, SFX, music → 16:9 + 9:16 from one pass | Cinetic pace/one-world rules; `rhythm.py` beat grid; `tempo.py` weak-second scan; `review.py --web` |
| **B — Product explainer / launch** | product in → script → Style DNA → Blender scenes → launch/explainer film | Read `references/craft/launch.md` + `directing.md` first; effects from `effects.md`; plates from `fx.py` / `motion.py` / `kinetic.py` / `lettering.py` |
| **C — Editor assist** | surgical VSE/EDL/FCPXML/grade/caption tasks | Same QA tools; smallest chunk that satisfies the request |

Phases (full tables in `references/pipeline.md`):

- **P0 Brief & Intake** — lock brief, route flow, pin fidelity mode and approval gates. Refuse on zero usable footage or ambiguous specs.
- **P1 Analyze & technical QC** — ingest, proxies, ASR word timestamps, scene/silence detect, G1 clip QC (`usable`, `at_risk`, `unusable`). Optional: `scripts/study.py` for reference motion, `scripts/rhythm.py` for musical landmarks.
- **P2 Edit plan / storyboard + Style DNA** — hook ≤3 s, beat map with source timecode, script budget (`words × 0.5 s`), lock Style DNA. Apply the direction standards in §2. For launches open `references/craft/effects.md` before storyboarding.
- **P3 Spec compile** — lintable `timeline.json`, per-beat scene specs, compiled Style DNA constraints; lint must return 0 errors before build.
- **P4 Build** — Blender VSE non-destructive assembly (Flow A) or 3D blockout → `look()` → materials/light with `.blend` checkpoints (Flow B). Overlay/type plates may be rendered by `scripts/fx.py`, `motion.py`, `kinetic.py`, `lettering.py` or `stage.py`. **Never render a range through the MCP socket — headless CLI only (`blender -b`).**
- **P5 Draft render + lint** — low-res proxy/draft render, single-frame previews and contact sheets. Run `scripts/tempo.py` on the proxy to find dead seconds before locking picture. **Never encode a final MP4 before P5 passes.**
- **P6 QA gate** — G1 clip QC, G2 Style DNA conformance, G6 packaging overlay masks, G7 loudness arc, golden-frame diffs (≤2% mismatch or PSNR >35 dB). Master verification with `scripts/review.py` (cadence, audio, script timing, colour tags, contact sheets, decoded frames). QA never cites planned timeline numbers — it probes the rendered MP4.
- **P7 Final render** — headless CLI render. Flow A renders both 16:9 and 9:16 from the same cut plan. Verify the actual exports with `ffprobe` and a decode check.
- **P8 Sound pass & deliver** — frame-accurate SFX (~80 ms before picture, verify attack offsets with `rhythm.py`), music ducking −15 to −25 dB, integrated −14 LUFS / ≤−1 dBTP master, mux, SHA-256 receipt. Music selection, cue grids and credits via `scripts/sound.py`; equal-loudness A/B via `scripts/listen.py`.

---

## 2. Direction standards (Cinetic — mandatory on every output)

Hold every film to all nine (full text in `references/craft/launch.md`, `directing.md`, `type-and-vfx.md`):

1. **Hook in the first two seconds** — a visible change or claim specific to this footage; skip dead time before the first event.
2. **A connected story** — input → several useful changes → outcome; preserve recognisable details across cuts.
3. **Pace and escalation** — a new beat every 0.8–2.2 s; one thing held long enough to read, then more. Every action shows before, during and after.
4. **One world** — one palette, one type voice, one texture per film; change ground only when the story changes place or state.
5. **Guide the eye** — preserve a visible point across scale/depth/location changes; hard cuts where they are clearer than a transition.
6. **Always in motion, smooth** — nothing stops dead; exponential easing (fast arrival, long settle; eases in and out from rest; constant-ratio `logScale` zooms).
7. **One place to read** — one optically centred sans-serif line, regular/medium weight; stable baseline while surrounding material travels; avoid giant stacks, serifs, extruded or mirrored type unless directed.
8. **Kill weak seconds** — `tempo.py` on a proxy; tighten accidental waits, keep intentional breathing room.
9. **Review from the exported file** — muted at phone width, then with sound; check joins, captions, audio tail and end card; rebuild and recheck fixes.

---

## 3. Iron rules (ours — non-negotiable)

1. **Stills gate & draft lint** before any final encode.
2. **Style DNA compiled** to machine-readable JSON and linted (`editit-style-check`) before build.
3. **Blender 5.3+ `bpy` VSE API** — `scene.sequence_editor.strips…`, `strip.split()`, `left_handle`/`right_handle`, adjustment layers, TextStrips.
4. **Audio standards** — SFX lead 60–100 ms; duck −15 to −25 dB under speech; −14 LUFS ±0.5 LU integrated; ≤−1 dBTP true peak.
5. **No socket range renders** — headless CLI only.
6. **QA never cites planned `timeline.json` numbers** — always probe the rendered MP4 directly (`ffprobe`, decode, `review.py`).
7. **Known failure fixes (verbatim from project memory):** re-encode long-GOP sources to all-intra before VSE assembly; remap raw-source timestamps onto edited-timeline coordinates; `scene.frame_end` is exclusive; audio length == video length; validate and visually inspect every downloaded asset on frames, not filenames; outro holds over blurred dimmed footage to the final frame.

---

## 4. Vendored review, motion & sound tools

Run from the project folder with `<S>` = path to this skill's `scripts/` directory. Python 3.10+ and ffmpeg/ffprobe are enough for review/sound/grids; NumPy/OpenCV/Skia/HarfBuzz for the optional renderer and compositor. Full command reference: `references/craft/tools.md`.

| Need | Command / module |
|---|---|
| Master verification (cadence, audio, script, sheets, colour) | `python <S>/review.py film.mp4 --web` |
| Check script timing before any render | `python <S>/review.py --plan edit.json --seconds N --fps F` |
| Find dead seconds / weakest passage | `python <S>/tempo.py proof.mp4 --out pace.json` |
| Study a reference's motion, scale changes, ending | `python <S>/study.py …` |
| Beat / tempo grid from a recording | `python <S>/rhythm.py audio.mp3 --bpm 117 --out score` |
| Music/FX shortlist, cue grids, credits | `python <S>/sound.py suggest …`, `sound.py credits …` |
| Equal-loudness A/B between candidate tracks | `python <S>/listen.py …` |
| Compositing, contour transitions, ink transfer | `scripts/fx.py` |
| Motion primitives (easing, logScale, contours) | `scripts/motion.py` |
| Kinetic type + measured single-line lettering | `scripts/kinetic.py`, `scripts/lettering.py` |
| Pure-Python frame stage + precise mixing | `scripts/stage.py` |

---

## 5. Dynamic asset policy (CRITICAL)

- **Manifest check:** check `assets/` manifests first (`b-roll`, `music`, `sfx`, `luts`, `overlays`, `fonts`, `icons`, `polyhaven`, `ambientcg`, `blender-motion`).
- **On-demand downloads:** you are NOT limited to pre-downloaded assets. Download required B-roll, SFX, music, `.blend` templates, 3D props, HDRIs, LUTs, overlays, fonts, icons on demand via official APIs (Poly Haven, GitHub, Pexels, Pixabay, Freesound), direct CDNs, or authenticated browser sessions.
- **Verification & logging:** verify downloaded assets (`ffprobe`, magic bytes, headless Blender check, frame inspection) and log them immediately in the session asset manifest; record source + licence in `CREDITS.md`.

---

## 6. References

- [`references/pipeline.md`](references/pipeline.md) — P0–P8 tables, Style DNA rules 1–16, G1–G7 gates, troubleshooting.
- [`references/craft/launch.md`](references/craft/launch.md) — directing a launch/explainer film.
- [`references/craft/directing.md`](references/craft/directing.md) — directing from the product, walkthroughs.
- [`references/craft/effects.md`](references/craft/effects.md) — effects toolbox, pace review.
- [`references/craft/type-and-vfx.md`](references/craft/type-and-vfx.md) — type in motion, VFX joins.
- [`references/craft/tools.md`](references/craft/tools.md) — all working commands.
- `UPSTREAM.md` — Cinetic source commit and MIT terms.
