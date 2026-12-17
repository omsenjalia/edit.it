# Apple — "iPhone 17 Pro: The most powerful iPhone ever"

- Source: https://www.youtube.com/watch?v=TNhX1uR2vO8 | Duration: 59.55s | Pulled: 2026-12-17 | Status: OK
- Channel: Apple (uploaded 2026-08-20). Format: 16:9, 720p pull.
- Method: `ffmpeg select='gt(scene,0.12)'` → 40 raw cuts, deduped (<0.08s) to 33 cuts = **34 shots** (0.3 threshold missed the zoom ladder and A19 chip). All 34 shots read from labeled timestamped tiles; 14 frames re-read at 960px. `faster-whisper small.en` returned **0 speech segments** → no VO; `silencedetect -40dB d=0.35` shows audio bed runs 0–54.47s then silence 54.47–59.55; `volumedetect` mean −17.4 dB.

## Shot list

| # | Timestamp | Shot type | What happens | Camera | On-screen text | Sound cue |
|---|---|---|---|---|---|---|
| 1 | 0.00–3.00 | ECU hero | Orange iPhone 17 Pro back fills frame, triple camera, black bg, slow turn; tiny orange title top-left | Slow drift/push | "iPhone 17" (orange, top-left) | Score/beat bed (no VO detected) |
| 2 | 3.00–4.73 | Kinetic title (black) | Huge extended bold orange-gradient type swaps: "ALL" (3.0–3.8) → "OUT" (3.8–4.73) | Static, scale/flip swap | "ALL" → "OUT" | Beat/impact bed |
| 3 | 4.73–6.70 | ECU product macro | Graphite unibody side/edge, machined ports and buttons, overlaid centered subtitle | Slow push | "Forged aluminum unibody" | Bed |
| 4 | 6.70–7.90 | MS product (black) | Graphite back shell with circular mid-plate cutout, centered flat | Static | — | Bed |
| 5 | 7.90–10.90 | CU product | Phone edge/back seam; headline appears then swaps; tiny footnote bottom center | Slow lateral drift | "3x better scratch resistance" → "Ceramic Shield 2"; footnote "Compared with previous-generation iPhone." | Bed |
| 6 | 10.90–11.73 | MS product FX | Graphite phone back in slow-mo swirling rock/glass debris | Slow push | — | Impact/whoosh bed |
| 7 | 11.73–13.40 | MS product FX | Orange phone back in suspended rock/glass shards, backlit | Slow push | — | Impact/whoosh bed |
| 8 | 13.40–14.60 | ECU product (black) | Silver etched chip plate, Apple logo + "A19 PRO", light sweep | Slow push, rack light | "A19 PRO" (etched on chip) | Bed |
| 9 | 14.60–16.43 | CU FX | White vapor clouds on dark, centered text | Drift | "Vapor-cooled performance" | Vapor/air bed |
| 10 | 16.43–18.07 | ECU internals | Graphite vapor-chamber plate, machined grid pattern, slow slide | Macro slide | — | Bed |
| 11 | 18.07–20.17 | MS diagram (black) | Battery cell thermal heatmap (blue→orange) graphic with tiny footnote bottom | Static | footnote (test disclaimer, tiny) | Bed |
| 12 | 20.17–21.90 | Title card (black) | Centered white headline fades over dark | Static | "Breakthrough battery life" | Bed |
| 13 | 21.90–24.70 | Title card (black) | Word-by-word reveal with green lightning glyph; tiny footnote | Static | "Charge ⚡ up to 50% in 20 [minutes]" | Bed / charge sting |
| 14 | 24.70–26.60 | ECU product | Triple-camera lens module, graphite, rim-lit, slow rotate | Slow orbit macro | — | Bed |
| 15 | 26.60–29.83 | Title card (black) | Centered white headline | Static | "All 48MP Fusion rear cameras" | Bed |
| 16 | 29.83–31.20 | Title card (black) | Centered white headline | Static | "8x optical-quality zoom" | Bed |
| 17 | 31.20–32.17 | WS landscape (zoom step 1) | Woman waist-deep in turquoise alpine lake, forested mountains; yellow zoom pill bottom center | Static wide | "13 MM" pill | Bed builds |
| 18 | 32.17–32.27 | WS→MS (step 2) | Same frame tighter (0.10s) | Digital zoom step | "24 MM" pill | Bed |
| 19 | 32.27–32.47 | MS (step 2 hold) | Same, tighter again | Zoom step | "24 MM" pill | Bed |
| 20 | 32.47–32.57 | MS (step 3) | Tighter (0.10s) | Zoom step | "28 MM" pill | Bed |
| 21 | 32.57–32.77 | MS (step 3 hold) | Tighter | Zoom step | "28 MM" pill | Bed |
| 22 | 32.77–32.87 | MCU (step 4) | Tighter (0.10s) | Zoom step | "35 MM" pill | Bed |
| 23 | 32.87–33.07 | MCU (step 4 hold) | Tighter | Zoom step | "35 MM" pill | Bed |
| 24 | 33.07–33.17 | MCU (step 5) | Tighter (0.10s) | Zoom step | "48 MM" pill | Bed |
| 25 | 33.17–33.37 | MCU (step 5 hold) | Shoulders/face | Zoom step | "48 MM" pill | Bed |
| 26 | 33.37–33.67 | CU face (step 6) | Face fills frame, lake bokeh | Zoom step | "100 MM" pill | Bed |
| 27 | 33.67–35.30 | ECU face (step 7) | Eyes/braids/earrings till face fills height | Zoom step + slow creep | "200 MM" pill | Bed peak |
| 28 | 35.30–37.10 | Title card (black) | Centered white headline | Static | "Center Stage front camera" | Bed |
| 29 | 37.10–40.17 | Graphic (black) | Vertical phone UI mock-up center: 3 women group selfie with yellow face-tracking brackets, camera controls; flanking words left/right | Static | "for smarter" (left) · "group selfies" (right) | Bed |
| 30 | 40.17–41.63 | Title card (black) | Centered white headline | Static | "Dual Capture video" | Bed |
| 31 | 41.63–43.90 | WS landscape + PiP | Dark mountain panorama; rounded PiP bottom-left shows man's selfie video on ridge; text center | Static | "Record yourself and the scene" | Bed |
| 32 | 43.90–45.13 | Title card (black + gradient edge) | Black frame with glowing pink-orange-blue gradient border; gradient text | Static | "Built for Apple Intelligence" | Bed |
| 33 | 45.13–50.07 | MS product (black) | Three phones float backs-out (graphite / orange / deep blue), slow push | Slow push-out | — | Bed resolves, tail |
| 34 | 50.07–59.55 | Black tail | Pure black, no visuals | Static | — | Audio to 54.47s then silence to 59.55s |

## Cut rhythm

Shots: 34 | Avg shot length: 1.75s | Shortest/longest: 0.10s (zoom-step frames 18/20/22/24) / 9.49s (black tail) | Opening shot length: 3.00s
- Functional average excluding the 9.49s black tail: 1.52s across 33 shots; longest real shot 4.94s (S33 three-phone lineup), then 3.07s (S29), 3.00s (S1), 2.93s (S15), 2.93s (S31), 2.80s (S13).
- Two blocks: **feature cards (S1–S16, S28, S30, S32)** cut slowly at 1.4–3.0s each; **zoom ladder (S17–S27)** is 11 cuts over 4.10s = avg 0.37s (2 "hold" frames per step, 0.1s flicker at each step change) — the fastest passage in the film, followed immediately by a 1.8s title card.
- Cuts: hard cuts throughout; the two product-in-debris shots (S6–S7) are hard cuts between colourways; no dissolves.
- Detector caveat: 0.3 threshold gave 24 shots (missed all zoom steps and 3 title cards); 0.12 + 0.08s dedupe gives 34.

## Grammar observations

### Hook (first 3 shots in detail)
1. **0.00–3.00 — product hero, no words spoken.** Orange iPhone 17 Pro back, black void, three lenses catching warm key; tiny orange "iPhone 17" sits top-left like a watermark. No voice, no music sting transcribed — the object is the hook.
2. **3.00–4.73 — kinetic slogan card.** Hard cut to black; "ALL" snaps in as extruded orange gradient caps (3.0–3.8), then swaps to "OUT" (3.8–4.73). Reads as a two-beat typographic punchline ("ALL OUT") — 1.73s total, two words, zero product.
3. **4.73–6.70 — first spec + first sentence in one frame.** Hard cut to a graphite unibody macro; white sans subtitle "Forged aluminum unibody" sits dead center over the product. Establishes the film's core template: one macro/beauty shot + one short factual phrase.

### Structure & pacing
- **Pure feature-ladder structure — no people, no story, no VO.** 17 feature beats in 50s: hero (3s) → slogan (1.7s) → unibody (3.2s) → scratch/Ceramic Shield (3.0s) → debris colourways (2.5s) → A19 Pro chip (1.2s) → vapor cooling (3.5s) → battery/charge (6.3s across 3 cards) → cameras (3.1s) → 48MP (3.2s) → zoom claim (1.4s) → zoom ladder (4.1s) → Center Stage card (1.8s) → group-selfie graphic (3.1s) → Dual Capture card (1.5s) → selfie+scene PiP (2.3s) → Apple Intelligence card (1.2s) → lineup (4.9s) → 9.5s black tail.
- **Alternation rule**: almost every product/feature visual is followed by a black title card carrying the phrase that names the feature (exceptions: S3 and S5 overlay text directly on product; S31 overlays on image). Cards act as the film's punctuation and make silent reading possible.
- **Two climaxes**: the zoom ladder (S17–27) is the visual peak — one continuous subject (woman in lake) stepped 13→200MM in 4.1s; S29 (group-selfie UI) and S31 (Dual Capture PiP) are the only UI/feature-demo shots, both showing the feature in a phone-UI or PiP frame rather than acting it out.
- **Ending**: no logo end card, no URL, no CTA visible — three-phone lineup (S33) → cut to black (S34) with 9.5s of nothing and sound ending at 54.47. The last thing on screen is product colourways; the tail is dead air (likely trimmed end-screen in the pull).
- Ratio: product/macro/diagram ≈ 15 shots; text-only cards ≈ 9; real-world people ≈ 1 shot (ladder, 4.1s) + 2 graphic/photo uses (S29, S31) — people exist only as camera-subject demos.

### Text & typography
- One typeface family throughout: SF-style neutral sans, medium/semibold, sentence case, tight tracking, white on black.
- **Title cards**: centered, ~2.5–3% of frame height, single line, generous margins, usually on pure black (S12, S13, S15, S16, S28, S30). Features with numbers split the numeral out in heavier weight ("All 48MP Fusion rear cameras", "8x optical-quality zoom", "3x better scratch resistance", "Ceramic Shield 2").
- **Overlay subtitles** on product (S3, S5, S9) same size/position — always horizontally centered, mid-frame, never lower-third.
- **Kinetic opener**: "ALL"/"OUT" = ultra-bold extended uppercase, orange-to-peach vertical gradient, ~8× body-size, 2-word hard swap.
- **Zoom pills**: black rounded pill, yellow condensed caps "13 MM"…"200 MM", anchored bottom-center ~8% above edge — the only coloured UI token in the film.
- **Gradient text**: "Built for Apple Intelligence" in pink→orange→purple gradient inside a soft glowing gradient frame (S32) — single deliberate break from white-on-black.
- **Footnotes**: legal fine print dead-bottom center, ~0.8% frame height, grey (S5, S11, S13).
- No product UI text besides S29 camera UI, no captions, no prices.

### Visual style (color, lighting, DOF, motion)
- **Palette**: near-total black field; product colourways are the only colour (cosmic orange, graphite, deep blue); accents: yellow zoom pills, green lightning glyph, rainbow gradient card. Shot 17–27 injects the only full-colour environment — turquoise alpine lake, forest greens, blue sky — then returns to black.
- **Lighting**: studio product lighting — hard specular sweeps along machined edges, rim-lit silhouettes, glowing chip etch, backlit debris with suspended particles; vignette-to-black on every product frame. Zero ambient/environmental light except S17–27 daylight and S31 dusk mountain.
- **DOF**: macro shallow on lenses/edges/CPU; the zoom ladder uses true-to-claim progressive framing (one camera position, step-zoomed crops), holding sharpness on the face at 200MM.
- **Motion**: slow drifts/pushes (2–5% scale changes) on product; debris shots are slow-motion particles; text cards are static (no motion graphics except word-reveal on S13); kinetic opener uses fast scale/pop swap. No handheld, no whip pans — every frame locked or motorized.
- **Framing**: product centered; symmetric compositions; 16:9.
- No live-action humans speaking, no lifestyle scenes, no hands except within product renders.

### Sound design (what plays when)
- **No speech** (`faster-whisper small.en` → 0 segments): the film is music/SFX only; every claim is read, not heard.
- Audio bed continuous 0.0–54.47s (mean −17.4 dB, peak −1.9 dB), then silence 54.47–59.55. Sound thus runs ~4.4s past the picture cut to black (S34 starts 50.07) and ends before the file does.
- Beat/SFX implied by the edit: impact/whoosh on kinetic type (S2), debris bursts (S6–S7), vapor/air on S9, rising energy into the zoom ladder (S17–27), resolve on lineup (S33). No diegetic sound from the lake scene is claimed — the bed is continuous.

## Steal list
1. **Product hero → 2-word kinetic slogan card → macro+subtitle template** → Flow B product films: open with 2–3s beauty shot, one bold kinetic word-pair, then settle into the "macro shot + centered 3-word claim" loop.
2. **Black title card after every feature visual** → Flow B: deliver each feature claim as a clean centered card on black (also works as text-only inserts for muted autoplay in Flow A edits).
3. **Zoom-ladder step-cut: one subject, N step-zoom crops, each held 1–2 frames + 0.2–1.6s with an on-frame pill label** → Flow B camera/feature demos; also Flow A: use the same ladder device to punch into raw-footage detail (label with focal/mm or scale) to prove image quality.
4. **Cumulative zoom to ECU face as climax** → Flow B/A: end a feature montage on the tightest crop (200MM) at the exact moment the narration/music peaks, then hard-cut to a black card.
5. **Footnote discipline** (tiny grey legal line dead-bottom-center whenever a number claim is on screen) → Flow A/B: keep claims legal with a consistent bottom-center micro-footnote; never mix footnote and subtitle positions.
6. **Yellow pill labels as the only UI colour** → Flow B/A: one high-contrast pill token for numeric labels/zoom scales/timestamps across the whole film; everything else monochrome.
7. **Suspended-particle slow-mo as "durability" proof** (S6–S7) → Flow B: visualize durability/strength specs with slow-motion debris + product, cut between colourways on the beat.
8. **Mock-up UI card with flanking split phrase ("for smarter | group selfies")** → Flow B software features: show the phone screen centered with the sentence broken into left/right halves — viewer reads across the device.
9. **PiP demo card ("Record yourself and the scene")** → Flow B/A: explain a two-source capture by boxing the second source as a rounded-corner PiP in the lower-left over the main landscape.
10. **End on lineup, then dead black** → Flow B: final frame = all SKUs/colourways floating; cut straight to black with no logo (use export/end-screen separately so the film's last impression is the product family).
