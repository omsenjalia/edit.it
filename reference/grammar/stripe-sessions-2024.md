# Stripe Sessions 2024

- Source: https://www.youtube.com/watch?v=KH0_HM6e66w | Duration: 109s | Pulled: 2026-12-16 | Status: OK (official Stripe channel upload, event/brand sizzle film)

Method: 720p mp4; scene detect ffmpeg `select='gt(scene,0.3)'` → 84 cuts → 85 shots. Frames: 4 contact sheets (1 fps, 6x5 tiles) + 15 individual frames = **19 frame reads**. Frame timestamps verified with output-seek `-ss` extracts; ±1s uncertainty in dense regions. Sound evidence: ffmpeg silencedetect + volumedetect (see Sound design).

## Shot list

| # | Timestamp | Shot type | What happens | Camera | On-screen text | Sound cue |
|---|---|---|---|---|---|---|
| 1 | 0.00–5.17 | Montage WS/MS | Cold-open montage: dark venue wide → magenta-lit audience → two speakers on stage → stage wide w/ purple screen (content changes at ~t1/t3, joins below scene threshold — hand-split from 1s frames) | mixed: locked stage + handheld crowd | — | — |
| 2 | 5.17–7.01 | Graphic | "stripe" + "SESSION" black boxes assemble on pink/orange/purple mesh gradient, type fills from grey to white | locked | stripe / SESSIONS | — |
| 3 | 7.01–9.22 | MS | Two speakers on stage (Collison brothers), red light bars behind | locked | lower third: "\| … Collison \| CEO, Stripe" | — |
| 4 | 9.22–9.72 | MCU | Closer two-shot, same speakers | locked | lower third: "\| Patrick Collison \| Cofounder and CEO, Stripe" | — |
| 5 | 9.72–10.22 | — | Rapid cut inside stage sequence (cuts <1s apart, no sampled frame) | — | — | — |
| 6 | 10.22–10.47 | — | Rapid cut inside stage sequence | — | — | — |
| 7 | 10.47–10.89 | — | Rapid cut inside stage sequence | — | — | — |
| 8 | 10.89–13.35 | WS | Street exterior, venue building with banners | static | "SESSIONS", "The internet economy conference" | — |
| 9 | 13.35–13.72 | MS | Man at entrance holding pink "stripe SESSIONS" balloon | handheld | balloon: stripe SESSIONS | — |
| 10 | 13.72–14.22 | WS | Lobby banner wall, crowd walking (frame t13) | handheld, motion blur | "The internet economy conference", "Stripe Sessions 2024" | — |
| 11 | 14.22–14.60 | MS | Attendee walking past camera, motion blur | handheld | — | — |
| 12 | 14.60–15.31 | WS | Entrance corridor, pink LED panels, gobo lights on floor (frame t15) | tracking follows crowd | "Willkommen", "Selamat Datang", multilingual welcome | — |
| 13 | 15.31–16.73 | MS | Registration desk, badge handout | handheld | "Registration" | — |
| 14 | 16.73–17.73 | WS | Stage wide, two speakers, stripe logo backdrop | locked | lower third: "\| John Collison \| Cofounder and President, Stripe" | — |
| 15 | 17.73–18.85 | WS | Same stage shot continued | locked | same lower third variant | — |
| 16 | 18.85–19.69 | WS | Venue interior, hanging "SESSIONS" signage over floor | static | SESSIONS / stripe | — |
| 17 | 19.69–20.15 | MS | Pink-lit booth interior | handheld | — | — |
| 18 | 20.15–20.85 | WS | Demo booth wall | locked | "Tap to Pay on iPhone experience" | — |
| 19 | 20.85–21.60 | CU | Product booklets/box on table, shallow DOF | locked | printed portrait graphics | — |
| 20 | 21.60–24.36 | CU | Phone-to-phone contactless tap demo | handheld | — | — |
| 21 | 24.36–26.40 | MCU | Two men talking on stage, dark bg | locked | — | — |
| 22 | 26.40–27.32 | MCU | Same pair, one gesturing | locked | — | — |
| 23 | 27.32–27.90 | MCU | Same pair, tighter | locked | — | — |
| 24 | 27.90–28.82 | MS | Speaker in green sweater on magenta stage | locked | lower third: "\| Will Gaybrick \| President, Product and Business, Stripe" | — |
| 25 | 28.82–29.45 | MS | Same speaker continued | locked | same lower third | — |
| 26 | 29.45–30.07 | WS | Stage wide, circular diagram on screen | locked | "Global Payments" | — |
| 27 | 30.07–30.91 | MS | Cafe barista at counter | handheld | — | — |
| 28 | 30.91–32.12 | CU | Pouring drink, apron | handheld | apron: stripe | — |
| 29 | 32.12–35.49 | CU | Payment close-ups: card/phone tap, phone UI demo | handheld | phone UI (unreadable detail) | — |
| 30 | 35.49–38.41 | MS | Demo wall, two attendees using phone | handheld | — | — |
| 31 | 38.41–42.21 | MS | Speaker at podium between vertical light bars, laptop | locked | — | — |
| 32 | 42.21–45.21 | CU | Audience reactions: faces, woman clapping (frame t45) | locked, shallow DOF | — | — |
| 33 | 45.21–47.01 | MS | Woman on stage beside screen | locked | screen: "Payment method A/B testing"; lower third: "\| Neetika Bansal \| Head of Payments Engineering, Stripe" | — |
| 34 | 47.01–49.26 | MCU | Same speaker, closer | locked | same lower third | — |
| 35 | 49.26–50.47 | WS | Stage wide, pink screen, speaker small in frame | locked | — | — |
| 36 | 50.47–51.43 | WS | Stage wide, dark, screen visible | locked | "AI personal Robo Advisor" | — |
| 37 | 51.43–52.09 | CU | Signage close-up | static | "Revenue and finance automation \| Billing" | — |
| 38 | 52.09–53.05 | WS | Expo floor crowd between booths | handheld | — | — |
| 39 | 53.05–54.76 | WS | Booth sign with crowd below | static | "ANTHROPIC" | — |
| 40 | 54.76–57.14 | CU | Illuminated sign | static | "AI AT WORK" | — |
| 41 | 57.14–58.48 | MS | Speaker in blazer on stage | locked | lower third: "\| Tanya Khakbaz \| Head of Product Marketing, Stripe" | — |
| 42 | 58.48–60.39 | WS | Stage wide, screen + speaker | locked | "AI personal Robo Advisor" | — |
| 43 | 60.39–62.27 | MCU | Same speaker on flat magenta bg, gesturing | locked | — | — |
| 44 | 62.27–62.81 | MCU | Same speaker continued | locked | — | — |
| 45 | 62.81–63.23 | MS | Speaker, orange stage, vertical bars | locked | lower third: "\| David Singleton \| Chief Technology Officer, Stripe" | — |
| 46 | 63.23–63.77 | WS | Stage wide orange, dashboard on screen | locked | dashboard UI | — |
| 47 | 63.77–64.06 | CU | Dashboard screen | static | dashboard UI | — |
| 48 | 64.06–64.36 | CU | Dashboard detail (rapid demo cut) | static | dashboard UI | — |
| 49 | 64.36–64.56 | CU | Rapid dashboard cut | static | dashboard UI | — |
| 50 | 64.56–64.73 | CU | Rapid dashboard cut | static | — | — |
| 51 | 64.73–64.90 | CU | Rapid dashboard cut | static | — | — |
| 52 | 64.90–65.11 | CU | Rapid dashboard cut | static | — | — |
| 53 | 65.11–65.32 | CU | Rapid dashboard cut | static | — | — |
| 54 | 65.32–65.61 | CU | Rapid dashboard cut | static | — | — |
| 55 | 65.61–67.32 | CU | Dashboard gauge counting up | static | "REQUESTS PER SECOND 434 → 507" | — |
| 56 | 67.32–68.40 | WS | Booth sign over crowd (frame t67) | static | "ANTHROPIC" | — |
| 57 | 68.40–70.36 | WS | Empty orange stage wide | static | — | — |
| 58 | 70.36–71.70 | MS | Speaker on stage, big screen behind | locked | "✳Claude"; lower third: "\| Daniela Amodei \| President and Cofounder, Anthropic" | — |
| 59 | 71.70–72.91 | MS | Same speaker continued | locked | same lower third | — |
| 60 | 72.91–74.57 | MS | Two men at demo table, gesturing | handheld | "The experience-led platform … commerce globally", "TECH EXPERIENCE" | — |
| 61 | 74.57–76.91 | MS | Demo table continued | handheld | same | — |
| 62 | 76.91–78.91 | WS | Expo demo tables, crowd | handheld | — | — |
| 63 | 78.91–79.83 | MS | Demo handshake at table | handheld | — | — |
| 64 | 79.83–81.58 | MS | Demo continued | handheld | — | — |
| 65 | 81.58–83.12 | WS | Stage wide pink, screens | locked | lower third: "\| Dave Hayne \| CTO, URBN and President, Nuuly" | — |
| 66 | 83.12–84.46 | WS | Same stage shot | locked | same lower third | — |
| 67 | 84.46–85.46 | MS | Speaker on flat pink bg | locked | lower third: "\| Kady Srinivasan \| Chief Marketing Officer, Lightspeed" | — |
| 68 | 85.46–87.05 | MCU | Same speaker, tighter | locked | same lower third | — |
| 69 | 87.05–87.38 | MS | Two men talking at expo | handheld | — | — |
| 70 | 87.38–87.67 | CU | Device on purple-lit stand | locked | — | — |
| 71 | 87.67–88.34 | CU | Hand tapping phone on stand | handheld | — | — |
| 72 | 88.34–91.17 | WS | Interview wide: two armchairs, plant, saturated blue stage (frame t91) | locked | — | — |
| 73 | 91.17–92.97 | MCU | Blond man close-up in armchair, smiling | locked | — | — |
| 74 | 92.97–94.84 | MS | Second interviewee close on blue (frame t93.5) | locked | lower third: "\| Jensen Huang \| Founder, President and CEO, NVIDIA" | — |
| 75 | 94.84–98.22 | WS→MCU | Venue wide, stage screens showing interview (t96) → stage duo close on magenta (t97; join below threshold) | locked | "stripe SESSIONS" on screens | — |
| 76 | 98.22–99.06 | WS | Pink expo room, crew/attendees | handheld | — | — |
| 77 | 99.06–99.77 | MS | People at table reviewing printed cards | handheld | — | — |
| 78 | 99.77–100.31 | CU | Lanyard/badge close-up | handheld | — | — |
| 79 | 100.31–101.18 | WS | Expo crowd, signage above | handheld | "MONUMENT", "ANTHROPIC" | — |
| 80 | 101.18–101.89 | CU | White sculpture close-up | locked | — | — |
| 81 | 101.89–102.60 | MCU | Two speakers gesturing, magenta panel + pink bars | locked | — | — |
| 82 | 102.60–103.14 | MCU | Same pair continued | locked | — | — |
| 83 | 103.14–104.77 | MCU | Same pair, tighter (frame t104.5) | locked | — | — |
| 84 | 104.77–105.56 | WS | Venue wide, magenta wash, full house | locked | — | — |
| 85 | 105.56–109.00 | Graphic | End card: "stripe SESSIONS" boxes on mesh gradient, hold, boxes wipe off to gradient | locked | stripe / SESSIONS | — |

## Cut rhythm

Shots: 85 | Avg shot length: 1.28s | Shortest/longest: 0.17s / 5.17s | Opening shot length: 5.17s
Micro-bursts: 7 cuts in 1.55s (64.06–65.61, dashboard demo), 3 cuts in 1.29s (87.05–88.34). Longest holds: opener 5.17s, end card 3.44s, interview wide 3.38s (94.84–98.22).

## Grammar observations

### Hook (first 3 shots in detail)
1. **0.00–5.17 cold montage** — no logo, no title: dark venue (t0) → magenta audience (t1) → stage two speakers (t3) → stage wide purple screen (t4). Energy before brand. Joins are dissolves below scene threshold; content clearly changes within first 5s.
2. **5.17–7.01 logo card** — brand arrives only after the room is established: two black boxes ("stripe" small, "SESSIONS" large) slide onto a pink/orange/purple mesh gradient, type fills grey→white (frame t5.5 mid-fill, t6.5 complete).
3. **7.01–9.72 first speaker + name plate** — straight into a lower-third (thin white rule, name regular, title lighter after pipe), no narration needed to say who this is.

### Structure & pacing
- Four movements: arrival b-roll (0–21.6) → product & speakers (21.6–60) → dense expo/partner montage (60–88) → interview + reprise (88–109).
- Cut every ~1.3s average; rhythm spikes to sub-0.2s during dashboard demo (64.06–65.61) and expo stingers (87.05–88.34), then breathes with 3.4s holds at interview and end card.
- Speaker lower-thirds fire roughly every 10s (t7, t16, t24, t45, t57, t62, t70, t84, t92) — humans named, never anonymous.
- Location is told by environmental type (banners, signs) instead of captions: street banner (t11), lobby wall (t13), "Revenue and finance automation" sign (t51).
- Bookend structure: mesh-gradient logo card at 5.17 and again at 105.56.

### Text & typography
- Sans-serif throughout (Stripe brand), white type on near-black boxes; all-caps "SESSIONS" (frame t6.5).
- Lower-third grammar: thin white vertical rule → name (regular weight) → " | " → title (smaller/lighter grey). Sits bottom-left, generous margin (frames t7/t8, t93.5).
- Signage type treated as cutaways: oversized black-on-white environmental words become shots in the montage (t51, t54).
- On-screen product text (dashboard, "REQUESTS PER SECOND") is shown tight enough to read but never zoomed or annotated — the UI is the message.

### Visual style (color, lighting, DOF, motion)
- Palette locked to event gels: magenta/pink dominant, orange for Singleton segment, saturated blue for the NVIDIA interview, mesh-gradient pink/orange/purple for graphics.
- Stage shots: locked-off, dark surroundings, subject lit by colored wash + vertical LED bars (t60, t104.5).
- B-roll: handheld with motion blur, shallow DOF on product/detail shots (booklets t20, lanyard t100, balloon t11).
- Interviews: solid saturated background fills frame (blue t93.5), tight two-shots and singles alternate.
- Audience cutaways shot long lens, faces isolated, magenta spill (t45).

### Sound design (what plays when — bed, hits, risers, VO/music)
- Evidence: ffmpeg `silencedetect=noise=-35dB:d=0.5` over full file → **zero silence gaps** → one continuous sound bed for all 109s.
- `volumedetect` per 10s: mean −15.0 dB (0–10s), −18.9 dB (40–50s), −14.9 dB (100–109s); overall mean −16.7 dB, max 0.0 dB → loudness-lifted head and tail, uniform body — consistent with a single music track, no dropouts at cuts.
- No readable evidence of VO/sfx placement per shot → all per-shot sound cues marked "—"; a production mix would need ears, not frames.

## Steal list
1. Cold-open 5s montage before any logo → Flow A: hook with footage first, brand card at 5s.
2. Lower-third name plate (rule + name + title, bottom-left) on every talking human → Flow A/B: identify speakers without VO.
3. Sub-second flash-cut burst (7 cuts/1.5s) on data screens as mid-film energy spike → Flow A: pacing gear-change before the final act.
4. Environmental typography as transitions (banners/signs replace caption cards) → Flow A: location & topic establishment from real frames.
5. Bookend mesh-gradient logo card (assemble in, wipe out) → Flow B: title/end card system.
6. Audience reaction close-ups every ~8–10s to break monotony → Flow A: cutaway glue between b-roll blocks.
