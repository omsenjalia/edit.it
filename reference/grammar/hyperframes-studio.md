# Introducing HyperFrames Studio — HeyGen / HyperFrames

- Source: https://www.youtube.com/watch?v=0iue8nTrGIw | Channel: HyperFrames | Uploaded: 2026-11-02 | Duration: 80.81s | Pulled: 2026-12-17 | Status: OK
- Video: 16:9, 30 fps, downloaded at 1280x720.

**Pick #1 justification:** Best uncovered AI-product launch film of 2025–2026 for this project because the product is an agent-driven video editor, exactly the category edit.it builds for. The film is a 81s cold-open narrative: live-action late-night office → Slack ping → typed prompt → generated motion-graphics film → agent edits made by drawing and commenting on the canvas → vertical auto-edit → papercraft social distribution wall → logo. One continuous self-referential story ("we made this launch film with the product"), no feature list, no UI tour voiceover. Chosen over Kling 4.5 Preview ("The City Has 45 Seconds", 72s), OpenAI "Sound on for Sora 2" and others because it is the only candidate whose structure demos agentic editing rather than generated footage alone.

## Shot list

Hard cuts detected with ffmpeg `select='gt(scene,0.3)'` at scene>0.12: hard cuts at 0.00, 2.77, 3.73, 4.03, 7.23, 10.40–10.70 (burst), 27.13, 28.10, 30.37, 31.20, 34.77, 36.90, 41.37. The film is mostly continuous motion-graphics morphs and pans, so the remaining boundaries are hand-counted from sequential 1 fps and 2 fps contact sheets decoded from frame 0 (not seeked), ±0.3s. Frame reads: 43 full frames (h01–h43) + 4 labeled 1 fps sheets + 6 2 fps sheets.

| # | Timestamp | Shot type | What happens | Camera | On-screen text | Sound cue |
|---|---|---|---|---|---|---|
| 1 | 0.00–2.73 | Live action MCU over-shoulder | Person in cap works at desk at night; left monitor shows green blob mascot, right shows green gradient art; timecode types on lower right | Slow push-in, shallow DOF | San Francisco / 11:54 PM PST | — |
| 2 | 2.73–3.73 | UI mock (lock screen) | Notification banner drops over green wallpaper; cursor clicks it | Locked UI, pointer | Tue Sep 29 11:55 PM, HeyGen, Bin Liu, we need to launch studio tomorrow | — |
| 3 | 3.73–4.03 | UI chat | Dark DM thread, Bin Liu message visible | Locked UI | View profile, Today, Bin Liu 11:55 PM, we need to launch studio tomorrow | — |
| 4 | 4.03–7.23 | UI chat → desktop dock | Reply typed "sounds good!" by Jake Moran; view morphs to macOS dock, cursor hovers HyperFrames gradient icon | UI zoom/morph | Jake Moran 11:55 PM, sounds good!, Message Bin Liu | — |
| 5 | 7.23–10.40 | UI prompt window | Dark prompt box "Start something new" on desktop; prompt types out; rainbow gradient blooms bottom-left; send arrow | Slow push-in, pointer | Start something new, Say what the video is about. Type @ to use a project or media., Let's make a launch video for HyperFrames Desktop app - introduce the studio as the video editor for agents and humans, with our launch videos onl… | — |
| 6 | 10.40–10.70 | Macro UI | White circular send button with up arrow pressed | Locked macro | ↑ | — |
| 7 | 10.70–14.30 | Motion graphics vignette | Teal mascot with round glasses slides in beside yellow "Launch Videos for Dummies" book, dust puff, waves; lightbulb pops above at ~13.3s; mascot flies up | Locked, off-white bg, spring animation | Make it move, Launch Videos FOR DUMMIES | — |
| 8 | 14.30–17.30 | Motion-graphics title card | Rounded dark card with halftone-dot edges and floating mini video tiles; "Introducing HyperFrames Studio" types on, card tilts/turns | Card wobbles and rotates, mint cursor avatar | Introducing HyperFrames Studio | — |
| 9 | 17.30–21.30 | UI screen-recording | Studio timeline builds: Scene 1–6 rows, thumbnails slide in, green Voiceover block, SFX chips, audio waveform; camera drifts to full track view | UI push/pan | Scene 1…Scene 6, Voiceover, SFX Edits, 00:00…00:06 | — |
| 10 | 21.30–24.00 | Kinetic typography | Black rounded frame on white→teal gradient; word "Introducing" types on, then "HyperFrames Studio" swaps in, tiles fill card edges | Zoom/wobble, words rearrange | Introducing, HyperFrames Studio | — |
| 11 | 24.00–24.60 | App window | Studio editor window on gradient bg: poster on canvas, right agent panel | Locked, slight scale | the video editor for agents and humans | — |
| 12 | 24.60–27.13 | Canvas poster | Canvas fills frame: white bold lowercase headline on dark halftone field of multicolor waves; floating toolbar; cursor draws mint ellipse around headline | Slow push, pointer drawing | the video editor for agents and humans | — |
| 13 | 27.13–28.13 | Macro popover | Draw-edit popover: "make this bigger" typed, buttons [1 mark] [Cancel drawing] [Send to agent], cursor clicks send | Locked macro cut | make this bigger, 1 mark, Cancel drawing, Send to agent | — |
| 14 | 28.13–30.37 | Canvas | Full poster with mint drawn ellipse and avatar cursor; ellipse vanishes; toolbar switches to comment mode; word "humans" selected | Static with cursor moves | the video editor for agents and humans, Draw your edits, Select and leave comments | — |
| 15 | 30.37–31.20 | Macro popover | Comment card zoom: chip "00:03 humans", text "make humans mint" typed, [Comment] clicked | Locked macro | 00:03, humans, make humans mint, Enter to add, Cancel, Comment | — |
| 16 | 31.20–32.60 | Canvas | Word "humans" recolors mint green; mint avatar pops beside it; Slack banner slides top right; cursor moves to it | Static, cursor | the video editor for agents and humans (humans in mint), HeyGen, Bin Liu, oh and don't forget this A-roll | — |
| 17 | 32.60–34.77 | UI chat (Slack) | DM with Bin Liu: a-roll.mp4 attachment 0:02, cursor clicks video, UI glitch-zooms | Locked → glitch zoom | Bin Liu, oh and don't forget this A-roll, a-roll.mp4, 0:02 | — |
| 18 | 34.77–36.90 | Macro prompt panel | Agent result log: "Turned 'humans' mint. / 1 files 4s / Undo"; a-roll.mp4 chip attached; prompt typed "add this A-roll into the video" | Locked macro, cursor | Turned "humans" mint., 1 files 4s, Undo, a-roll.mp4 0:02, add this A-roll into the video | — |
| 19 | 36.90–38.50 | App window | Full Studio window: preview player switches poster → a-roll clip; right chat lists turns incl. "Insert the A-roll as its own scene at 00:07"; timeline tracks fill | Locked, slight push | the video editor for agents and humans, Turned "humans" mint., add this A-roll into the video, Insert the A-roll as its own scene at 00:07, Describe a change | — |
| 20 | 38.50–41.37 | Live-action clip | Man in glasses and grey sweater talks on grassy hillside; burned-in white subtitle types on | Locked medium, shallow DOF | It needs to know how to use a 16:9 frame | — |
| 21 | 41.37–42.00 | Motion-graphics cards | A-roll card shrinks upward while "HyperFrames Studio" dark title card rises beneath it | Vertical slide/stack | HyperFrames Studio | — |
| 22 | 42.00–44.90 | Motion-graphics gallery | Wall of community project thumbnails scrolls; beige card with dark player and caption "Set the vision / Watch it become" passes through center surrounded by app screenshots | Lateral camera drift, slight tilt | Set the vision, Watch it become | — |
| 23 | 44.90–49.00 | Center-line typography | Single line of black text center-frame types, then swaps every ~0.5–0.9s across prompts | Static, text swaps | Edit my podcast episode into short clips → Add captions to my interview → Reframe my keynote for vertical → Color grade my travel footage → Add music and sound effects to my vlog | — |
| 24 | 49.00–50.40 | UI prompt pill | Prompt pill "Edit these videos for social media" with dashed file-stack icon and floating video thumbnail of the woman; send | Locked, pointer | Edit these videos for social media | — |
| 25 | 50.40–51.00 | Transition | Pill dissolves into multicolor checkerboard/halftone dot dissolve, vertical video emerges | Dissolve wipe | — | — |
| 26 | 51.00–58.10 | Vertical video + auto-editing timeline | 9:16 talking-head of woman on green wall; timeline below builds itself: recording.mp4 strip → rows Video/Graphics/B-roll/Captions → orange beat card with waveform → b-roll clips → caption chips; preview switches to street b-roll with captions; Export pill appears top right | Locked screen view, preview swaps | Video, Graphics, B-roll, Captions, recording.mp4, b-roll.mp4, beat card, banks will / almost / always approve / you for more / than you should / spend, Export | — |
| 27 | 58.10–59.20 | UI button close-up | "Export" dark pill button centered on off-white, cursor clicks | Slight push, pointer | Export | — |
| 28 | 59.20–60.40 | 3D motion transition | Export collapses into single black dot → glossy ball with soft shadow → papercraft world blurs in around it | Dot falls into scene, focus pull | — | — |
| 29 | 60.40–64.90 | Papercraft diorama (X) | Giant X logo with peg lights; wooden shelf and reactive icons (heart, bookmark, share, repost) on thin metal arms; phone in wooden cradle: upload icon → profile photo loads → name + Post button → Post pressed → profile with verified check; icons pop with beads | Camera drifts across miniature set, shallow DOF | Post, Follow, X iconography | — |
| 30 | 64.90–68.50 | Papercraft diorama (Instagram) | Pan left to gradient-striped Instagram glyph, film-camera model on perch, phone "New post" → photo posted → heart floats out, profile ring fills | Continuous lateral dolly | New post, Instagram iconography | — |
| 31 | 68.50–72.90 | Papercraft diorama (TikTok) | Pan to black TikTok note with colored edge stripes, ring light on tripod, phone "Upload video" → "Uploading…" progress → green "Posted!"; tactile peg icons | Continuous lateral dolly, slight rack focus | Upload video, Posted!, TikTok note icon | — |
| 32 | 72.90–76.40 | Papercraft diorama (YouTube) | Pan to red rounded YouTube play button studded with white pegs, film reel, phone "Upload video" → posted with checkmark, brass bell, curved rail and beads | Continuous pan, passes phone in foreground | Upload video, Posted!, YouTube play icon | — |
| 33 | 76.40–78.30 | Motion-graphics logo assemble | Camera glides past rail, bell and phone to the gradient two-triangle HyperFrames mark; "HeyGen HyperFrames" black wordmark assembles | Glide ending in locked logo | HeyGen HyperFrames | — |
| 34 | 78.30–80.81 | End card | Warm brown spotlight circle bg; stacked "HeyGen HyperFrames / Studio" black wordmark with repeated offset echo shadows of "Studio" trailing below, settles | Locked, subtle echo settle | HeyGen HyperFrames Studio | — (audio continues to 80.39s, then 0.43s silence) |

## Cut rhythm

Shots: 34 (13 hard-cut detected, 21 hand-counted transitions) | Avg shot length: 2.38s | Shortest/longest: 0.30s (#3, #6) / 7.10s (#26) | Opening shot length: 2.73s

- Cold open is linear, one hard cut every 1–3s: 2.73 / 1.00 / 0.30 / 3.20 / 3.17 / 0.30s → setup reads like a short film, not an ad.
- 10.70–41.37s is a chain of morph-linked vignettes (3.6 / 3.0 / 4.0 / 2.7 / 0.6 / 2.53 / 1.0 / 2.24 / 0.83 / 1.40 / 2.17 / 2.13 / 1.60 / 2.87s): UI shots are short (0.6–2.1s), metaphor and canvas shots longer (2.2–4.1s).
- Fast ping-pong editing inside the agent sequence: macro popover (#13, 1.0s) → canvas result (#14, 2.24s) → macro comment (#15, 0.83s) → canvas result (#16, 1.4s) → Slack (#17, 2.17s) → macro prompt (#18, 2.13s) → app window (#19, 1.6s). Zoom-in / pull-out rhythm: every agent instruction gets a macro card, every result gets the full canvas.
- 44.90–49.00s (#23, 4.1s) packs five prompt swaps in 4s → fastest text pacing in film.
- Longest hold is the payoff (#26, 7.1s): the auto-edit builds on one screen without a cut so the viewer can read the timeline filling.
- 29–32 are long tracking shots (4.5 / 3.6 / 4.4 / 3.5s) because the camera pans a physical set instead of cutting; then logo (#33, 1.9s) and end card (#34, 2.51s).

## Grammar observations

### Hook (first 3 shots in detail)
- Shot 1 (0.00–2.73s, h01–h03, lab_1 tiles t0–t2): live-action night office, over-the-shoulder of a real person in a cap. No product UI yet. Lower-right text "San Francisco" appears then "11:54 PM PST" types letter-by-letter (h03 vs h01). Establishes place, lateness, stakes in 2.7s.
- Shot 2 (2.73–3.73s, h04, lab_1 t3): hard cut to phone-style lock screen. Notification: "HeyGen / Bin Liu / we need to launch studio tomorrow". Cursor clicks banner. The "problem" is a message from the boss at 11:55 PM.
- Shot 3 (3.73–4.03s, h06, lab_1 t4, 0.30s): hard cut to dark DM thread showing same message, 11:55 PM. Fast flash to confirm channel; then shot 4 continues the thread with Jake Moran's "sounds good!" typed out.
- Product is not named until shot 4 (dock icon, ~6.5s) and first promise lands at shot 5's typed prompt (~9s).

### Structure & pacing
- Scene 1 "The ask" (0–10.4s): office → notification → DM → dock → prompt typed. Story beats from real life (Slack, dock, prompt box).
- Scene 2 "It made the film" (10.4–24.0s): push send button → mascot + "Launch Videos for Dummies" book gag → title card → timeline builds → kinetic title. This sequence is a film-within-film: the generated motion graphics appear as a chain of morphs with the mint mascot cursor present throughout.
- Scene 2 "Humans and agents edit together" (24–41.4s): canvas poster; draw ellipse → "make this bigger" → "Send to agent"; comment on word → "make humans mint" → word turns mint; Slack a-roll arrives; agent log + prompt "add this A-roll into the video"; Studio window inserts a-roll at 00:07; a-roll plays with burned-in captions.
- Scene 3 "Scale" (41.4–59.2s): stacked title card → community gallery ("Set the vision / Watch it become") → five example prompts swap → prompt pill → dot dissolve → vertical video auto-edit timeline builds itself → Export.
- Scene 4 "Publish everywhere" (59.2–80.8s): dot → papercraft world; one continuous dolly past X → Instagram → TikTok → YouTube, each showing a miniature phone moving from Upload/New post to Posted; ends on HyperFrames logo and end card.
- Only the two live-action/UI-world sequences (office, a-roll) look like filmed reality; everything after the send-button press is motion design, which signals "generated output" visually without saying it.

### Text & typography
- Typeface: modern grotesque sans (Inter/Helvetica-like) throughout UI and captions; bold lowercase headline on poster (#12), sentence-case prompt copy.
- Timecode stamp (#1): small light "San Francisco" above huge bold "11:54 PM PST".
- Prompt text is shown typing live: (#5, #13, #15, #18, #23, #24), with blinking caret. User instructions are always lowercase typed prose, never bullet features.
- Poster headline "the video editor for agents and humans" (#12, #14, #16): white bold lowercase; edited word "humans" switches to mint green (#16, 31.8s) as visible proof of the edit.
- Buttons: black pill with white label ([Send to agent], [Comment], [Export], [Post], [Follow]); secondary text buttons gray. Attachment chips with thumbnail + filename + duration ("a-roll.mp4 0:02", #18).
- End card stacked lockup: "HeyGen" small bold, "HyperFrames" large bold, "Studio" lighter weight below, gradient two-triangle mark top-right; repeated blurred echo shadows of "Studio" (#34, 78.5–80.5s).

### Visual style (color, lighting, DOF, motion)
- Cold open (#1): warm dim tungsten office, shallow DOF, dark monitor glow, cluttered desk (green glass bottle, cables) — cinematic, not sterile.
- UI world (#2–6, #13–19): dark-mode chat/prompt panels contrasted with bright green wallpaper (#2) and rainbow prism gradient desktop (#5); pointer always visible; subtle push-ins.
- Generated graphics world (#7–12, #14–16, #20–28): off-white (#F2F2EE-like) canvas, teal/mint mascot accent, black bold type, multicolor halftone wave field (#12), mint lasso, springy 2D character animation with soft shadows.
- Papercraft world (#29–33): warm beige/tan tactile set, black + pastel accents (pink/blue foil icons, orange YouTube button with white pegs, red Instagram stripes), real miniature lighting with soft shadows and shallow DOF; camera never cuts, it dollies laterally from platform to platform.
- End card (#34): warm brown radial spotlight vignette behind black logo.
- Motion signatures: overshoot springs, letter-by-letter typing, morph wipes (title card → timeline, pill → halftone dissolve → vertical video), dot → 3D ball transition (#28), cursor as character.

### Sound design (what plays when)
- Continuous music/SFX bed runs from 0.00 to 80.39s; silencedetect at −40dB finds no gap longer than 0.3s until the final 0.43s tail (80.39–80.81s silent). Mean −21.9 dB, peak −1.8 dB (volumedetect).
- No transcript or stem analysis done; per-shot cues left "—" unless measured. Typing/pop UI sounds are likely present but not verified.

## Steal list
1. Story-first cold open: 11:54 PM office + Slack "we need to launch studio tomorrow" before any product UI (#1–4) → Flow B launch-film opening; Flow A can reuse the timecode-stamp + message overlay trick on real footage.
2. Self-demonstrating film: the product makes the film you are watching (typed prompt #5 → generated scenes #7–12) → Flow B product explainers; Flow A auto-edit reveal.
3. Macro-instruction / full-canvas-result ping-pong: 1s popover card → 2s canvas result (#13→#14, #15→#16, #18→#19) → Flow B UI-demo editing.
4. Visible edit proof: word "humans" recolors mint on screen (#16, 31.8s) and Slack notification with "A-roll" triggers next step (#17) → Flow B feature demos.
5. Prompt-swap rapid typing montage: five use cases, ~0.6s each on clean off-white (#23, 45–49s) → Flow B "who it's for" section; Flow A hook text cards.
6. Auto-building timeline hold: 7.1s single screen where tracks fill themselves (#26, 51–58.1s) → Flow A showcase of auto-edit output; Flow B proof-of-work shot.
7. Physical set pan as section transition: dot → 3D ball → beige papercraft wall, one dolly across four "platforms" (#28–32) → Flow B closing act / distribution story.
8. Lowercase typed prompts + pill buttons as brand voice; end-card echo shadow lockup (#34) → Flow B UI and brand kit.
