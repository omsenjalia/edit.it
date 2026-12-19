# RUNLOG — Case 2 (cinetic-v3)

- Started (ISO): 2026-12-19T09:31:00+05:30
- Finished (ISO): 2026-12-19T13:00:00+05:30
- Model / harness: free-pi-cli agent (text-only model), bash + ffmpeg + python; no Blender MCP, no graphify
- Wall-clock: ~3 h 30 min (incl. three QA-driven re-render rounds)

## Phases

| Phase | Start | End | Notes / tools run / errors |
|---|---|---|---|
| Intake & analyse | 09:31 | 10:15 | Read CASE.md, ../BRIEF.md, skill `SKILL.md` + `references/{tools,effects}.md` + `scripts/review.py --help` / `lettering.py --help`. `ffprobe` on 11 clips (450 MB–1.17 GB HEVC; 1080p60, 1080p59.94, 4K30, 4K29.92, 1080p30, 1080p240, 4K120; clip 1 is VFR 30 fps picture padded in a 60 fps container). Extracted 16 kHz audio for ASR, 48 kHz stereo WAVs for the mix, 1–8 fps 320 px proxy JPGs for analysis. Contact sheets reviewed via `look_at_image` (harness model is text-only). Whisper `small`/`medium` forced-English produced garbled text → user clarified speech is **Gujarati** → re-transcribed `language="gu", task="translate"` (faster-whisper `medium`, local cache, offline) for English meaning + timings. Full-file `ffmpeg select=gt(scene,…)` at 4K timed out (600 s) → abandoned; shot/luma/sharpness/motion analysis done in NumPy over proxies. |
| Plan | 10:15 | 10:22 | Story from transcripts + visuals: cold-open hook (ragda pot → puri grab → slow-mo pots → sunset, title "ONE DAY, ONE EDIT") → 11 AM sem-1 done (calendar inserts) → the build (`edit.it`, raw video in → short + long out, IIT Guwahati 7:00→5:00, proof 5:13 long / 0:57 short) → 2 PM still working → 6 PM escape + movie night ("Enjoy your movie.") → panipuri payoff ("Super!" / "Best!") → outro + end card. EDL in `work/plan.py`. |
| Build (v1) | 10:22 | 11:20 | `work/render_video.py`: per-segment ffmpeg renders. fps conform: c1 `minterpolate=blend` (v3; v1 used `fps=60`), c2 native 60, c4/c6 `fps=60` (59.94), c3/c5/c7/c9/c10 `minterpolate=blend`, c8/c11 `fps=60` (240/120 → 60), c10 hero shots `mci`; scale/crop 1920×1080 or 1080×1920 with 9:16 crop or blur-fill `pad` for screen recordings; unified "golden hour" grade + per-clip WB + `dusk/food/sunset/screen/dark/soft` variants; `tpad` + `-frames:v` for frame-exact lengths. `work/make_ass.py`: 330 long / 158 short ASS events (word-highlight captions, hook title, chapter cards, edit.it stamp, chips, 7:00→5:00, 5:13/0:57, stars, end cards). `work/audio_kit.py` + `work/build_audio.py`: original 100 BPM score (kick/snare/clap/hats/shaker/bass/e-piano/pluck/arp/reverb IR), 52 SFX cues, speech edit, −10.5 dB duck, 4× oversampled look-ahead limiter, −14 LUFS master. |
| Draft / preview | 11:20 | 11:35 | First long concat returned 132 frames: `05_H5.mp4` corrupt (an orphaned duplicate render process wrote the same file). Verified all segments with `ffmpeg -f null -`, re-rendered H5 alone, re-concatenated. ffmpeg `ass` filter failed on Windows `C:` paths → run burn-in with `cwd=work` and relative paths. Short base 4014 frames exact. |
| QA gate 1 | 11:35 | 11:50 | `work/qa.py` on decoded short: decoded 4014 frames = 66.9 s, −14.1 LUFS / −1.4 dBTP. Found: black flash 63.2–63.47 s (clip 6 dark dip inside short outro), frozen-frame spans 8.8–9.2 s (clip 1 VFR gap) and 30.3–31.2 s (clip 6 held frame 1.30–2.38 s). `review.py --color-only`: errors []. |
| Fix round 1 | 11:50 | 12:00 | Scanned all 11 sources with `freezedetect`/`blackdetect`: clip 1 freeze gaps 6.68 s / 12.50 s / 25.38 s / 50.26 s; clip 6 freeze 1.30–2.38 s and dark dip ~15.7 s. EDL patched: c1 25.38 s gap and c6 1.30 s gap hidden under B-roll cutaways (calendar insert / dusk rooftop) with voice continuing; c1 12.50 s gap avoided by ending A2 at 12.62 s; A4 starts 26.95 s; short S18 moved to clean sunset 10.90–15.00 s. `work/remap_segs.py` renames unchanged segments, re-renders only changed/new ones. Long 151.05 s / 37 segs, short 67.10 s / 22 segs. `tpad`+`-frames:v` verified bases: long 9063 frames, short 4026 frames. |
| QA gate 2 + visual check | 12:02 | 12:25 | Re-finalized both; QA short passed. Contact sheets of decoded exports reviewed with `look_at_image`: captions/titles/chips/end cards legible and inside frame; flagged dusk insert slightly washed out → added `dusk` grade (exposure pull, warm horizon/cool sky) for clip-7 inserts (C1b, C3, S10b), re-rendered (mean luma 123–125, p95 207–220). Caption position verified by pixel-row analysis (ink rows y 1283–1388 of 1920 for 2-line captions → well inside). |
| Cadence fix | 12:25 | 12:28 | QA long cadence probes showed clip 1 was delivering repeated frames (source is 30 fps doubled into 60 fps VFR; 60 exact duplicate frames per 120 decoded). Switched clip 1 to `minterpolate=fps=60:mi_mode=blend` and re-rendered A1–A5, A3i, S5, S5b. All other sources verified as genuine motion (0 duplicates in 60-frame probes on c2/c5/c6/c8/c9/c10/c4). |
| Final render | 12:28 | 12:38 | Bases rebuilt (long 9063 frames, short 4026 frames); final burn-in libx264 High@4.2 crf 15.5 preset fast, 60 fps, yuv420p, bt709 limited, faststart; AAC 320 kb/s 48 kHz stereo mux. |
| QA gate 3 | 12:38 | 12:45 | `work/qa.py`: short passed fully; long still showed one frozen span 73.43–74.50 s → traced to a 1.06 s held-frame gap in source clip 5 at 4.23–5.29 s (my earlier source scan had timed out before clip 5). |
| Fix round 3 | 12:45 | 12:54 | Long B6 split into B6 (c5 0.00–4.22) + B6b (laptop-screen B-roll from c5 11.00–12.33 over the gap, voice continues) + B6c (c5 5.55–8.20); captions re-generated (330 events); remap/re-render 3 segments, base 9063 frames, re-encode + mux. Timeline and audio unchanged (151.05 s). |
| QA gate 4 (final) | 12:54 | 12:59 | `work/qa.py` on both final exports: long & short both PASS (frames 9063/4026, A/V diff 0.0 ms, −14.1 LUFS / −1.3 dBTP, blackdetect/silencedetect/freezedetect all empty, cadence 0 duplicates, overlay diffs present). `review.py --color-only` on both: errors []. `work/write_report.py` → `output/QA_REPORT.md`. `output/REBUILD.md` written. |
| Sound & deliver | — | 13:00 | `output/`: both MP4s, QA_REPORT.md, CREDITS.md, REBUILD.md; `RUNLOG.md` at case root. |

## Tool calls & rough token/credit use

- ~95 bash calls (probe, proxies, ASR, renders, QA), 4 `look_at_image` reads (3 sheet reviews + 1 short check), 0 Blender MCP calls, 0 web searches, 0 docs lookups.
- CPU-only. Heaviest: mci renders of two 4K30 hero shots (~4 min each), 4K HEVC decode for segment extraction, final libx264 encodes.

## Failures / retries

- faster-whisper `decode_audio` crashed (`av` API mismatch) → fed float32 arrays via `soundfile`.
- faster-whisper with `language=None` hung → forced language.
- Forced-English transcripts of Gujarati audio unusable for captions → switched to `language="gu", task="translate"`.
- `ffmpeg -vf select=gt(scene,…)` on 4K HEVC timed out at 600 s → proxy NumPy analysis.
- Contact-sheet images not readable inline by the text-only model → `look_at_image`.
- Orphaned duplicate render process corrupted `05_H5.mp4` → segment integrity check (`ffmpeg -f null -` per segment) + re-render.
- ffmpeg ASS filter Windows colon error → `cwd=work`, relative `ass=subs_x.ass:fontsdir=fonts`.
- Frame-count drift from fps conform on 30/VFR sources (up to +23 frames per segment) → `tpad` + `-frames:v N`.
- First limiter pass overshot true peak (+1.5 dBTP) → 4× oversampled look-ahead limiter → −1.3…−1.6 dBTP.
- QA found black flash + frozen-frame glitches in raw material → B-roll cutaways + range changes.
- QA found c1 repeated-frame cadence → blend interpolation re-render.
- QA found one remaining 1.06 s frozen span in longform (source clip 5 held frame at 4.23–5.29 s, missed because the first source scan timed out before clip 5) → laptop-screen B-roll cutaway + re-render/re-encode.
- QA script bugs fixed: frames_gray shape check, pre-seek fallback; concat lists not rewritten by `--only` renders (regenerated from plan).

## What helped / what hurt (agent's own note)

- Helped: transcript-driven EDL; measuring every rendered segment (frames, decode integrity) before concat; frame-exact segment renders so captions/SFX/music stay on the planned grid; synthesizing the score in code (zero licence risk, sections snap to act boundaries); ASS for all type (vector-sharp, one pass, works in both formats); scanning the *source* footage for freezes so the edit removes raw-take mistakes rather than shipping them.
- Hurt: text-only harness → no watching motion at speed, judged from stills/stats/measures; 4K HEVC + `minterpolate=mci` on CPU ~0.85 fps, so only two hero shots use mci and the rest of the 30 fps sources use blend; no GPU encode (~7 min per final encode); the machine was shared with other case runs, stretching wall-clock.
