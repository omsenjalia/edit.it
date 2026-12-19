# Testing harness — 3-way vlog edit experiment

Compares three skill generations on the same raw footage (11 ordered vlog clips `1.mp4`–`11.mp4`).

| Case | Folder | Skill under test | Base |
|---|---|---|---|
| 1 | `1-legacy/` | `video-edit-blender` (verbatim snapshot) | repo skill @ `eb44587` |
| 2 | `2-cinetic-v3/` | `cinetic-studio` (upstream v3, unmodified) | Leonxlnx/cinetic @ `ba59853` (MIT) |
| 3 | `3-absorbed/` | `editit-studio` v1 (our skill + cinetic absorbed) | this repo + vendored cinetic v3 |
| 4 | `4-absorbed-v2/` | `editit-studio` v2 (rebuilt) | Cinetic craft base + shipped `editit_*` tools + mandatory motion-graphics layer |

## Ground rules

1. **Same input, same brief.** Footage identical in every case's `footage/`. The brief is `BRIEF.md`.
2. **Isolation.** A case run reads only its own folder + `../BRIEF.md`. No peeking at other cases, repo MEMORY.md, or shared scratch.
3. **Own skill only.** Case 1 loads only `video-edit-blender`; case 2 only `cinetic-studio`; case 3 only `editit-studio`.
4. **Fresh session per case**, same model/harness, no carry-over between runs.
5. **Everything lands in the case's `output/`** — final videos + `QA_REPORT.md` + `CREDITS.md`; fill `RUNLOG.md` during the run.
6. **Neutral scoring.** After all three finish, score every export with the same tool:
   `python 2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/review.py <file> --web`
   plus the human rubric below.

## Deliverables expected from every case

- `output/<name>_16x9.mp4` — longform **1920×1080 @ 60 fps** (from the same edit pass as 9:16)
- `output/<name>_9x16.mp4` — shortform **1080×1920 @ 60 fps**
- `output/QA_REPORT.md` — verified against the actual decoded exports
- `output/CREDITS.md` — music / SFX / asset sources + licences
- `RUNLOG.md` — time, steps, failures

## Scoring rubric (0–5 each, filled after all runs)

| # | Dimension | What good looks like |
|---|---|---|
| 1 | Hook / first 2 s | visible change or claim specific to the footage, no dead air |
| 2 | Story & structure | connected flow across all 11 clips; clear beginning/middle/end |
| 3 | Pace & rhythm | new beat every 0.8–2.2 s; no dead holds; escalation |
| 4 | Cutting & continuity | clean cuts, no frozen heads, no black frames, no mid-word cuts |
| 5 | Motion / graphics | captions, graphics, kinetic type where they add value; one visual world |
| 6 | Audio | SFX sync, ducking, −14 LUFS / ≤ −1 dBTP, music fits and ends cleanly |
| 7 | Colour & framing | consistent grade, correct aspect framing (9:16 face-safe), legible captions |
| 8 | Technical QA | direct ffprobe/decode verification passes; no stale metadata claims |
| 9 | Rebuildability & credits | editable project + sources + licences recorded |

Secondary measures: wall-clock time, total tokens/cost, tool-call count, QA-loop count.

## Results

| Dimension | 1 · legacy | 2 · cinetic-v3 | 3 · absorbed |
|---|---|---|---|
| 1 Hook | | | |
| 2 Story | | | |
| 3 Pace | | | |
| 4 Cutting | | | |
| 5 Motion | | | |
| 6 Audio | | | |
| 7 Colour | | | |
| 8 QA | | | |
| 9 Rebuild | | | |
| **Total /45** | | | |
| Wall-clock | | | |
| Tokens / cost | | | |

## How to run

Three fresh FreePi sessions, one per case folder (they cannot be spawned from inside another session). Run them **one at a time** so CPU/disk contention doesn't distort wall-clock or render quality.

Terminal 1:
```sh
cd "C:/Users/Om Senjalia/Desktop/edit.it/testing/1-legacy" && npx free-pi-cli@latest
```
Terminal 2:
```sh
cd "C:/Users/Om Senjalia/Desktop/edit.it/testing/2-cinetic-v3" && npx free-pi-cli@latest
```
Terminal 3:
```sh
cd "C:/Users/Om Senjalia/Desktop/edit.it/testing/3-absorbed" && npx free-pi-cli@latest
```
Terminal 4 (v2, after the first three finish):
```sh
cd "C:/Users/Om Senjalia/Desktop/edit.it/testing/4-absorbed-v2" && npx free-pi-cli@latest
```

Paste the same prompt from `RUN_PROMPT.md` into each. Accept the project-trust
prompt (each case's `.pi/mcp.json` disables the parent repo's graphify server).
Blender GUI must stay open (MCP socket `127.0.0.1:9876`) for cases 1 and 3.

Log each session here when done:

| Case | Session finished | Notes |
|---|---|---|
| 1-legacy | | |
| 2-cinetic-v3 | | |
| 3-absorbed | | |
| 4-absorbed-v2 | | |

## First 3-way results (user verdict after ~3 h, before scoring)

- **cinetic-v3** — best overall feel and look; storytelling better; **best shorts**.
- **1-legacy** — close longform; **best motion graphics in some places** (the one clear win); captions not a win; slight twitching (conform/VSE artefact, QA-fixable); only longform finished at inspection.
- **3-absorbed (v1)** — worst; visuals weak, agent abandoned the engine, QA numbers all green yet craft missing.
- **4-absorbed-v2** — rebuilt from that evidence: Cinetic craft is the base, legacy's motion graphics bar is mandatory, Gujarati ASR defaults, tool names now shipped and tested. Pending run.
