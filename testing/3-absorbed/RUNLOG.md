# RUNLOG — Case 3 (absorbed `editit-studio`)

- Started (ISO): 2026-12-19T09:33:00+05:30
- Finished (ISO): 2026-12-19T12:47:00+05:30
- Model / harness: Freepi coding agent (text-only model this session; images inspected through `look_at_image`), Windows + Git Bash
- Wall-clock: ~3 h 14 min, on a shared CPU with other experiment cases running concurrently

## Phases

| Phase | Start | End | Notes / tools run / errors |
|---|---|---|---|
| Intake & analyse | 09:33 | 10:45 | Read CASE.md, ../BRIEF.md, `.opencode/skills/editit-studio/SKILL.md`, `references/pipeline.md`, `UPSTREAM.md`. Probed all 11 clips with `ffprobe` (HEVC; 1080p60 / 59.94 / 30 / 120 fps and 4K mix; AAC 48k; total 9 min 18 s). Extracted 16 kHz mono WAVs, built 2 fps 384x216 proxies, 2 s contact sheets, `analysis.json` (cuts, silencedetect -35 dB, per-frame luma/sat/Laplacian/motion). Contact sheets reviewed via `look_at_image`. **Key discovery: speech is Gujarati**, not English — the first English `small` ASR pass was a mis-translation, so ASR was re-run: small (CPU int8) on all clips, then medium (CPU float32, English-translation mode, word timestamps) on 1, 2, 7–11 (medium on 4–6 stalled repeatedly on this shared CPU and was abandoned; those three clips use small-model word timings + silencedetect boundaries with hand-cleaned caption lines). Clip 3 (cinema) has no speech (ASR hallucinated the prompt → muted). Clip 11 ends in black from 4.49 s → trimmed. |
| Plan | 10:45 | 11:00 | Story mapped from transcript + contact sheets: hook "7-minute video edited in 5 minutes" → morning/pooja + sem-2 plan on the academic calendar → projects (edit.it raw→auto-cut, IIT Guwahati, T3 Code, antigravity accounts, account switch, lunch/games/anime plan) → break (anime, cinema "no spoilers", rooftop sunset, stairwell) → pani puri (masala, ragda, mixing, plate, "Super! Best!") → outro + end card. Style DNA (Flow A applicability): one warm-charcoal/amber palette, one type voice (Segoe UI Bold / Bahnschrift), keyword-pill captions, hard cuts, -14 LUFS. |
| Spec compile | 11:00 | 11:12 | `work/edl_build.py` → `work/timeline_long.json` (47 beats, 180.05 s, 10 803 frames, 84 caption cards) and `work/timeline_short.json` (19 beats, 67.60 s, 4 056 frames, 66 caption cards); every beat quantised to whole 60 fps frames and carries source in/out timecodes, fit mode, captions and SFX events. |
| Build | 11:12 | 11:35 | (1) Grade: measured per-clip luma/RGB, tuned per-clip WB/gamma/contrast/saturation + one global filmic look (`curves`, warm highlights/teal shadows, light vignette, mild sharpen) with per-beat gamma overrides for dark screen-recording and bright food beats. (2) `work/extract.py`: every beat extracted, fps-normalised to 60, reframed (16:9 = 1920x1080; 9:16 = per-beat crop on subject, or 16:9 band over blurred fill for screen recordings), corrected+graded, to all-intra intermediates (cached per beat). (3) `work/render_gfx.py`: caption cards, title plate, chapter chips, end card; **end-card backdrop rendered in Blender 5.3.1 EEVEE headless** (`work/blender/endcard_bg.py`). (4) `work/assemble.py`: concat + fade/overlay chain → H.264 High L4.2 60 fps. (5) `work/sfx.py` original SFX + `work/mix.py`: speech bus (HPF + compressor + limiter), CC-BY music bed with RMS-driven ducking (25 ms attack / 420 ms release, -14 dB), frame-accurate SFX, 2-pass `loudnorm` master. |
| Draft / preview | 11:22 | 11:27 | 9 s 16:9 and 13 s 9:16 previews assembled at CRF 20/veryfast and inspected as contact sheets via `look_at_image`; fixed keyword-pill spacing in `lib_render.py` before lock. |
| QA gate | 12:02 | 12:46 | First pass on decoded exports exposed: dark hook/first beats (luma 51), dark screen beats (p9 luma 49), hook line repeated inside p3, near-black cinema dip in the 9:16 crop, over-bright food beats → per-beat gamma overrides re-extracted; p3 trimmed to 31.94–37.30; cinema beat split into c3 b-roll 29.0–31.3 + c2 selfie 101.2–103.0; stairwell shortened/brightened; shortform cinema beat replaced by the selfie take; UTF-8 mojibake in `render_gfx.py` fixed; blackdetect parameters corrected (`pic_th=0.98, pix_th=0.10`). Final gate: `work/qa.py` (ffprobe, full decode, ebur128, blackdetect, silencedetect, frame probes), `work/qa_cuts.py` (cut alignment, caption coverage), vendored **`review.py --web` → `errors: []` on both**, **`tempo.py`** (median changed area 29.5 % long / 35.7 % short), plus vision contact-sheet review of both decoded exports. |
| Final render | 11:50 / 12:11 | 12:20 | Two earlier passes were cancelled (Blender end-card swap; brightness/duplication fixes) — cheap because intermediates are cached per beat. Final renders in parallel: libx264 preset medium, CRF 20, High L4.2, 60 fps CFR, bt709 tags, faststart → **long 180.05 s / 10 803 frames / 396 MB**, **short 67.60 s / 4 056 frames / 96 MB**. |
| Sound & deliver | 11:15 | 12:46 | `work/mix.py long short` → premaster -16.1 / -16.2 LUFS → loudnorm (dynamic, TP -1.8) → masters -14.22 / -14.26 LUFS. After AAC 320 k 48 kHz stereo mux: **long -14.2 LUFS, LRA 2.9, TP -1.3 dBTP; short -14.3 LUFS, LRA 3.0, TP -1.5 dBTP**; audio duration == video duration (0.0 ms delta). 18 + 12 frame-numbered SFX cues. Sidecar SRTs (84 / 66 cues), `output/QA_REPORT.md`, `output/CREDITS.md`, `output/SHA256SUMS.txt`. `work/` (4.9 GB of proxies/intermediates) deleted on request after the receipt. |

## Final measured results (decoded exports)

| | Longform | Shortform |
|---|---|---|
| File | `output/longform_16x9_FHD60.mp4` | `output/shortform_9x16_FHD60.mp4` |
| Picture | 1920x1080 @ 60 fps, H.264 High, yuv420p, bt709, 17.28 Mbps, 10 803 frames, 180.05 s | 1080x1920 @ 60 fps, H.264 High, yuv420p, bt709, 11.08 Mbps, 4 056 frames, 67.60 s |
| Audio | AAC-LC 48 kHz stereo 320 kbps, 180.05 s | AAC-LC 48 kHz stereo 320 kbps, 67.60 s |
| Loudness | -14.2 LUFS, LRA 2.9, TP -1.3 dBTP | -14.3 LUFS, LRA 3.0, TP -1.5 dBTP |
| Full decode | OK (0 errors) | OK (0 errors) |
| Black windows / silence gaps >=0.7 s | 0 / 0 | 0 / 0 |
| First / last frame luma | 100.4 / 52.6 (end card hold) | 107.6 / 60.7 (end card hold) |
| Cut sync (detected cuts vs plan) | 38 of 46 boundaries detected, max 66.7 ms, mean 3.1 ms | 16 of 18, max 16.7 ms, mean 1.0 ms |
| Caption coverage of speech-active time | 97.4 % (84 cards) | 98.1 % (66 cards) |
| `review.py --web` errors | `[]` | `[]` |
| SHA-256 | `c40e5c5f…bffb9b6` | `5dfb0ec6…4d489539` |

## Tool calls & rough token/credit use
- ~110 tool calls (read/bash/write/edit), 11 `look_at_image` vision reads (1 rejected for parallel calls).
- No external credits or premium tools used. Network: downloaded 4 Kevin MacLeod CC-BY tracks (1 used); Kenney SFX zip probes returned HTML → SFX synthesized originally. No paid APIs.

## Failures / retries
1. `faster-whisper` decode error with av 19 (`metadata_errors` kwarg) → passed NumPy arrays from `soundfile` instead.
2. ctranslate2 CUDA unavailable (`cublas64_12.dll not found`) despite NVIDIA GPU → CPU int8/float32 used.
3. Medium ASR on clips 4–6 hung (>10 min, 0 output) while small ran in seconds; two runaway Python ASR processes were also found eating all cores (killed). Strategy changed: medium for 1, 2, 7–11; small word timings + silencedetect + hand-cleaned caption lines for 4–6.
4. `ffmpeg 9.1` rejects `-filter_complex_script` → pass `-filter_complex` content directly (also written to `work/assemble/*_filter.txt`).
5. `alimiter` auto-levels to peak 1.0 unless `level=disabled`; and a precedence bug in the music gain (`10 ** (x)/20` vs `10 ** (x/20)`) silenced the bed → fixed, verified with per-bus peak/RMS.
6. `render_gfx.py` UTF-8 mojibake after a cp1252 round-trip patch (em dash / middle dot in end card) → rewritten with `\u` escapes and a coding header; verified on the rendered card.
7. `blackdetect` was first called with `pic_th=0.08` (inverted) and flagged every moody shot → corrected to `pic_th=0.98, pix_th=0.10`; re-measured: zero black windows on both deliverables.
8. Final longform true-peak read -1.0 dBTP (boundary) → remastered with loudnorm TP -1.8 and remuxed audio only (video stream copy): decoded TP -1.3 / -1.5 dBTP.
9. `look_at_image` parallel calls rejected ("another image question is already running") → called sequentially.
10. Blender wrote a test render outside the case folder when given a relative path (C:\work\…) → removed; absolute paths used thereafter.

## What helped / what hurt (agent's own note)
- **Helped:** transcript-first analysis (once the language was correctly identified as Gujarati); contact sheets via the vision model; one shared beat table driving both aspects; frame-quantising every beat before extraction so picture and sound lengths matched exactly on the first mux; contact-sheet review of the decoded export caught the dark hook and the repeated hook line that numbers alone would have missed; writing measurements to JSON instead of prose.
- **Hurt:** shared-CPU contention with other experiment cases made medium-ASR and 4K HEVC extraction very slow (one extract pass 7.5 min); no ears — the mix is verified by measurements only; ASR of Gujarati speech is translation-grade, so captions are edited translations rather than verbatim subtitles; the skill's Blender-VSE engine path was replaced by ffmpeg assembly plus a Blender EEVEE end-card plate, and that gap is disclosed in `output/QA_REPORT.md` rather than papered over.
