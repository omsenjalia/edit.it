---
name: video-edit-blender
description: Drives Blender MCP (VSE for raw footage auto-edit & EEVEE for 3D product videos) to ingest footage, plan edits, enforce Style DNA constraints, build scenes, and deliver verified video assets.
---

# Video Edit Blender Skill (`video-edit-blender`)

This skill automates professional video editing and generation using Blender's Python API (`bpy`) and Video Sequence Editor (VSE), paired with Blender EEVEE for 3D product scenes. It enforces strict QA gates, deterministic rendering, and Style DNA profile conformance.

---

## 1. Flow Routing & P0–P8 Pipeline

Every task must follow the **P0–P8** phase lifecycle. Main thread plans, dispatches, verifies, integrates, and commits; subagents build.

| Flow | Description | Key Stages / Constraints |
|---|---|---|
| **Flow A — Raw Footage Auto-Edit** | Raw footage in → auto-edited shortform (9:16) & longform (16:9) out. | Transcript ASR → `silencedetect` → scene detect → G1 clip QC → hook ≤3s → pacing & b-roll → ffmpeg `.cube` LUT + VSE grade → SFX & ducked music (−14 LUFS) → dual-aspect render. |
| **Flow B — Product Explainer / Launch** | Product description/links/assets in → 3D storyboarded launch or explainer video out. | Source-backed brief → script & timing (`words × 0.5 s`) → Style DNA JSON → Blender 3D scene build (`.blend` checkpoints) → draft preview & stills gate → golden-frame QA → final render + sound pass. |
| **Flow C — Editor Assist** | Surgical VSE, EDL, FCPXML, SFX, grade, or caption tasks. | Target sub-tasks dispatched via subagents with strict verification on output timelines. |

### Pipeline Phases Summary (`references/pipeline.md`)
- **P0 Brief & Intake**: Lock brief, route flow, pin fidelity mode and approval gates. Refuse on zero usable footage or ambiguous specs.
- **P1 Analyze & Technical QC**: Ingest, proxy, ASR word timestamps, scene detect, and G1 clip QC (`usable`, `at_risk`, `unusable`).
- **P2 Edit Plan / Storyboard + Style DNA**: Hook selection (<3s), beat map, source timecode citation, script budgeting (`words × 0.5 s`), lock Style DNA profile.
- **P3 Spec Compile**: Write lintable `timeline.json`, per-beat scene specs, and compiled Style DNA constraints (`style_dna.schema.json`). Lint must return 0 errors before build.
- **P4 Build**: Blender VSE data API non-destructive assembly (Flow A) or 3D blockout → `look()` → materials/light with `.blend` checkpoints per call (Flow B). **Never render range through MCP socket; headless CLI only (`blender -b`).**
- **P5 Draft Render + Lint**: Low-res proxy or draft render + single-frame previews and contact sheets (`ffmpeg tile=3x3`). **Never encode final MP4 before passing P5.**
- **P6 QA Gate**: Evaluate G1 clip QC, G2 Style DNA conformance, G6 packaging overlay masks (`platform_pack.json`), G7 loudness arc (`ebur128`), and golden-frame diffs (≤2% mismatch or PSNR >35 dB).
- **P7 Final Render**: Headless CLI render (`blender -b file.blend ... -a`). Flow A renders both 16:9 and 9:16 from the same cut plan. Verify outputs with `ffprobe`.
- **P8 Sound Pass & Deliver**: Frame-accurate SFX placement (~80ms before picture, `cues.json`), music ducking (−15 to −25 dB), integrated −14 LUFS / ≤−1 dBTP master, muxing, and SHA-256 receipt binding.

---

## 2. Iron Rules & Constraints

1. **Stills Gate & Draft Lint**: Never encode a final release MP4 before passing P5 Draft Render + Lint and verifying single-frame/contact-sheet previews.
2. **Style DNA Compilation**: Never rely on "vibes". Compile all style choices into machine-readable JSON constraints and lint via `editit-style-check` before rendering.
3. **Blender 5.3+ `bpy` VSE API**: Use modern Blender data APIs (`scene.sequence_editor.strips.new_movie/new_sound/new_effect`, `strip.split()`, `left_handle`, `right_handle`, adjustment layers, TextStrips). Route `.cube` LUTs via ffmpeg `lut3d` or VSE strip modifiers.
4. **Audio Standards**: SFX lead 60–100ms before picture event. Music ducked −15 to −25 dB under active speech. Master loudness target −14 LUFS integrated (±0.5 LU) and ≤−1 dBTP true peak.
5. **No Socket Range Renders**: All final and draft range renders must execute via headless CLI (`blender -b`), never blocking the agent socket.

---

## 3. Dynamic Asset Policy (CRITICAL)

- **Manifest Check**: Always check `assets/` manifests first (`b-roll`, `music`, `sfx`, `luts`, `overlays`, `fonts`, `icons`, `polyhaven`, `ambientcg`, `blender-motion`).
- **On-Demand Downloads**: **You are NOT limited to pre-downloaded assets.** Whenever a video requires specific B-roll, SFX, music, `.blend` templates, 3D props, HDRIs, LUTs, overlays, fonts, or icons not present in `assets/`, **download new assets on demand** via official APIs (Poly Haven, GitHub, Pexels, Pixabay, Freesound), direct CDNs, or authenticated browser sessions where the user is logged in (BlendSwap, BlenderKit).
- **Verification & Logging**: Verify downloaded assets (`ffprobe`, magic bytes, or headless Blender check) and log them immediately into the session asset manifest.

---

## 4. References

For complete P0–P8 tables, Style DNA schema rules (1–16), G1–G7 gates, and troubleshooting instructions, consult:
- [`references/pipeline.md`](file:///C:/Users/Om%20Senjalia/Desktop/edit.it/.opencode/skills/video-edit-blender/references/pipeline.md)
