# Imagine building something like this without starting from scratch (template-link reel)
- Source: https://www.instagram.com/reel/Dgpy3PwgBiL/ | Account: DSLABS (@thedslabs, uploader_id 46388831974) | Duration: 20.73s (ffprobe: 20.733968) | Pulled: 2026-12-16 | Status: OK
- Metadata (yt-dlp): upload_date 20261207, likes 441, comments 1708. Caption: "Imagine building something like this without starting from scratch.\n\nWant the template link? 👀\n\nComment LINK and I'll send it to you! 🚀\n\n#AI #SaaS #AITools #BuildInPublic #WebDevelopment AIVideo"

## Transcript
No platform subtitles (`yt-dlp --write-subs --write-auto-subs` → "[info] There are no subtitles for the requested languages").
Audio transcribed with faster-whisper `medium` int8, CPU, vad_filter, initial_prompt (lang=hi, prob=0.90), run on ffmpeg-decoded 16 kHz mono wav:

```
0.0-4.0:  गुरुजी, आप बन गया लेक के इन डिस्ट्रिबॉशन के लिए विडियो ही नहीं हैं।
4.0-6.5:  प्रोडक्ट, सास, विडियो, फ्री में कैसे बना हैं?
6.5-8.0:  पहले विडियो लेक रोग।
14.1-17.6: यह फ्री में बन जाएंगा? यह motion graphics वाला? लोगो को पता लिए इस के बारे में?
17.6-20.6: तो बता ये लोगो को पर कमेंट कीजी हैं।
```
(Gap 8.0–14.1s: no speech detected — demo section. Whisper output is approximate; ground truth below is the burned-in Hinglish captions read frame-by-frame.)

Burned-in caption timeline (verbatim, from contact sheets at 0.25s grid):
```
0.5-0.9   Guru ji
1.25      Haanji
1.5-2.5   App ban gaya lekin
2.75-3.75 distribution ke liye video he nhi hai
4.0-5.25  Product SaaS video
5.5-7.25  Free mai kaise bnaye
14.0-14.5 Free mai ban jayega
14.75     Haaaa
15.0-15.5 Ye motion graphics wala
16.5-17.25 Logo ko pata he nhi hai iske bareme
17.5-18.75 Kyuki logo ko janna nhi hai
19.0-19.75 Btao logo ko
20.0      Comment ki jiye
```
(15.75–16.25 and 20.25–20.73: no caption. Laptop segment 7.5–13.9: no burned captions.)

## Shot list
Method: scene-detect `ffmpeg -vf "select='gt(scene,0.3/0.12/0.05)',showinfo"` (events: 0.10, 0.13, 0.23, 0.57, 1.63–1.93, 3.23–3.83, 4.97, 5.97, 9.87, 9.9, 11.5) + 83 frames at fps=4 with drawn timestamps, assembled into 3 contact sheets, every tile read.

| # | Timestamp | Shot type | What happens | Camera | On-screen text | Sound cue |
|---|---|---|---|---|---|---|
| 1 | 0.00–0.25 | insert close-up | Laptop screen: dark app-builder UI, phone mockup + code panel (finished product flash) | static handheld close | top pill "Product saas videos 🚀" | VO "Guru ji" begins |
| 2 | 0.25–0.50 | whip transition | Heavy motion blur as camera whips off the laptop | whip pan left | pill persists | VO continues |
| 3 | 0.50–1.63 | medium, then over-shoulder | Man in sunglasses at table turns from laptop to camera | handheld, slight drift | pill; captions "Guru ji" (0.5–0.9), "Haanji" (1.25) | two-voice dialogue: student asks, guruji answers |
| 4 | 1.63–3.23 | over-shoulder (jump cut in) | Man talking over shoulder | handheld; jump cut at 1.63 (scene 0.05–0.07) | pill; "App ban gaya lekin" | VO continues |
| 5 | 3.23–3.97 | tighter reframe (punch-in) | Same angle pushed in, talking | punch-in jump cut (events 3.23–3.83) | pill; "distribution ke liye video he nhi hai" | VO continues |
| 6 | 3.97–4.97 | front close-up | Cut to front: man faces camera, hand gesture near glasses | cut at ~3.97; handheld | pill; "Product SaaS video" | VO: product claim |
| 7 | 4.97–5.97 | profile at laptop | Cut to profile, man at laptop | cut at 4.97 (scene 0.054) | pill; "Product SaaS video"→"Free mai kaise bnaye" (5.5) | VO: "free" hook |
| 8 | 5.97–7.40 | profile (jump cut) | Man typing/looking at laptop, talking | jump cut at 5.97 (scene 0.061) | "Free mai kaise bnaye" | VO continues |
| 9 | 7.40–7.90 | whip transition | Camera pans fast off man, wall + neon blurs past to laptop | whip pan right | — | VO ends (gap starts ~8.0) |
| 10 | 7.90–13.90 | laptop insert (single camera, screen-content cuts) | Screen beats: Mira.reply product video (7.9–8.9), memoji faces + phone (8.9–9.7), "Your 100% Safe AI" title (9.7–11.4), WhatsApp/Instagram notification cards stacking (11.4–13.9) | handheld, slow drift around screen | screen text: "Mira.reply", "Your 100% Safe AI", "Whatsapp / 12 messages unread", "Instagram / 25 messages unread" | no speech detected (8.0–14.1) |
| 11 | 13.90–14.10 | whip transition | Camera whips back from laptop to man | whip pan left | — | VO resumes ~14.1 |
| 12 | 14.10–20.73 | over-shoulder continuous (no cuts) | Man talks, adjusts sunglasses (16.75–17.25), laughs (18.0–18.5), ends smiling at camera | handheld, continuous; no scene event >0.05 after 11.5 | captions: "Free mai ban jayega", "Haaaa", "Ye motion graphics wala", (15.75–16.25 none), "Logo ko pata he nhi hai iske bareme", "Kyuki logo ko janna nhi hai", "Btao logo ko", "Comment ki jiye", (20.25+ none) | VO: claim → CTA ("comment kijiye") |

## Cut rhythm
Shots: 13 (incl. 3 whip-pan transitions) | Avg shot length: 1.6s (20.73/13) | Shortest: 0.25s (shot 1) | Longest: 6.6s (shot 12) | Opening shot length: 0.25s
- Scene events >0.3: only 0.10 (0.65 score). Everything else is subtle: jump cuts score 0.05–0.07 (handheld noise floor), screen-content cuts at 9.87 (0.21) and 11.5.
- Real edit grammar: 0.25s flash → whip → 4 quick man cuts (1.6, 3.2, 4.0, 5.0, 6.0 ≈ every 1.0–1.6s) → whip → 6.0s demo insert (internal screen cuts at ~8.9, 9.7, 11.4) → whip → 6.6s uncut closing talk.
- Pacing curve: fast (0–7.4) → slow proof (7.4–13.9) → steady close (14.1–20.7).

## Grammar observations
### Hook (first 3 shots in detail)
1. Shot 1 (0.00–0.25): hard flash of the FINISHED artifact — a laptop running an app-builder UI with phone mockup — before any face. 0.25s only; pattern interrupt + "what is that" curiosity.
2. Shot 2 (0.25–0.50): whip blur, no dead frames; the camera move itself is the cut.
3. Shot 3 (0.50–1.63): lands on the speaker mid-dialogue with caption "Guru ji" at 0.5s — a question format ("guruji, app ban gaya lekin...") that only resolves at 4.0s ("Product SaaS video"). Top pill "Product saas videos 🚀" states the topic without spending a spoken word. Captions start before 1s — text hook parallel to audio hook.

### Structure & pacing
- 3-act in 20.7s: QUESTION (0–4s: "app is built but no video for distribution") → CLAIM (4–7.4s: "Product SaaS video… free mai ban jayega") → PROOF (7.4–13.9s: filming the actual template playing: Mira.reply brand video, "Your 100% Safe AI", fake notification cards) → RESTATE + CTA (14.1–20.7s: "logo ko pata he nhi hai… Btao logo ko / Comment ki jiye").
- Demo is filmed off a physical laptop screen (bezel, keyboard, hand visible) — not a clean screen recording. Hand + angle = proof it's real.
- VO gap exactly across the demo (8.0–14.1): picture carries 6s alone.
- Closing shot never cuts: 6.6s continuous hold builds sincerity before the ask.

### Text & typography
- Burned-in captions: white, bold, italic, sans, centered lower-third, 1–2 lines, Hinglish romanized, switch every ~0.5–1.2s (word-group pace). Caption present for ~80% of runtime, absent only 15.75–16.25 and after 20.25.
- Topic pill: black rounded rectangle, white text + emoji ("Product saas videos 🚀"), top-center, persistent 0.0–~7.4s, removed for demo and close — label used only while context is being set.
- CTA exists in 3 channels at once: spoken ("comment kijiye"), caption ("Comment ki jiye"), post caption ("Comment LINK").

### Visual style
- 9:16 vertical (source up to 1440x2560), single location: cafe with neon script sign "Brewing Stories" on dark blue wall — strong repeatable backdrop.
- One talent, sunglasses + green tee; three camera stations: over-shoulder, front close, profile-at-laptop. All handheld, slight drift; edits are jump cuts/punch-ins inside the same setup, not multi-cam.
- Whip-pan transitions (3) replace hard cuts at act boundaries — motion carries the viewer between man and screen.

### Sound design (music structure, SFX hits, VO)
- Hindi two-voice dialogue VO (student + "guruji"), faster-whisper lang=hi p=0.90; speech at 0–8.0 and 14.1–20.6, silence of speech 8.0–14.1.
- Music/SFX presence not verified (no listening pass in this extraction) — treat as unverified.

## Steal list
1. Artifact-first flash: open 0.25s on the finished product, then whip to the speaker → Flow A hook (first frame of raw footage = best result frame) and Flow B opening.
2. Whip-pan instead of hard cut at act boundaries (3× here) → Flow A transitions between b-roll and talking head; Flow B scene changes.
3. Topic pill pinned top-center only during setup phase, removed after context set → Flow B product videos.
4. Filmed-off-screen demo (bezel + hand visible) over clean screen capture → Flow B proof shots.
5. Question hook that resolves at 4s ("app ban gaya lekin…" → "Product SaaS video") → Flow A retention structure; Flow B problem→claim.
6. Triple-stacked CTA: spoken + burned caption + post caption all say "comment" → Flow A/B ending.
7. Caption pace: new word-group every 0.5–1.2s, bold italic white lower-third → Flow A shortform caption spec.
8. VO gap over the demo: stop talking, let product motion run 6s → Flow B demo pacing.
