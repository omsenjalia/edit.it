# motion-remix — research note

Researched 2026-12-16. Target: https://github.com/MaksZeD/motion-remix (MIT, Python). Read: README, `film.py`, `scene.py`, `scene.json`, `editions.py`, `sound.py`, `shared.py`, `facet.cpp`, full git tree via API. Cross-checked against `research/SYNTHESIS.md`.

---

## 1. What it is

- A **GitHub template repo** (`"is_template": true`, API `repos/MaksZeD/motion-remix`) that renders one fixed **29.48 s / 737-frame / 25 fps / 1920×1080** motion-graphics sequence entirely from code: Python + OpenCV draws every frame, a 1171-byte C++ rasterizer shades gradient meshes, FFmpeg encodes MP4 (README.md; `film.py` `FPS = 25`, `FRAMES = 737`).
- **Not** a Remotion derivative, **not** an agent skill, **not** a template pack of scenes. No `package.json`, no SKILL.md, no manifest, no AI integration anywhere — it is a single-purpose code-rendered film you fork and re-text (README "Make a version of your own").
- Metadata: **38 stars, 4 forks, 0 open issues, 2 commits**, created 2026-12-13, last push 2026-12-13 — 3 days old at research time (API `stargazers_count`, `pushed_at`, `open_issues_count`). MIT for code only; explicitly **no rights to the reference video** it was reconstructed from (README "Source and license").
- Distribution: "Use this template" button + Colab notebook `remix.ipynb` (README links). The author's origin is a reference-video reconstruction: studio meshes, type outlines, timing "reconstructed from a reference video" (README "Source and license").

## 2. Architecture

- **Frame-as-function core.** `frame(n)` validates `0..736`, then dispatches through a `SCENES = [(start_frame, draw_fn), ...]` table, picking the last entry with `start <= n` (`film.py`). Every draw fn takes the absolute frame number and returns a `1080×1920×3` uint8 BGR array (README "Edit any frame").
- **Scene modules = shot list.** `opening.py` 0–159, `studio.py`/`search` 160–356, `progress.py` 357–441, `editions.py`+`posters.py` 442–609, `finale.py` 610–736, `sound.py` all frames (README table; `film.py` `SCENES`).
- **Streaming encode.** Frames are piped raw into `ffmpeg -f rawvideo -pix_fmt bgr24 … libx264 -crf 15`, audio muxed in the same command with `apad,atrim=duration=737/25` so track length always matches picture (`film.py` `encode()`).
- **Config file, not code, for users.** `scene.json` holds text, `paper`/`ink` hex, `seed`, per-image `focus` crop coords, `labels` overrides (`scene.json`); `scene.py` loads it once at renderer start and derives media list/audio pick from `media/`.
- **Two-tier type system.** Original strings use hand-reconstructed vector outlines in `art/paths.json`; any *changed* string falls back to live auto-fitted typesetting (`scene.py` `changed()`, `typeset()`; `shared.py` `letter()`).
- **Drawing kit** in `shared.py`: perspective quad projection, piecewise-linear keyframe interp, smoothstep ease, seeded grain, alpha-masked compositing, rounded-rect masks.
- **Assets baked offline.** `art/*.npz` (meshes, dither patterns, gradients) + `art/*.json` (type outlines, paths) are precomputed artifacts loaded via `np.load` (`shared.py` `data()`); `mesh.py` + `facet.cpp` rebuild raster assets on first run (README setup).
- **Audio is generated, not sourced.** `sound.py synthesize()` writes the whole soundtrack (bells, keystrokes, swells) as WAV from hard-coded frame cue lists, seeded by `config["seed"]` (`film.py` main: no `--audio` → `synthesize(track, cues, FRAMES, FPS, config["seed"])`).

## 3. Novel / noteworthy techniques (cited)

1. **One cue list drives both picture cuts and sound.** `editions.py` `cues = [442, 453, …, 585]` (28 cut frames) is imported by `film.py` for shot dispatch *and* splatted into `sound.py`'s shutter-click loop (`for frame in [... *cues ...]`). Cuts and clicks are the same data — sync by construction, zero drift.
2. **Static held compositions + editorial rhythm instead of per-shot animation.** `editions.py insert()`: "Each composition is held unchanged for its entire shot"; motion comes from cut frequency (28 cuts in 168 frames ≈ 0.55 s average) plus per-cut layout changes (`editions.py` `cues`, `insert(k)`).
3. **Preview-by-frame-numbers as the whole QA loop.** `python film.py --preview 36 201 326 442 565 710` writes half-size PNGs of named frames to `preview/` and stops — no render, no encode (`film.py` `main()`; README "Change the scene" gives a motion-check frame set `127 132 140 …`).
4. **Graceful text-override fallback.** Replacing a title re-typesets the new string into the original outline's box (`cv.getTextSize` fit, supersampled ×2 for small labels) while untouched tracks keep exact outlines (`scene.py` `typeset`, `changed`; `shared.py` `letter`). User edits can never break layout metrics.
5. **Deterministic per-frame grain.** `np.random.default_rng(353 + n)` keyed on frame number — noise reproduces exactly across runs (`shared.py` `grain`).
6. **1171-byte C++ gradient-mesh rasterizer.** Barycentric interpolation + Jacobi relaxation accumulating vertex color corrections, compiled on first run via ctypes-style `render()` (`facet.cpp` `paint()`; `shared.py` `asset()`); everything else is plain OpenCV.
7. **Cheap "3D" print-stack look** without a renderer: `cv.getPerspectiveTransform` + `warpPerspective` + `fillConvexPoly` alpha mask + 1px edge highlight (`shared.py` `project()`, `mapquad()`), driven by `plane()`/`rect()` quad literals per card (`editions.py` `card`, `paper_stack`).

**Absent (checked):** no lint, no golden-frame/diff QA, no schema validation of `scene.json`, no CI, no easing vocabulary (just `ease()` smoothstep in `shared.py`), no named beats (bare frame ints everywhere), no AI hooks, no skill packaging.

## 4. Steal list (overlap vs `SYNTHESIS.md` noted)

| # | Steal | Source | SYNTHESIS overlap |
|---|---|---|---|
| 1 | **Single cue list for picture + sound** — cut frames feed SFX placement directly; add ours as `cues.json` events emitted by scene code | `editions.py` `cues` → `sound.py` `*cues` | **Same as #29** (cues.json computed from picture code) — but this is a *working minimal implementation*, useful as a reference when building P8/M4 |
| 2 | **`--preview <frame numbers>` CLI** — named-frame PNG dump as the primary edit loop, with a curated "motion check" frame list per README | `film.py` `main()` | Confirms #16/#34 (stills gate, preview ladder) — pattern redundant, but the *curated check-frame list* idea (one command = the frames that prove motion) is a sharp version worth copying into `editit-preview` |
| 3 | **Text-override never breaks layout** — auto-fit replacement into original metrics, per-key opt-in via `labels` | `scene.py` `typeset`/`changed`, `shared.py` `letter` | **New.** Extends #10 (scene kit tokens): our Blender text objects need the same contract — agent-swapped copy must fit the designed box |
| 4 | **Hold static, cut fast** — cheap energy via editorial rhythm; 28 cuts / 168 frames | `editions.py` | Partially new vs #23 (energy curve): concrete recipe — for low-budget beats, prefer more cuts over more animation |
| 5 | **Audio length clamped in-encoder** (`apad,atrim=duration=frames/fps`) — track always matches picture | `film.py` `encode()` | **New micro-fix** for our P8 mux step; we specify −14 LUFS but not length clamping |
| 6 | Frame-as-function dispatch table, seeded PRNG, raw-pipe encode | `film.py`, `shared.py` `grain` | **Redundant** — SYNTHESIS #8/#33 already mandates this |
| 7 | Bare frame-int cue lists, no names/schema/lint/QA | `editions.py`, `sound.py` | **Anti-pattern** vs SYNTHESIS #12 (named beats) — do not copy; proves why `timeline.json` + `editit-lint` (#37) matter |
| 8 | OpenCV 2D code renderer, perspective-card collage | `shared.py` `project` | **Ignore** — SYNTHESIS §1.10: general 2D motion graphics is HyperFrames' free turf; none of this beats HTML/CSS/GSAP |

## 5. Verdict

**Adapt (3 micro-patterns), otherwise ignore.**

- **Ignore as a system**: it is a one-film template — no skill, no QA, no lint, no 3D, no agent surface. Its whole domain (2D kinetic type, cards, gradient outro) is exactly where SYNTHESIS §1.10 says we must not compete. 38 stars / 2 commits / 3 days = novelty signal, not prior art we must match.
- **Adapt**: (a) shared picture/sound cue list — cheapest path to SYNTHESIS #29, proven in code; (b) curated `--preview` frame list as the named one-command preview; (c) text-override-fits-box contract for our scene kit (#10); (d) `apad/atrim` length clamp in P8 mux.
- **No overlap loss**: every big idea it has is already in SYNTHESIS (#8, #11, #16, #23, #29, #33, #34); what it adds are four small implementations, none of which change our architecture or milestones.

## 6. FinDecode check

**No `FinDecode-Reel-Skill` (or any "FinDecode") file/folder in the repo.** Full recursive tree fetched via GitHub API (`git/trees/main?recursive=1`, `truncated: false`) — zero matches. Top level: `art/` (only directory), `.gitattributes`, `.gitignore`, `LICENSE`, `README.md`, `editions.py`, `facet.cpp`, `film.py`, `finale.py`, `mesh.py`, `opening.py`, `posters.py`, `preview.jpg`, `progress.py`, `remix.ipynb`, `requirements.txt`, `scene.json`, `scene.py`, `shared.py`, `sound.py`, `studio.py`. `art/` contains only `.npz`/`.json` asset files (aurora, bloom, cloud, dots, glass, loft, near, push, reveal, silhouette, tiles, wave, …).

## 7. Sources

- https://github.com/MaksZeD/motion-remix (README, file tree, license, stars)
- https://api.github.com/repos/MaksZeD/motion-remix (metadata: stars/forks/issues/dates/template flag)
- https://api.github.com/repos/MaksZeD/motion-remix/git/trees/main?recursive=1 (complete tree, FinDecode check)
- https://raw.githubusercontent.com/MaksZeD/motion-remix/main/film.py (SCENES dispatch, preview CLI, ffmpeg pipe)
- https://raw.githubusercontent.com/MaksZeD/motion-remix/main/editions.py (cue list, held compositions)
- https://raw.githubusercontent.com/MaksZeD/motion-remix/main/sound.py (cue-driven synthesized score)
- https://raw.githubusercontent.com/MaksZeD/motion-remix/main/scene.py (config load, text fallback typeset)
- https://raw.githubusercontent.com/MaksZeD/motion-remix/main/shared.py (perspective project, key/ease, seeded grain)
- https://raw.githubusercontent.com/MaksZeD/motion-remix/main/facet.cpp (gradient-mesh rasterizer)
- https://raw.githubusercontent.com/MaksZeD/motion-remix/main/scene.json (user config schema)
- Local: `research/SYNTHESIS.md` (overlap baseline)
