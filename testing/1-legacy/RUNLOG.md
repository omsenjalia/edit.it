# RUNLOG — Case 1 (legacy `video-edit-blender`)

- Started (ISO): 2026-12-19T04:01Z (09:31 IST)
- Finished (ISO): 2026-12-19T08:35Z (14:05 IST)
- Wall-clock: ≈ 4 h 34 min
- Model / harness: FreePi CLI, single agent (no subagent-dispatch tool exposed in this harness; all P0–P8 phases executed inline, per-file fan-out done with parallel shell jobs)
- Engine: Blender 5.3.1 VSE (headless `blender -b … -a`) for all picture; numpy/scipy + ffmpeg for the sound pass and muxing.

## Deliverables (receipt)

| File | Frames / duration | Spec | Size | SHA-256 |
|---|---|---|---|---|
| `output/vlog_longform_16x9_1080p60.mp4` | 17,543 / 292.383 s | 1920×1080@60 H.264 High yuv420p 16.0 Mb/s + AAC 256k 48 kHz stereo | 595.5 MB | `0f959a7f1c1a79d79dda19ca6e150d5fcfcb71308a95d61f8ca394d36fcbb0b7` |
| `output/vlog_shortform_9x16_1080p60.mp4` | 4,693 / 78.217 s | 1080×1920@60 H.264 High yuv420p 16.5 Mb/s + AAC 256k 48 kHz stereo | 163.7 MB | `3af30cd92827db0a30a2de3aad096fba21beb439f4454a1734975071870541f1` |
| `output/QA_REPORT.md` | — | QA report with measured gates | — | — |
| `output/CREDITS.md` | — | third-party assets + licences | — | — |
| `output/qa/` | 32 files | contact sheets + key stills extracted from the decoded exports | — | — |

## Environment / intake facts (P0–P1)

- Footage: `footage/1.mp4 … 11.mp4`, HEVC, mix of 1080p and 4K, **VFR** (r_frame_rate metadata unreliable: e.g. 8.mp4 flagged 240 fps, avg 28.9; 11.mp4 flagged 120, avg 29). Durations 6.3 s → 166.7 s (≈ 9 min 15 s total).
- Speech language: **Gujarati** (user correction at T+25 min). Pass 1 ASR (faster-whisper `medium`, `language=en`) only produced Whisper's implicit translation; re-ran with `task=translate, language=gu` (guard `language_probability = 1.00` on every file).
- PyAV in system Python is broken for `av.open` (`metadata_errors` kwarg); fed 16 kHz numpy arrays to faster-whisper instead.
- Tools: ffmpeg/ffprobe 9.1, Blender 5.3.1 (headless), Python 3.13 (numpy, scipy, opencv, skia-python, librosa, faster-whisper).
- Assets fetched (logged in `output/CREDITS.md`): Inter/Anton/Bebas Neue/Archivo Black (OFL) from GitHub google/fonts + rsms/inter; 17 CC0 SFX previews from Freesound (CC0 filter); Kevin MacLeod music (CC BY 4.0) from incompetech.com.

## Phases

| Phase | Start | End | Notes / tools run / errors |
|---|---|---|---|
| Intake & analyse (P0–P1) | 04:01Z | 05:15Z | ffprobe ×11; 16k audio extraction; 1 fps contact sheets ×15 reviewed with `look_at_image`; ASR pass 1 (medium/en) then Gujarati→English translate (medium, all 11 files) → `work/asr_gu_med/*.json`; silencedetect `-32 dB:d=0.25` ×11; G1 QC (sharpness/luma/clip/motion per 0.5 s on conformed CFR proxies) → `work/analysis/g1_qc.json`; 11 × CFR 1080p60 conform `work/conform/h/*.mp4` + 48 kHz stereo WAV `work/audio48/`. |
| Plan + Spec (P2–P3) | 05:15Z | 05:50Z | `work/plan.py` → `work/plan/long.json` (84 shots, 104 caption cards, 19 graphics, 292.4 s) and `short.json` (25 shots, 75 word-level caption cards, 12 graphics, 78.2 s); EDLs `work/plan/*_edl.txt`; lint checks (no empty shots, captions inside shots, graphics non-overlapping, no unusable clip used as clean take). Style DNA: Flow-A applicability (pacing / emphasis / captions / loudness / transitions), staged-world rules not applicable. |
| Build (P4) | 05:50Z | 07:15Z | Skia overlay renderer `work/gfx.py` + `work/build_gfx.py` (104 long + 75 short caption PNGs, chips, cards, headline, title/end cards, anime card, sticker, animated ProRes-4444 stat clip 7:15→5:13→0:57); per-shot 9:16 reframe conforms `work/conform/v/*.mp4` (`work/conform_v.py`); VSE builder `work/build_vse.py` → `work/vse/long.blend` (17,543 frames) + `short.blend` (4,693 frames): ch1 movie strips with per-clip COLOR_BALANCE + BRIGHT_CONTRAST + punch-in zoom, ch2 adjustment-layer global look, ch3/4 PNG & ProRes overlays (keyframed slideup/slideL/pop/drift), ch5 captions. |
| Draft / preview (P5) | 07:10Z | 07:25Z | Single-frame stills from both `.blend`s (`work/stills.py`) reviewed via `look_at_image`: 3 design fixes before any range render (stat card overlapped caption pill → moved up 190 px; end-card footer collided with CTA → re-laid out; shortform caption words leaked across sentence boundaries → 4 cards re-authored, ASR word window tightened). |
| QA gate (P6) — round 1 | 07:25Z | 08:10Z | Decoded shortform + longform measured (`work/qa.py`). Found: stat-clip stage 3 landed 5 frames before clip end → re-timed stages 5.30 / 11.88 / 15.55 s, re-rendered statclip with cached-layer renderer (`work/statfast.py`, 68 s), patched the 17 s stat window by ffmpeg overlay (`work/patch_stat.py`). |
| Final render (P7) | 07:25Z | 08:00Z | Headless CLI: `blender -b vse/long.blend -a` (41 min, 5–7 fps) + `blender -b vse/short.blend -a` (11 min). |
| QA gate (P6) — round 2 | 08:12Z | 08:30Z | **User reported the longform freezing at the start.** Added a frozen-frame detector to `work/qa.py`; confirmed longform movie strips were playing one held frame per shot (Blender 5.3 VSE quirk: `content_trim_start > 0` freezes playback; shortform, built from pre-cut clips, was fine). Fix: pre-cut all 84 long shots into `work/conform/l/*.mp4` (exact frame counts), rebuilt `long.blend` with trim start 0, re-rendered picture as **4 parallel headless shards** (`-s/-e -o … -a`, 12 min) + ffmpeg concat; also found a 2.5 s near-black stretch in the cinema insert → re-rendered that 288-frame shot from F3 0.14–4.94 s (bright countdown 6→1, `work/l39fix.py`) and patched it by overlay; combined patch re-encoded longform video once (CRF 16, audio stream-copied). Re-ran full decoded QA on both files. |
| Sound & deliver (P8) | 07:05Z | 08:35Z | `work/mix.py`: speech conform from the frame-exact cut list (HPF 75 Hz, per-clip RMS match → −19 dBFS, 10 ms edge fades), music bed looped w/ 1.5 s crossfade, speech-mask ducking (attack 25 ms / release 400 ms, −14 dB longform / −12 dB shortform), 74 + 56 CC0 SFX cues, `alimiter limit=0.72` master: **longform −14.1 LUFS / LRA 2.9 / TP −1.0 dBTP**, **shortform −14.1 LUFS / LRA 3.5 / TP −1.9 dBTP**; mux `work/finalize.py`; QA report `work/make_report.py`; sheets `work/qa_sheets.py`. |

## Tool calls & rough token/credit use

- ~140 bash/read/write calls; 29 `look_at_image` reads (contact sheets + design stills + decoded QA frames); 0 web_search / docs_lookup.
- Blender MCP socket (`127.0.0.1:9876`) not used: the skill forbids range renders through the socket; all VSE assembly + renders ran through headless `blender -b --factory-startup --python …` and `blender -b file.blend -a`.

## Failures / retries

- faster-whisper `medium` pass 1 died once after file 8 (no traceback) → re-ran files 9–10 standalone.
- `transcribe2.py` with `initial_prompt` + `hotwords` caused Whisper decoder loops on file 2 ("T3 Code Antigravity Gemini Puri Ragda" repeated) → killed and discarded.
- `faster-whisper-large-v3-turbo` (ct2) produced garbage/Gujarati-script loops for `task=translate` → rejected, deleted.
- Blender 5.3 VSE API discoveries: `color_balance` is read-only tuple → use `mod.color_balance.gain/lift/gamma`; `frame_offset_start` shifts the strip on the timeline instead of trimming source; strips have no per-strip `animation_data` → keyframes land on the scene action; `new_movie(frame_start=1)` auto-bumps a strip to another channel when channel 1 is busy → create each strip at its real timeline frame; **`content_trim_start > 0` freezes playback of that strip (held frame) → pre-cut each shot and keep trim start at 0**.
- Skia PNG export of 1001 stat-clip frames took 9 min → piped raw BGRA → ffmpeg ProRes 4444 (68 s with cached card layers).
- First audio master true peak +0.5 dBTP (inter-sample peaks) → limiter limit 0.72 + iterative gain → TP −1.0 dBTP @ −14.1 LUFS.
- First music balance made music-only sections louder than speech (M-sections −12.9 vs speech −15…−19 LUFS) → lowered bed full level by ~6 dB and re-mastered (music-only now −16…−20 LUFS like speech).
- Round-1 decoded QA found the stat clip stage 3 visible for only 5 frames → re-timed and patched (see P6 round 1).
- Round-2 QA (user feedback) found longform frozen per shot → rebuilt from pre-cut clips + 4-shard render + concat (see P6 round 2). Old `work/render/long_pic.mp4` (frozen) is superseded by `work/render/long_pic_fixed.mp4`.

## What helped / what hurt (agent's own note)

- Helped: contact sheets + vision review as the "watch the footage" step; word-level Gujarati→English translation gave clean sentence-boundary cuts; frame-exact shared `timeline.py` kept VSE picture and the numpy audio mix in lockstep; stills-before-render caught 3 overlay collisions cheaply; sharded headless renders cut the longform picture render from ~41 min to ~12 min.
- Hurt: the legacy skill's P0–P8 mechanics assume a full repository toolchain that does not exist in this isolated folder (`editit-qc`, `editit-style-check`, `editit-pack-check`, `editit-audio-check`, `qa_video.py`, `check_timeline.py`, `mix.py`/`master.py`, `assets/` manifests, subagent dispatch) — every gate was re-implemented inline; VSE has no sidechain, no animated text, no LUT modifier, so captions/graphics were pre-rendered in Skia and audio was mixed outside Blender; the first longform render silently froze whole shots because of an undocumented Blender 5.3 VSE `content_trim_start` behaviour that my initial QA (black frames + cut positions) did not catch — a frozen-frame/motion check is mandatory in the QA gate.
