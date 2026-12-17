# OpenAI — "Sound on for Sora 2"

- Source: https://www.youtube.com/watch?v=1PaoWKvcJP0 | Duration: 133.65s | Pulled: 2026-12-17 | Status: OK
- Channel: OpenAI (uploaded 2025-09-30). Format: 16:9, 720p pull.
- Method: `ffmpeg select='gt(scene,0.3)'` → 81 cuts; `select='gt(scene,0.12)'` run at 164 cuts to find missed cuts — 0.12 over-splits continuous motion (Sam-in-neon-forest, trombone, crowd), so only 8 hand-verified sub-cuts were inserted (6.30, 7.27, 13.97, 16.27, 17.07, 33.70, 123.60, 127.90) → **90 shots**. Every shot read from a labeled timestamped tile; 20 shots re-read at 960px full frame. VO from faster-whisper `small.en`; audio continuity from `silencedetect -40dB d=0.35` and `volumedetect` (mean −17.0 dB, only 3 gaps: 9.34–9.81, 13.60–13.99, 122.54–123.66).

## Shot list

| # | Timestamp | Shot type | What happens | Camera | On-screen text | Sound cue |
|---|---|---|---|---|---|---|
| 1 | 0.00–5.00 | Title card (black) | Centered 2-line white sentence holds on black | Static | "Everything you are about to see and hear" | VO Sam: "One year ago, Sora 1 redefined what was possible with moving images." (0.0–9.7) |
| 2 | 5.00–5.67 | ECU insert | Hands on black audio mixer/recorder, green LED display, white studio, camera rig bg | Static, low angle | — | VO continues; room tone/SFX bed |
| 3 | 5.67–6.30 | ECU insert | Cinema camera lens front, gloved hand wiping/checking glass | Static | — | VO continues |
| 4 | 6.30–6.53 | CU insert | Hand drops black cloth over camera lens | Static | — | VO continues |
| 5 | 6.53–6.90 | WS insert | Black flag on C-stand arm, white studio | Static | — | VO continues |
| 6 | 6.90–7.27 | MS insert | Same flag/stand, slight drift | Static | — | VO continues |
| 7 | 7.27–7.73 | Overexposed MACU | Fingers tap glowing white on-set control panel | Handheld | — | VO continues |
| 8 | 7.73–8.20 | MACU insert | Hand wipes lens with grey cloth | Handheld | — | VO continues |
| 9 | 8.20–9.53 | MCU talking head | Sam Altman, dark jacket, grey seamless, speaks to camera | Static, soft top light | — | VO Sam; brief silence 9.34–9.81 |
| 10 | 9.53–10.13 | WS talking head | Sam seated at white table, grey cyc, hands on table | Static symmetrical | — | VO Sam: "Today, we're announcing the Sora app, powered by the all-new Sora 2." (9.68–13.52) |
| 11 | 10.13–13.97 | BCU talking head | Sam tight close-up, direct address, grey bg | Slow push-in | — | VO Sam continues; silence 13.60–13.99 |
| 12 | 13.97–16.27 | WS fantasy | Bioluminescent alien forest, lone figure walks away on path, glowing mushrooms/pods, teal-magenta | Slow tracking | — | Ambience/music bed (no VO) |
| 13 | 16.27–17.07 | CU nature | Dark hanging vines/tendrils, pink glow in depth | Drift | — | Ambience/music bed |
| 14 | 17.07–17.80 | ECU macro | Purple glowing flower opens, bright stamens | Macro rack/push | — | Ambience/music bed |
| 15 | 17.80–19.23 | WS nature | Teal rainforest, vertical luminous streaks (rain/vines) | Static | — | VO Sam: "It's the most powerful imagination engine ever built." (17.92–21.44) |
| 16 | 19.23–21.83 | MCU composited | Sam (black tee) placed inside neon alien forest, wide-eyed wonder | Handheld wobble + zoom | — | VO Sam finishes |
| 17 | 21.83–22.23 | ECU FX | Black particle/dust burst on white ground | Static high speed | — | Music/SFX hit |
| 18 | 22.23–22.77 | MCU period costume | Royal guard, blue/gold tunic, black helmet + visor, profile right, grey sky | Static | — | Music/SFX bed |
| 19 | 22.77–23.40 | MACU insert | Gloved hands gripping riding crop/reins, red-gold embroidered cuff | Handheld | — | Music/SFX bed |
| 20 | 23.40–24.83 | MS action | Two guards on white horses ride across dark lunar plain | Lateral track | — | Music/SFX bed |
| 21 | 24.83–25.63 | WS sci-fi | Man in red tunic stands on Moon regolith, footprints, black sky | Wide static | — | VO Sam: "And it's packed with new features. I'll pass it to Bill for more details." (24.40–28.00) |
| 22 | 25.63–26.13 | MCU period costume | Guard in red helmet with gold crest, visor, looks down-right | Static | — | VO Sam continues |
| 23 | 26.13–27.30 | WS action | Cavalry skirmish on lunar surface, Earth on horizon, dust | Wide, fast pans | — | VO Sam continues |
| 24 | 27.30–28.27 | MS sci-fi | Sam in red military tunic on Moon, smiles to camera | Static | — | VO Sam finishes; silence ~28.0–30.0 |
| 25 | 28.27–28.83 | MACU insert | Hands play trumpet, blue bokeh background | Handheld | — | Brass/party music enters |
| 26 | 28.83–29.00 | ECU insert | Trumpet bell, blue bokeh | Handheld | — | Music bed |
| 27 | 29.00–31.30 | WS dance | Low-angle legs dancing in neon green-lit room | Low-angle handheld | — | Music bed |
| 28 | 31.30–32.47 | MS party | Masked/feathered costumed dancer, chandelier, teal bar | Handheld | — | Music bed |
| 29 | 32.47–33.70 | WS party | Grand ballroom, chandelier, candles, costumed dancers | Wide handheld | — | Music bed |
| 30 | 33.70–36.27 | MCU talking head (2nd speaker) | Man with round glasses, black suit/white shirt, candlelit table, golden party bokeh, speaks | Shallow DOF handheld | — | VO Bill: "Now every video comes with sound." (30.0–35.8, spans S27–S31) |
| 31 | 36.27–37.43 | MS party | Costumed dancer in feathered headdress/patterned outfit, chandelier, teal bar | Handheld | — | Music/diegetic party bed |
| 32 | 37.43–38.53 | ECU macro | Ice/frost crystals, grey-blue bokeh | Macro drift | — | Music bed |
| 33 | 38.53–39.03 | WS landscape | Blue-grey snow dunes, soft sun | Slow aerial/drift | — | Music bed |
| 34 | 39.03–39.37 | MACU FX | Windblown snow spray, white light | High speed | — | Music bed |
| 35 | 39.37–39.90 | ECU macro | Carbon-fibre weave edge with glowing cyan strip + ice crystals | Macro slide | — | Music bed |
| 36 | 39.90–40.50 | ECU macro | Ice-crusted curved shell/gear, sun flare, shallow DOF | Macro | — | Music bed |
| 37 | 40.50–41.30 | WS landscape | Moonlit snow field, low sun, tiny lone rider | Wide static | — | Music bed |
| 38 | 41.30–42.43 | MS action | Snowmobiler in black kit, powder spray, motion blur | Tracking | — | Engine/music bed |
| 39 | 42.43–42.70 | MCU action | Snowmobile ski/front in powder, blue tint | Low tracking | — | Engine/music bed |
| 40 | 42.70–43.23 | MS action | Rider with headlight charges over snow crest | Tracking | — | Engine/music bed |
| 41 | 43.23–43.73 | CU action | Snowmobile hood/lights in spray, bright headlights | Handheld tracking | — | Engine/music bed |
| 42 | 43.73–44.20 | WS FX | White spindrift/whiteout blur | Drift | — | Wind/music bed |
| 43 | 44.20–45.20 | MS action | Rider on snowmobile, powder roost, low sun | Tracking | — | VO Bill: "Sora 2 is also the state-of-the-art in physics IQ, and body mechanics," (45.12–49.76) |
| 44 | 45.20–47.47 | MCU selfie | Round-glasses man in black jacket with cyan piping pulls helmet off, talks to camera, snowmobile behind | Handheld selfie | — | VO Bill continues |
| 45 | 47.47–51.47 | MCU selfie | Same man closer, bright snow bokeh, keeps talking | Handheld selfie | — | VO Bill: "…marking a giant leap forward in realism." (ends 51.76) |
| 46 | 51.47–52.47 | WS sunset | Rider + walking figure silhouettes on frozen lake, low sun reflection | Wide static | — | Music bed |
| 47 | 52.47–53.90 | MS haze | Sun haze over figures on ice, warm flare | Slow drift | — | Music bed |
| 48 | 53.90–54.73 | WS sunset | Sun pillar over water/ice horizon | Static | — | Music bed |
| 49 | 54.73–55.73 | MS silhouette | Figure in black tank top silhouetted against low sun | Static | — | Music bed |
| 50 | 55.73–56.53 | MACU slow-mo | White figure-skate boots on ice, ice spray | Low tracking slow-mo | — | Skating SFX/music bed |
| 51 | 56.53–64.90 | WS slow-mo | Figure skater in blue feathered costume spins on misty frozen lake at sunrise, heavy motion blur | Tracking orbit | — | VO Sam: "And we're introducing Cameo, giving you the power to step into any world or scene" (60.0–72.0, spans S51–S54) |
| 52 | 64.90–67.50 | WS fantasy | Dragon with rider glides over sea stacks/rock arches at sunset | Wide aerial | — | VO continues; wing/music bed |
| 53 | 67.50–69.53 | WS low-angle | Figure upside-down mid-dive/breakdance on cliff edge, huge wave spray behind | Low wide | — | VO continues |
| 54 | 69.53–74.23 | MCU selfie | Man in striped shirt, suspenders, glasses smiles/walks through canyon-backdrop setting | Handheld selfie | — | VO Sam: "…and letting your friends cast you and theirs." (ends 74.1) |
| 55 | 74.23–76.20 | WS surreal | Dragon-rider on giant swan/boat-wing craft surfing a huge wave | Wide tracking | — | Music bed |
| 56 | 76.20–79.73 | WS nature | Giant turquoise wave bursts with white spray at dusk | Wide static/drift | — | Wave SFX + music swell |
| 57 | 79.73–80.93 | WS miniature | Warm workshop diorama: man in red polo bends over tiny orchestra set, foreground bokeh bulbs | Shallow DOF | — | Bed-C light music / workshop SFX |
| 58 | 80.93–82.47 | MACU miniature | Tilt-shift close of tiny wooden chairs/instruments, fingers placing piece | Shallow DOF | — | Music bed |
| 59 | 82.47–83.23 | MS miniature | Dark tiny cello player figure in lamp-lit room, strings in warm bokeh | Macro pan | — | Music bed |
| 60 | 83.23–85.40 | MCU talking head | Sam in red polo, warm workshop bokeh, speaks to camera | Shallow DOF | — | VO Sam: "On the path to AGI, the gains aren't just about productivity. It's about creating new possibilities." (83.44–89.44) |
| 61 | 85.40–86.57 | MCU | Sam wearing jeweller loupes peers over miniature orchestra, hands on set | Rack focus, shallow DOF | — | VO Sam continues |
| 62 | 86.57–87.53 | WS miniature | Pale clay orchestra figures; hand places conductor on podium | Shallow DOF | — | VO Sam continues |
| 63 | 87.53–88.50 | BCU overhead | Array of pale clay musician figurines, sepia | Overhead top-down | — | VO Sam finishes |
| 64 | 88.50–89.40 | MS miniature | Hand places dark clay conductor on podium before tiny band | Shallow DOF | — | VO Sam: "It's also about creativity and joy." (89.44–92.0) |
| 65 | 89.40–96.17 | MCU stop-motion | Bald claymation conductor in tuxedo, baton raised, animated speech/counting, orchestra bokeh | Slow push, shallow DOF | — | VO Sam + in-character VO: "One, two, three, four." (93.6–94.96) |
| 66 | 96.17–96.90 | CU stop-motion | Dark-skinned claymation trombonist plays golden trombone | Shallow DOF | — | Trombone SFX / music |
| 67 | 96.90–97.43 | MCU stop-motion | Claymation cellist, bow strokes | Shallow DOF | — | Music bed |
| 68 | 97.43–98.03 | MCU stop-motion | Claymation conductor sings/conducts | Shallow DOF | — | Music bed |
| 69 | 98.03–98.23 | ECU stop-motion | Claymation violinist face + bow | Shallow DOF | — | Music bed |
| 70 | 98.23–98.83 | MS stop-motion | Blond claymation drummer raises mallets at timpani | Shallow DOF | — | Music bed |
| 71 | 98.83–99.20 | MCU stop-motion | Drummer hits two copper timpani | Shallow DOF | — | Timpani/music |
| 72 | 99.20–99.83 | WS stadium | Night stadium packed stands, floodlights, red/blue flags | Wide, high corner | — | Crowd roar enters |
| 73 | 99.83–101.40 | WS stadium | Flooded infield for goose race, packed stands, flags | Wide, high corner | — | Crowd + PA/music bed |
| 74 | 101.40–102.63 | MS slow-mo | Jockey on racing goose #3, slalom posts, water spray, rain | Low tracking slow-mo | — | Crowd + water SFX |
| 75 | 102.63–103.13 | MS crowd | Woman singing/arms raised in stands, lights | Handheld | — | Crowd/SFX |
| 76 | 103.13–103.77 | MCU crowd | Three men screaming/cheering in rain | Handheld | — | Crowd/SFX |
| 77 | 103.77–105.70 | MS action | Jockey in blue/white silks on goose #3, yellow saddle, rain/spray | Tracking | — | Crowd + race SFX |
| 78 | 105.70–106.23 | WS stadium | Group of goose racers rounding flooded bend | High tracking | — | Crowd + race SFX |
| 79 | 106.23–107.63 | MS crowd | Rain-soaked fans at rail, man raises fist, woman shields head | Handheld | — | Crowd + rain |
| 80 | 107.63–108.67 | MCU crowd | Fans cheering behind barrier in rain | Handheld | — | Crowd + rain |
| 81 | 108.67–116.23 | MCU selfie | Sam in dark-green sweatshirt in stadium stands, selfie address, rained-on crowd/water behind | Handheld selfie, wide lens | — | VO Sam: "That's why we're launching Sora 2 inside the Sora app, allowing everyone to push the limits of their imagination and create in ways we never thought possible." (108.48–115.92) |
| 82 | 116.23–117.40 | MS action | Jockey on goose splashes toward camera, goalposts, rain | Low front tracking | — | Crowd + race SFX |
| 83 | 117.40–119.07 | MS action | Jockey #7 in helmet leans forward on goose, stands behind | Tracking | — | Crowd + race SFX |
| 84 | 119.07–120.23 | MCU action | Jockey in helmet/visor laughing/shouting in rain | Handheld close | — | Crowd + race SFX |
| 85 | 120.23–123.60 | Title card (black) | "Sora 2" white wordmark on black, holds | Static | "Sora 2" | VO Sam: "And that's why we're launching Sora 2 inside the Sora app." (119.44–121.44); audio fades to silence 122.54–123.66 |
| 86 | 123.60–126.30 | ECU insert | Hand grips car door handle at night, shallow DOF | Static macro | — | Coda: music/diegetic bed (no VO) |
| 87 | 126.30–127.13 | MCU | Person with glasses in back seat of yellow car at night, cyan light strips on glass | Static through window | — | Music/diegetic bed |
| 88 | 127.13–127.90 | MS | Yellow sports car, glowing headlight on wet night street | Pan/motion blur | — | Car/street SFX + music |
| 89 | 127.90–128.70 | MS | Yellow car rear three-quarter leaves frame on wet street | Pan | — | Car/street SFX + music |
| 90 | 128.70–133.65 | WS | Empty rain-slicked city street at night, yellow car taillights recede | Static wide | — | Music tail fades to end |

## Cut rhythm

Shots: 90 | Avg shot length: 1.49s | Shortest/longest: 0.17s (S26 trumpet bell) / 8.37s (S51 skater) | Opening shot length: 5.00s
- Longest non-card shots: S51 8.37s, S65 6.77s, S81 7.57s, S90 4.95s. Cards: S1 5.0s, S85 3.37s.
- Distribution: 8 shots ≤0.5s (all inserts/impact flashes in the first 45s and at 96–99s); 25 shots 0.5–1.0s; 20 shots 1–2s; 15 shots 2–4s; 7 shots >4s. Median ≈1.2s.
- Pacing arc: 0–10s slow (5s card + 0.2–0.7s craft inserts = staccato); 10–37s steady 0.5–2.5s; 37–69s action montage tighter (many 0.3–1s with 2–4s hero shots); 89–120s stop-motion/stadium accelerates to 0.2–0.6s micro-cuts; 120–133.6s decelerates to 3.4s title + 4.95s tail.
- Detector caveat: threshold 0.3 gave 82 shots; 0.12 gave 164 (false splits inside continuous motion shots S16, S54, S77, S81). Final 90 = 0.3 list + 8 hand-verified cuts (6.30, 7.27, 13.97, 16.27, 17.07, 33.70, 123.60, 127.90).

## Grammar observations

### Hook (first 3 shots in detail)
1. **0.00–5.00 — text-only cold open.** Pure black frame, small (~18px) white sans two-line sentence dead-center: "Everything you are about to see / and hear". Zero motion for 5s while Sam's VO line about Sora 1 plays. A 5-second black card is an extreme bet that the narration carries the hook — no logo, no product, no music sting needed.
2. **5.00–5.67 — sound-stage b-roll.** Hard cut to a cold white studio: ECU hands adjusting a black audio recorder on a cart. Reveals the "sound" promise with a prop, not a claim. 0.67s.
3. **5.67–6.30 — lens ritual.** Hard cut to a black cinema lens front, gloved hand wiping glass; next cut (6.30–6.53) drops a cloth over it. The opening four cuts (mixer → lens → cloth → flag) are all "crew preparing to shoot" inserts — the film performs "we are making a movie for you" before any person appears.

### Structure & pacing
- **Act 1 (0–37s) — the pitch, narrated by Sam.** Card → 7 crew/set inserts → Sam talking head (9.5–14.0, 3 cuts of one setup with escalating closeness: MCU→WS→BCU) → Sora-world demo (forest 14.0–17.8) → Sam inside the demo (19.2–21.8) → "features" handoff to second speaker ("I'll pass it to Bill") at 24.4 over a costume-drama-on-the-Moon vignette (22.2–28.3) → Bill's candlelit-party monologue (30.0–37.4).
- **Act 2 (37.4–79.7) — capability montage, 3 vignettes, VO carries the argument.** Ice/snowmobile + round-glasses man (37.4–51.5) = physics/realism; sunrise skater → dragon → suspenders man (51.5–74.2) = Cameo ("step into any world"); wave/swan (74.2–79.7). Each vignette ends on a real-person MCU talking to camera in that world: the human anchor is inside the generated scene.
- **Act 3 (79.7–120.2) — craft/render showcase + escalation.** Miniature-workshop bit (79.7–89.4: Sam in red polo + loupes), then 13 stop-motion claymation cuts (89.4–99.2, 0.2–0.8s each, one 6.77s conductor hero shot) → fast-cut stadium "goose racing" sketch (99.2–120.2) with Sam selfie in stands (108.7–116.2). The 6.77s conductor shot and 7.57s selfie act as ballast inside the tightest cutting.
- **Coda (120.2–133.65).** Black "Sora 2" title card (3.37s) → 5-shot night-car vignette with no VO (123.6–128.7, 0.8–2.7s) → 4.95s static empty wet street tail. Awkward-but-deliberate: title lands *before* the last skit, like a post-credits tag after the logo.
- Two-speaker structure (Sam + "Bill") breaks the single-founder monotony; the handoff is written into the VO.
- Real-shot vs generated-shot ratio: only S1–S11 (studio/Sam) and S30/S60/S61/S81 (Sam/Bill talking heads) are plainly live-action; every other shot is a distinct world (alien forest, Moon, ballroom, ice, workshop, stadium, night street). Hard cuts, almost no dissolves; zero on-screen text after S1 except the Sora 2 wordmark.

### Text & typography
- Only 2 text surfaces in 133.65s: S1 sentence and S85 "Sora 2".
- S1: white regular-weight sans (system/Inter-like), sentence case, two centered lines, ~2% of frame height, huge black margins — reads like a whisper, not a title.
- S85: "Sora 2" white semibold sans, centered, ~4% frame height, no logo mark, no tagline. Title card doubles as punctuation after the climax (goose race), not as an opener.
- No captions, no lower-thirds, no feature bullets, no legal footnotes.

### Visual style (color, lighting, DOF, motion)
- **Palette drifts per vignette, not per brand**: grey seamless + white studio (S1–11); teal/magenta bioluminescence (S12–16); cold moon greys + guard red/blue (S17–24); warm amber tungsten + teal accents in ballroom (S25–31); icy cyan/white (32–50); peach sunrise + black silhouette (46–51); emerald sea + white spray (52–56); amber tungsten miniature workshop (57–65); saturated clay reds/golds (66–71); sludgy nocturnal rain-stadium (72–84); teal-black night street with yellow car (86–90).
- **Lighting**: high-contrast, motivated sources — soft top light for Sam's grey cyc, hard low sun for silhouettes, practical bokeh bulbs foreground for the workshop, floodlight rim in the stadium. Heavy practical/backlight flare (S36, S46–49).
- **DOF**: very shallow in talking heads and miniatures (S30, S44, S57–64, S86); deep-focus wide for stadium/landscapes (S37, S56, S73, S90). Shift to shallow + macro for "texture" inserts (ice, carbon fibre, trumpet).
- **Motion**: handheld/selfie camera in every "inside the generated world" beat (S16, S44–45, S54, S81); locked-off for cards and wide landscapes; slow-mo on skater, skate blades, goose racing; whip/zoom energy in the forest rap. Real-time action for snowmobile engine shots.
- **Framing**: 16:9 cinematic; subject centered in cards; Sam occasional full-frame close-up (S11) at 10–14s — the tightest human close-up is withheld until the pitch lands.
- **Composite seam** (S16): Sam lit by studio key pasted into saturated forest with motion blur on background only.

### Sound design (what plays when)
- **VO is the backbone and is unusually sparse**: 5 blocks — 0.0–13.5 (Sam, hook+pitch), 17.9–21.4 (Sam, claim), 24.4–28.0 (Sam handoff), 30.0–35.8 (Bill, sound), 45.1–51.8 (Bill, physics), 60.0–74.1 (Sam, Cameo), 83.4–95.0 (Sam, AGI/joy + "one two three four"), 108.5–121.4 (Sam, launch line, repeated on the title card).
- **Non-verbal blocks carry the montage**: 35.8–45.1 (party→ice), 51.8–60.0 (sunrise skater/dragon), 74.1–83.4 (wave→miniature), 95.0–108.5 (claymation→stadium/crowd), 121.4–133.65 (title → coda, fading to silence 122.5–123.7 then non-silent music/SFX bed for the car vignette; tail to 133.65).
- **Silence is used as a cut marker**: two sub-0.5s dips at 9.34–9.81 and 13.60–13.99 bracket the Sam close-up; the 1.1s silence 122.54–123.66 cleanly separates title card from coda.
- **Diegetic sound per vignette** is implied/continuous: music shifts with each world (no single anthem across the film) — loudness mean −17.0 dB, peaks 0.0 dB.
- **Audio-visual sync beat**: "One, two, three, four" (93.6–94.96) is spoken over the claymation conductor's baton (S65) — VO becomes diegetic count-in; the next cuts (S66–S71) land on the orchestra SFX/timpani.
- **No on-screen text needed for the pitch** — everything is voice + worlds.

## Steal list
1. **5-second black text cold open with VO-only hook** → Flow B (product film explaining a "why"): open on a single sentence that names the promise, let narration carry 5s; also usable as Flow A cold-open title card over black before the first raw clip.
2. **"Crew preparing the shoot" insert stack (mixer → lens wipe → flag)** → Flow A/B: 4–6 fast (0.2–0.7s) real-shot texture inserts of gear/hands before first talking head; cheap, authentic, sets craft tone.
3. **Escalating-closeness triple cut on one talking head (MCU→WS→BCU over 4s)** → Flow A/B: cut the same interview 3 ways to compress a paragraph of explanation, or use to punch from exposition to emphasis.
4. **Handoff line to a second narrator ("I'll pass it to Bill")** → Flow B explainer: written handoff between 2 speakers gives permission to change vignette/scene without a transition device.
5. **Vignette-per-claim montage with human anchor inside the world** → Flow B: each claim = one world + 1 real-person talking-head placed in it; end each vignette on the anchor before hard-cutting to the next.
6. **Two-speed cutting sandwich** → Flow A/B: alternate a 6–8s uninterrupted hero shot (skater, conductor, selfie) inside 0.2–0.6s micro-cut blocks to create breathing points without slowing the reel.
7. **Title card mid-film, then post-credits coda** → Flow B launch cut: place the product wordmark on black at the emotional peak, then run one short silent-logo skit + static tail as a palette cleanser.
8. **VO line repeated verbatim over the title card (119.44–121.44)** → Flow A/B: echo the single most important sentence from the pitch over the end title; subtitle-free reinforcement.
9. **"One, two, three, four" diegetic count-in** → Flow B: turn narration into an in-scene sound cue that triggers the next cut (baton → timpani), so VO syncs to action.
10. **Per-vignette palette + lens plan, not one global grade** → Flow A: grade each segment to its scene (warm tungsten vs icy cyan vs sodium-night) while keeping one aspect/framing discipline; apply the same per-segment grade rule to shortform and longform exports.
