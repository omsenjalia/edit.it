# Brief — vlog edit (identical for all 3 cases)

Raw footage: `footage/1.mp4` … `footage/11.mp4`, in the order they were shot. This is one vlog.

Watch the footage frame by frame and edit it into a finished vlog episode.

Deliver BOTH from one edit pass, **FHD @ 60 fps**:
1. Longform 16:9 — 1920×1080, 60 fps
2. Shortform 9:16 — 1080×1920, 60 fps

Requirements:
- Open with a hook in the first 3 seconds; no dead air anywhere.
- Clean cuts on sentence boundaries; remove silences, retakes and mistakes.
- Tight pacing with varied shots; add b-roll / inserts / motion graphics where they help.
- Colour grade all footage to one consistent look.
- Burned-in captions synced to speech.
- Poppy sound effects timed to picture + music bed ducked under speech.
- Master loudness about −14 LUFS integrated, true peak ≤ −1 dBTP.
- Both outputs end cleanly (no trailing black frame, audio length == video length).
- Verify the decoded exports (ffprobe + frame/audio checks) and write the QA report.
- Log every third-party asset with its source and licence in CREDITS.md.

Outputs go in `output/`. Fill `RUNLOG.md` as you go.
