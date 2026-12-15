# reference/ — example videos to learn from

Learning material only. When a task says "make it like X", study the matching reference first, then decompose the task.

## Conventions

- File naming: `<slug>-<short-desc>.<ext>` — e.g. `anthropic-horizon-launch.mp4`.
- Every video gets a log entry below: what it is, what to steal from it.
- Keep files small where possible (trim/convert before committing; note original source URL).
- Subfolders allowed by style: `reference/explainer/`, `reference/launch-film/`, etc.

## Log

| File | Source URL | What to learn |
|---|---|---|
| `anthropic-keep-thinking-launch.mp4` | https://www.youtube.com/watch?v=FDNkDBNR7AM | Live-action launch-film grammar: dark warm/cool grade, slow cuts, real scenes with data motifs composited in |
| `zach-d-rope-around-earth.mp4` | https://www.youtube.com/watch?v=U6sPPryc_4s | 9:16 3D explainer: one-concept-per-shot, glowing measurement callouts, lowercase caption band |
| `kurzgesagt-how-small-atom.mp4` | https://www.youtube.com/watch?v=_lNF3_30lUE | Flat-vector explainer: gray vignette stage, one accent color, tiny corner captions, grid repetition |
| `videowright-prompt-to-video.mp4` | https://www.youtube.com/watch?v=lM2Vey45MLo | Code-rendered product video: beat HUD in corners, eyebrow labels, one claim per screen, script→timeline |

### anthropic-keep-thinking-launch.mp4 (90.0 s, 6.6 MB)
- **Style:** Live-action brand film, letterboxed. Dark grade — deep blues and warm amber. Subjects: night city aerial, dark research lab, person at a light-installation, conductor with code-streamer ribbons, walker on a stone path, reflection in a pool.
- **Pacing:** 90 s total. Sampled frames at 3/15/30/45/60/85 s each show a different scene, so shots run roughly 10–20 s with slow internal camera movement; no text cards appeared in any sampled frame.
- **Techniques:** Shallow depth of field, natural light, human-scale framing; digital motifs (code ribbons, particle grid, brain-scan monitor) composited into real scenes rather than shown as UI; one warm accent (amber lights, orange scarf) against blue.
- **Blender-reproducible?** Mostly not — needs live footage. Reproducible parts: grade (blue/amber split), slow push-ins, compositing glowing data elements over plates, letterbox, shot-length rhythm.
- **Steal list:** 1) Blue-dominant + single warm accent grade. 2) Embed the "product" as a glowing motif inside a real scene, never as a screen recording. 3) Let shots breathe 10–20 s; text is absent, the image carries the claim.

### zach-d-rope-around-earth.mp4 (39.6 s, 2.0 MB)
- **Style:** 9:16 (720×1280) 3D cartoon explainer, soft shadows, flat studio-blue background for the host segments, deep-blue starfield for the Earth segments.
- **Pacing:** 39.6 s total. Six sampled frames (2/9/16/24/31/38 s) show six distinct setups — a new visual roughly every 5–7 s, each carrying one caption line.
- **Techniques:** Lowercase white bold captions at ~70 % height, 2–3 words, one phrase per shot; glowing measurement callouts (arrow + "1 ft" / "6 ft" in warm glow) pinned to the geometry being measured; close-up hands as the recurring hero; camera alternates host-shot ↔ space-shot.
- **Blender-reproducible?** Yes, all of it — stylized 3D characters/props, glow-text callouts, star particles, soft shadow, fixed camera setups.
- **Steal list:** 1) Measurement callouts drawn in the scene with a glow, tied to the object they measure. 2) Caption band: lowercase, ≤3 words, same y across cuts. 3) Alternate one host setup with one "phenomenon" setup so every 5–7 s the frame resets.

### kurzgesagt-how-small-atom.mp4 (297.3 s, 14.1 MB)
- **Style:** Flat vector on a light gray radial-vignette stage. Palette: black/white shapes + saturated accents (pink, cyan, yellow, orange); occasional full-bleed texture scenes (dot lattices, particle columns).
- **Pacing:** 297 s total. Sampled at 5/60/120/180/240/290 s: distinct composition per sample; the final sample is the end-credit card, so the film lands its credits by ~290 s.
- **Techniques:** Diagram-as-shot (classic atom orbits with white ring paths and pink electrons); caption text is small, dark, bottom-right, one sentence ("Atoms don't look like this") used to contradict the picture; grid repetition of the same icon (18 atoms in 3 rows) to show scale/multiplicity; end card with role-labeled avatars.
- **Blender-reproducible?** Yes — flat shading, orthographic-ish camera, orbit paths as curves, instanced repeats. Nothing needs real footage.
- **Steal list:** 1) One neutral stage + 1 accent color per scene; keep the stage gray so shapes pop. 2) Let a small caption contradict the image ("X doesn't look like this") — instant curiosity hook. 3) Repeat one icon in a grid to show magnitude instead of explaining it.

### videowright-prompt-to-video.mp4 (69.2 s, 4.2 MB)
- **Style:** Code-rendered dark UI film: near-black navy grid background, orange accent, mono labels, big white sans headlines. Terminal windows, mock SaaS table, orbiting-SVG demo.
- **Pacing:** 69.2 s. Sampled at 3/15/30/45/55/66 s: six different beats; corner HUD reads "BEAT 03 T 00.60s", "BEAT 04R SCRIPT = TIMING", "BEAT 05 AGENT MATRIX 3/3", "BEAT 06 INSTALL" — beats are named and numbered on screen.
- **Techniques:** Persistent HUD (beat number left, section name right) as navigation; orange eyebrow labels ("COMPATIBILITY", "Animated SVG") above each headline; one claim per screen; a visible script→timeline panel (segments with durations, "SYNCED ✓") as the meta-demo; typed/caret cursor reveals in the terminal.
- **Blender-reproducible?** Yes — everything is UI motion: panels, type, caret blink, orbit paths, camera pushes over 2D layers. Blender would composite these as planes/text.
- **Steal list:** 1) Beat HUD in the corners: number + section name, so the viewer always knows where they are. 2) Eyebrow label + one-line claim per screen — never two claims. 3) Show the timeline itself as a shot (script segments with durations) — proves the "audio drives timing" story visually.

## Analysis template (copy per video)

```markdown
### <file>
- **Style:** e.g. kinetic typography, 3D product, screen recording
- **Pacing:** shot length, cut rhythm, total duration
- **Techniques:** camera moves, transitions, text treatments, sound cues
- **Blender-reproducible?** what maps to bpy/scenes/render, what does not
- **Steal list:** 3 concrete things to reuse
```
