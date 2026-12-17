# Vercel — Ship 2024 conference film

- Source: https://www.youtube.com/watch?v=PHvw0IP7dEU (Vercel, official channel, uploaded 2024-02-27) | Duration: 35.89s (16:9, 60fps; downloaded 720p60, 1080p60 available) | Pulled: 2026-12-17 | Status: OK — 86 frame reads (48 sampled every 0.75s + 38 targeted boundary frames), audio measured per 0.25s.
- Detection note: hard-cut detector at `scene>0.3` found only 6 cuts (continuous motion-graphics film); re-run at 0.03 gave the 7 true hard cuts (6.100, 8.333, 11.000, 12.333, 14.967, 16.267, 19.917). Remaining boundaries (1.12, 3.02, 24.40, 28.40) are morphs/fades located by hand from frames. Shot count = 12, hand-counted.

## Shot list

| # | Timestamp | Shot type | What happens | Camera | On-screen text | Sound cue |
|---|---|---|---|---|---|---|
| 1 | 0.00–1.12 | Motion graphic (particles) | Black frame, small white dot cluster center (0.00) erupts into full-frame particle vortex; dense arcs curl around a forming triangle (0.75, 1.0) | virtual, slow drift | — | quiet in, RMS −18 → −26 dB |
| 2 | 1.12–3.02 | Motion graphic / logo | Particle swirl collapses onto triangle; white triangle becomes solid while dust flies outward (1.5); clean white Vercel triangle alone on black (2.25, 2.7) | static hold | — (Vercel triangle mark) | hit at 2.50 (−13.4 dB), decays to −20 by 3.5 |
| 3 | 3.02–6.10 | Kinetic type → UI reveal | Giant flared white "Ship" letters build piece by piece left→right (3.2 "S/|", 3.45 "Shi", 3.75 full); "MAY 23, 2024 / NEW YORK" + paragraph fade in (4.3); camera pulls back to full black website page: nav bar, hanging "Get Tickets / In-person / Virtual" card, "ALREADY REGISTERED? LOG IN", and dust erosion chewing the "S" (5.0–5.9) | pull-back (wordmark crop → full page), static after | "Ship"; "MAY 23, 2024 / NEW YORK"; nav "MAY 23 2024, NEW YORK · Vercel Ship · LOG IN · GET TICKETS →"; "Get Tickets / In-person / Virtual"; "ALREADY REGISTERED? LOG IN"; description paragraph "THE GLOBAL CONFERENCE HIGHLIGHTING FRONTEND CLOUD ADVANCEMENTS. CONNECT WITH THE ECOSYSTEM BUILDING THE WEB'S BEST PRODUCTS CENTERED ON SCALE, RELIABILITY, AND SPEED." | bed −14 → −28 dB; small tick at 5.25 (−18.8) as button lights |
| 4 | 6.10–8.33 | Macro typography (screen-hack) | Hard cut. Rolled/tilted close-up of giant letterforms on black with fine halftone grain and shallow DOF; particle burst erupts out of the "S" and a white macOS-style cursor arrow hovers/drifts (6.75, 7.5, 8.25) | rolled ~15°, slow pan right, shallow DOF | cropped "Ship" letterforms + cursor | dip to quietest point 7.00 (−33.1), re-entry 7.25 (−19.1) |
| 5 | 8.33–11.00 | Tilted "card deck" (speaker reveal) | Hard cut. Dark rectangular speaker cards in 3D perspective, each with dithered halftone portrait and mono name; arrow cursor travels across them, cards slide diagonally (9.00 "LEE ROBINSON" + second face, 9.75 "GUILLERMO RAUCH", 10.50 next card entering) | rolled ~20°, diagonal slide, shallow DOF | "LEE ROBINSON", "GUILLERMO RAUCH" + cursor | bed thins to −32 dB (9.25–9.75), lifts from 10.0 to −23 dB |
| 6 | 11.00–12.33 | Macro abstract typography | Hard cut. Ultra-close tilted dark panel: giant glyph fragments (a "2", a bold "C"/quote mark) plus blurred micro-text rows and rotated all-caps block; cursor present (11.0, 11.5) | rolled ~15°, slight drift, heavy DOF blur | "…2", "C"-glyph, rotated small caps "LUNCH AND … INCLUDED, PLUS AN EXCLUSIVE AFTER PARTY" | music body hits: −16.2 → −10.4 dB at 11.25 |
| 7 | 12.33–14.97 | Macro UI button | Hard cut. Rolled macro of the white "Get Tickets" pill; black text, halftone dot texture, particle cloud eating/sitting inside the button (12.75 right edge, 13.5 bottom-right, 14.25 between "T" and "k"), cursor tip | rolled ~10°, slow push-in | "Get Tickets" + cursor | plateau −16 → −10.3 dB accent at 13.25 |
| 8 | 14.97–16.27 | Macro perspective cards (countdown) | Hard cut. White number cards in deep perspective on black; "08" with "Seconds" label on adjacent card (15.0) flips/steps to "07" (15.75, 16.0); moiré/screen-line texture | rolled ~30°, cards slide diagonal, shallow DOF | "08" → "07", label "Seconds", partial "13" on neighbour card | plateau, accent at 15.50 (−12.2) |
| 9 | 16.27–19.92 | Macro logo lockup | Hard cut. Rolled macro of tilted "Vercel Ship (24)" lockup with left-pointing triangle mark; stream of white particles spills from the triangle edge and drifts left past the text, cursor arrow follows it (16.5–19.9) | rolled ~20°, slow drift, shallow DOF | "◀ Vercel Ship [24]" + cursor | steady plateau −14 to −16 dB; brief dip 19.50 (−18.5) |
| 10 | 19.92–24.40 | Pure type card (black) | Hard cut to black. Monospace white "23 MAY 2024" fades up from near-black (20.0 dim → 20.5 grey → 21.0 white); second line "NEW YORK CITY" fades up below it (21.0 partial → 22.0 white); both hold bright to 23.25, dim to grey by 24.0, gone by 24.3 | locked static | "23 MAY 2024" / "NEW YORK CITY" | loudest sustained bed begins 19.75–20.0 (−12.2 → −11.3 dB) |
| 11 | 24.40–28.40 | Pure type card (black) | Cut through black gap (24.35 black, 24.4 black). Monospace "VERCEL.COM/SHIP" fades up (24.6 grey → 25.5–27.0 white), holds, dims by 27.75 | locked static | "VERCEL.COM/SHIP" | bed at max, peak −9.5 dB at 28.00, then falling (−15.3 at 28.50) |
| 12 | 28.40–35.89 | Logo card → particle dissolve (end) | Cut to black. "Vercel Ship [24]" wordmark+rounded-box logo fades up from black (28.5 faint → 30.0 → 31.5 full white); hold ~0.4s; at ~31.9 dust starts eating "V" and sweeps left→right: "Verc" gone by 34.0, only "el Ship [24]" solid; by 35.2 just trailing dust + box "24" outline; black by ~35.5 | locked static | "Vercel Ship [24]" | 8s fade-out: −20.7 dB at 29.0 → −40 at 31.75 → −55 at 34.25 → −72.6 at 35.75 |

## Cut rhythm

Shots: 12 | Avg shot length: 2.99s | Shortest/longest: 1.12s / 7.49s | Opening shot length: 1.12s

- First third is fast and graphic: 1.12, 1.90, 3.08, 2.23s.
- Middle is a tight run of 5 macro shots: 2.67, 1.33, 2.63, 1.30, 3.65s (avg 2.32s). Shortest shot is the countdown flip (1.30s); longest of the montage is the lockup+particles (3.65s).
- Last third is 3 static black type cards of 4.48, 4.00, 7.49s — deliberately slow tail, one idea per card.
- Every cut in 6.10–19.92 is a hard cut (scene score 0.37–0.70); every other transition is a fade/morph (no cut) except the 24.4 black gap that separates the two type cards.

## Grammar observations

### Hook (first 3 shots in detail)

- **0.00–1.12 — Cold open on particles, not a product.** Frame 0 is pure black with a thumb-sized cluster of white dots center-screen. Within 0.75s the dots explode into a full-frame swirling vortex with arcs bending around an invisible center. No logo, no text, no music hit yet (RMS is quiet: −18 → −26 dB). The hook is pure visual motion + silence-before-hit.
- **1.12–3.02 — Logo built from the motion.** At 1.12 the vortex collapses onto a triangle silhouette; by 1.5 the triangle is solid white while a cloud of dust is flung outward; by 2.25 only the clean white Vercel triangle sits centered on black. The beat's biggest early hit lands at 2.50 (−13.4 dB) on the exact moment the mark resolves. First brand impression is the logo, with zero words, in under 3 seconds.
- **3.02–6.10 — Logo becomes giant type, type becomes the actual product page.** Letters aren't typed on; they are assembled like blocks — "S" arc and an "|" first (3.2), "Shi" (3.45), full "Ship" with dot (3.75–4.1). Small meta text "MAY 23, 2024 / NEW YORK" and a 4-line mono paragraph fade in around the wordmark (4.3). Then the camera reveals that this giant wordmark *is* the hero of a real black website page: nav bar condenses at top, a white "Get Tickets / In-person / Virtual" button card appears bottom-left, and the "S" begins eroding into animated dust (5.0–5.9). Product (the event site) is shown as a living object within 5 seconds; CTA is visible at 5.0 and bright by 5.6.

### Structure & pacing

- 5-act shape in 36s: **Particles → Logo (0–3.0) | Giant type → live page (3.0–6.1) | Macro montage of page details w/ cursor (6.1–19.9) | Two black card facts: date/city, URL (19.9–28.4) | Logo write-on and particle write-off (28.4–35.9)**.
- The macro montage (13.8s, 6 shots, avg 2.3s) is all close-up crops of the same page world: letters, speaker cards, "Get Tickets" button, countdown cards, logo lockup. It reads as "zooming around the website" without ever showing a conventional screen recording. Same visual system (black, white, halftone grain, cursor, streaming dust) ties all 6 shots together.
- Pacing accelerates then decelerates: 3 graphic shots in first 6s → 6 short shots in next 14s → 3 long static cards for the final 15s. The last 7.5s is a single logo card with a slow dissolve. This "fast show, slow tell" order is key: features/spectacle first, logistics (date, city, URL) after the audience is hooked, logo last.
- The cursor arrow appears in 6 of 7 montage shots (shots 4,5,6,7,9) as a recurring character — it implies "you exploring the site".
- The particle "dust" motif links every act: particles form the opening logo, dust erodes the page's "S" (5.0–5.9), particles burst in the macro letters (6.7), stream from the triangle (16.5–19.9), and dissolve the end logo (31.9–35.2).

### Text & typography

- Three type registers, all on pure black:
  1. **Giant display grotesque** (flared/rounded terminals): "Ship" fills 70% of frame width in shot 3; its letter blocks animate in individually (letter-by-letter build, 3.2–3.75). Micro-caps mono "MAY 23, 2024 / NEW YORK" tucked at the top-right of the "p".
  2. **Monospace all-caps** for all metadata: nav items, body paragraph, card names ("LEE ROBINSON"), "Seconds" labels, URL, dates. Terminal/developer-coded feel.
  3. **Sentence-case UI sans** for the "Get Tickets" button text only.
- End cards reduce to one pure-mono line per card, centered: "23 MAY 2024" → "+ NEW YORK CITY" → "VERCEL.COM/SHIP". No punctuation decoration, no emoji, no arrows except the nav pill "GET TICKETS →".
- Copy hierarchy on the page: giant "Ship" (brand promise) > button "Get Tickets / In-person / Virtual" > date/place > mono description paragraph. Everything in caps except button label.
- Text reveal style: opacity ramps from near-black to white over ~1.5s (20.0 faint → 21.0 white), not typewriter, not slide.

### Visual style (color, lighting, DOF, motion)

- **Palette: pure monochrome.** Black #000 background, white type, mid-greys from anti-aliased dust. One faint warm-pink cast on large white surfaces in macro shots (LCD sub-pixel/moiré feel). No brand color anywhere — the conference identity is black/white only.
- **Moiré/halftone grain** on all macro shots: white surfaces show fine RGB dot-matrix texture and screen lines (visible on "Get Tickets" button and countdown cards), mimicking filmed pixels/screen.
- **Consistent optical treatment in the montage:** everything is macro, tilted 10–30° off-axis, with shallow depth of field (foreground/background letters blurred), soft vignette, and slight grain. This is the "filmed screen" look, not clean vector.
- **Particle system** is the only motion language: white 2–4px dots, dense at edges of letters, thinning into trails. Used to build (0–1.5), erode (5.0–5.9, 12.4–14.5), burst (6.7), stream (16.5–19.9) and exit (31.9–35.2).
- **Cursor motif:** classic white macOS arrow with soft shadow appears in macro shots only, at small scale (~2% frame height), suggesting a live site being explored.
- **3D elements:** speaker cards, countdown number cards and logo lockup treated as physical objects — tilted, sliding diagonally, with perspective foreshortening.
- No people filmed live; only halftone-dithered headshots on speaker cards.

### Sound design (what plays when)

- Measured RMS (0.25s windows) shows one continuous music bed plus designed accents; no speech-like dynamics observed (intro and tail are pure level ramps). Values are RMS dBFS:
  - 0.00–2.25: quiet intro −18 → −26 dB under particles (sound of swirl/rise).
  - 2.50: main early **hit** lands with logo resolve (−13.4 dB), decays to −28 by 4.5.
  - 5.25: small **tick** (−18.8 dB) as the Get Tickets button lights up in shot 3.
  - 7.00: **dramatic dip** to −33.1 dB inside shot 4, then re-entry at 7.25 (−19.1) — classic "suck-out before the groove".
  - 8.33–10.75: bed thins to −32 dB over speaker cards, begins rising at 10.0 (riser into drop).
  - 11.00–11.25: **drop** — body of track enters, jump −16.2 → −10.4 dB on the cut to shot 6; plateau −10 to −16 dB with accents at 13.25 (−10.3) and 15.50 (−12.2) hitting on cut to "Get Tickets" and countdown flip.
  - 16.27–19.5: steady groove −14 to −16 dB under lockup shot.
  - 19.75–28.25: loudest sustained section (−9.5 to −13.7 dB) sits under the two plain text cards (date/URL); max peak −9.5 dB at 28.00 just before the last card.
  - 28.50–35.75: **single 8s exponential fade** (−15.3 → −20.7 → −40 → −55 → −72.6 dB) running under logo fade-in + particle dissolve; the film ends in near-silence, no button/sting at end.

## Steal list

1. **Particles build → erode → dismiss the logo (and any product render)** — open on white particle vortex collapsing into the mark, reuse same particle system to eat letters at transitions and to disintegrate the end card. → Flow B (product launch/explainer: generate hook + end card in Blender with particle-dissolve transitions); also Flow A openers for brand edits.
2. **Giant wordmark becomes the real product page** — assemble 3-letter brand name letter-block by letter-block on black, then pull back to reveal the wordmark IS the hero of a working UI with nav + CTA card. → Flow B (SaaS/product launch structure: title-type → live UI reveal in one move).
3. **"Filmed screen" macro montage with cursor + halftone + shallow DOF** — instead of full-page screen recordings, cut between 6 tilted, rolled macro crops of page details (button, cards, numbers, lockup), each with halftone dot grain and one floating cursor arrow. → Flow B (product feature tour); Flow A (b-roll/insert pass over any UI or text footage).
4. **Fast show, slow tell** — deliver the entire visual spectacle in the first 20s (10 cuts) then drop to 3 static black cards (date/place, URL, logo) for the final 16s. Under those calm cards keep the music at its loudest. → Flow B endings; Flow A longform pacing (visual variety early, calm CTA close).
5. **Type-only end cards, opacity ramp not typewriter** — one monospace uppercase line per card, fades up from black over ~1.5s, holds, fades down; second line arrives ~1s after first. → Flow B CTA cards (URL/date) for VSE text strips.
6. **Music edit to picture: quiet intro, hit on logo, suck-out dip, drop on cut, plateau under info cards, 8s exponential fade under the final dissolve** — build the edit so the loudest bed carries the plainest image, and the last card lives inside a long fade to silence. → both flows (sound design pass: hit-marker on logo, dip before montage, fade tail aligned to logo dissolve).
