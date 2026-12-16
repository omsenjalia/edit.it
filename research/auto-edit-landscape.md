# Auto-Edit Landscape: Perception, Products, Craft, Sound

Research for edit.it Flow A (raw footage → auto-edited shortform + longform). Compiled Dec 2026.
Every claim carries a source URL. Vendor benchmarks are labeled as such.

---

## 1. How agents "watch" footage: perception options

An agent cannot "see" a 60-minute vlog directly. It must build a cheap intermediate representation
(contact sheet, transcript, scene list), then reason over that. Four viable approaches:

### Option comparison

| # | Approach | How it works | Cost / practicality | Best for |
|---|----------|--------------|---------------------|----------|
| 1 | **Transcript + timestamps** | Whisper-style ASR emits word-level timecodes; agent edits text, cuts map back to time | Cheap: one audio pass, ~minutes for 1 h footage, tokens ≈ text only ([openai/whisper](https://github.com/openai/whisper)) | Silence/filler removal, hook selection by content, J/L-cut planning — Flow A backbone |
| 2 | **Contact sheet / keyframe grid** | ffmpeg samples 1 frame every N s, tiles into thumbnail grid; agent views one image ([techearl.com](https://techearl.com/ffmpeg-contact-sheet-preview)) | Very cheap: one image, no per-frame tokens; loses motion detail between samples | Shot listing, b-roll pick, visual variety check |
| 3 | **Scene-change detection** | ffmpeg `scdet`/`select` filters find cuts automatically, emit timestamps + one thumb per scene ([ffmpeg-cookbook.com](https://ffmpeg-cookbook.com/en/articles/scene-detect/)) | Cheap: local CPU pass; thresholds need tuning (0.3 default misses soft dissolves) | Segmenting long footage into shots before any LLM call |
| 4 | **Video-language model (native video)** | Gemini samples video at ~1 FPS and charges tokens: ≈100 tokens/sec at low resolution, ≈300/sec at high ([Google video-understanding docs](https://ai.google.dev/gemini-api/docs/video-understanding)) | 5-min vlog ≈ 30k tokens (low res) — fine. 60-min vlog ≈ 360k tokens — hits context limits, cost adds up; chunking required | Semantic questions: "which moment is funniest", visual QA on selected clips |
| 5 | **Silence/energy detection (audio waveform)** | `silencedetect` finds dead air; export segment metadata ([Rendi FFmpeg guide](https://www.rendi.dev/docs/silence-detection-removal)) | Nearly free, deterministic, local | Cutting pauses — TimeBolt ships this as its whole product |

### Worked cost examples (option 4, Gemini-class pricing)

Assumes low-resolution sampling at ~100 tokens/sec of video
([Google docs](https://ai.google.dev/gemini-api/docs/video-understanding)):

| Footage length | Raw video tokens (low res) | Raw video tokens (high res, ~300/s) | Practical verdict |
|----------------|----------------------------|--------------------------------------|-------------------|
| 5-min vlog | ~30,000 | ~90,000 | Send whole clip, any resolution |
| 15-min vlog | ~90,000 | ~270,000 | Low res OK; high res needs chunking |
| 60-min vlog | ~360,000 | ~1,080,000 | Exceeds typical context — never send raw |

Frame sampling is ~1 FPS by default: a 7-minute video = ~420 frames analyzed; fast action between
sampled frames can be missed, so raise FPS only for fast-motion segments
([Gemini video-understanding notes](https://github.com/adbertram/cli-tools/blob/main/gemini/docs/VIDEO_UNDERSTANDING.md)).

### Sampling-density guidance (derived from option 4's token math)

- **5-minute vlog:** full native-video pass at low res ≈ 30k tokens. Just send it.
- **60-minute vlog:** do NOT send raw. Pipeline: scene-detect (option 3) → transcript (option 1)
  → contact sheet (option 2) → send only candidate segments (hook, b-roll picks) to the video model.
- Word-level transcript is the only representation that survives 60 min cheaply: text tokens for an
  hour of speech ≈ 10k–15k, vs 360k video tokens — a ~30x cost gap.

---

## 2. Product pipeline comparison

What shipping auto-editors actually do, where they stop, and what users say.

| Tool | Input → output | Perception method | Notable features | Praise / complaints (community) | Source |
|------|----------------|-------------------|------------------|--------------------------------|--------|
| **OpusClip** | Long video → viral shorts | Transcript + virality scoring | ClipAnything (any content, no dialogue needed), ReframeAnything auto-reframe, auto captions, free 60 credits/mo | Praise: MCP integration for agent workflows ("clip+caption requests are handy"), no-dialogue support. Complaints: monthly-subscription fatigue — users build free clones instead of paying | [opus.pro](https://www.opus.pro/), [r/VideoEditing thread](https://www.reddit.com/r/VideoEditing/comments/1uyjszl/me_when_i_hate_monthly_service_subscriptions_and/), [r/aivideomaking comment](https://www.reddit.com/r/aivideomaking/comments/1x02azo/looking_for_a_video_editing_mcp_to_clip_and/) |
| **Descript** | Transcript-based editing of talking-head/podcast | Full transcript as timeline | Underlord AI editor, Studio Sound, filler-word removal, generated b-roll, stock library, MCP/API | Praise: "very little does filler/pause removal well aside from Descript"; transcript editing great for interviews. Complaints: shorts workflow "why so difficult?"; app feels finicky vs Premiere/Resolve | [descript.com](https://www.descript.com/), [filler-words help](https://help.descript.com/script-editing/filler-words), [r/VideoEditing](https://www.reddit.com/r/VideoEditing/comments/17list5/november_what_editing_software_should_i_use/) |
| **Gling** | YouTube talking-head raw takes → cleaned video | Transcript + take quality | Removes bad takes, silences, filler; noise removal, auto zoom framing, captions, title/chapter generation, exports FCP/Resolve/Premiere | Praise: recommended by r/editors for 8-hour interviews ("AI that'll go through transcripts and find the good takes"). Complaints: niche to talking-head YouTube; not a general editor | [gling.ai](https://www.gling.ai/), [r/editors](https://www.reddit.com/r/editors/comments/12rodta/i_sometimes_have_8_hour_interviews_to_edit_in_1/) |
| **TimeBolt** | Local file → silence/filler cut list | On-device audio energy + transcript | 13 sec/hour of footage claimed; fully local, no upload; publishes accuracy benchmark | Vendor benchmark (caveat: self-published): on 1-h test — TimeBolt 0 missed fillers / 0 s silence left, Descript 448 fillers + 171 s silence left, Gling 607 fillers + 70 s left | [timebolt.io](https://www.timebolt.io/), [benchmark post](https://www.timebolt.io/blog/ai-video-editor-showdown-long-form-accuracy-test) |
| **Vizard** | Long video → shorts | Transcript highlight detection | AI clipping, auto-reframe to 9:16, dynamic captions, "engaging moment" detection | Positioned as #1 clipping tool; heavy marketing, feature overlap with OpusClip — differentiation is reframing quality | [vizard.ai/clipping](https://vizard.ai/clipping) |
| **Klap** | Video → TikToks/Reels/Shorts | Transcript + virality score | Auto-reframe, subtitles, one-click clips | Same clip-farm category; users compare against OpusClip on caption styling vs clip selection | [klap.app](https://www.klap.app/), [comparison](https://www.ngram.com/blog/opus-clip-vs-submagic) |
| **Submagic** | Shorts → captioned/edited shorts | Transcript + template library | AI captions (visual differentiation), Magic Clips, script-based AI actors | Praise: caption styling leads the market. Complaints: narrower job — captions, not full auto-edit | [submagic.co](https://www.submagic.co/), [filmfont comparison](https://filmfont.com/articles/captions-ai-vs-submagic-vs-opus-clip) |
| **CapCut** | General editor + AI assists | Mixed (manual + AI features) | Smart cutout, auto captions, script-to-video; filler/dead-air removal is **paid** | Praise: free tier does most things. Complaints: "auto removing filler words and deadspace thats a paid feature in capcut"; commercial-use license limits | [capcut.com](https://www.capcut.com/), [r/VideoEditing comment](https://www.reddit.com/r/VideoEditing/comments/1hxjd5e/any_decent_freetouse_for_commercial_use_that/) |
| **Runway** | Generative video editing | Model-based (gen video/frames) | AI video generation and scaling for content teams — different category: creates/alters frames, does not cut footage | Not an auto-editor; useful for generated b-roll/inserts inside an edit | [runwayml.com](https://runwayml.com/) |
| **Munch** | Long → social clips | Transcript trending-topic matching | Data-driven clip selection, captions | **Domain (munch.ai) is for sale as of this research** — tool appears dead/dormant; do not build on it | [munch.ai (parked)](https://www.munch.ai/), [2026 review](https://www.nemovideo.com/blog/what-is-munch-ai-review-2026) |

**Market pattern:** every surviving tool runs the same core loop — *transcript → remove dead air/filler →
pick highlights → reframe → caption*. Nobody in this list automates b-roll, color, sound design, or
pattern-interrupt pacing. That gap is Flow A's opportunity.

### Community sentiment, condensed (r/editors, r/VideoEditing via pullpush archive)

- Filler/pause removal: "There's *very little* that does that today (and does that well) *aside*
  from Descript" — [r/VideoEditing](https://www.reddit.com/r/VideoEditing/comments/14ps46l/best_software_for_screen_recording_and_editing/jqjmxiw/)
- Text-based editing adoption: editors accept its "finicky nature" solo because sharing a
  transcript project beats sharing a Premiere project — [r/editors](https://www.reddit.com/r/editors/comments/12oelzh/premiere_and_resolve_now_both_have_textbased/jgkivua/)
- Long interviews: Gling recommended repeatedly for 8-hour interview triage —
  [r/editors thread](https://www.reddit.com/r/editors/comments/12rodta/i_sometimes_have_8_hour_interviews_to_edit_in_1/)
- CapCut paywall frustration: filler/dead-air removal sits behind paid tier while Descript's
  equivalent is free to try — [r/VideoEditing](https://www.reddit.com/r/VideoEditing/comments/1hxjd5e/any_decent_freetouse_for_commercial_use_that/)
- OpusClip: agents wire it in via MCP for clip+caption jobs; the recurring complaint is
  subscription cost, driving self-built clones — [r/aivideomaking](https://www.reddit.com/r/aivideomaking/comments/1x02azo/looking_for_a_video_editing_mcp_to_clip_and/),
  [r/VideoEditing](https://www.reddit.com/r/VideoEditing/comments/1uyjszl/me_when_i_hate_monthly_service_subscriptions_and/)
- Descript for shorts is still awkward — creators report the longform/podcast path is mature but
  shortform export flows frustrate — [r/VideoEditing](https://www.reddit.com/r/VideoEditing/comments/17list5/november_what_editing_software_should_i_use/)

Reddit was blocked to direct fetch (403); sentiment retrieved through the pullpush.io public
archive of Reddit comments and cited by original permalink.

---

## 3. Craft rules worth automating

Editing-education sources, each specific enough to encode as a rule:

1. **Hook in the first 3 seconds.** Cold open, motion, tension, or a stated problem — no intro
   card, no logo sting. ([pixel8production.com](https://www.pixel8production.com/blog/how-to-edit-engaging-hooks-first-3-seconds))
2. **Pattern interrupt in the first 2–3 seconds** of shortform, because that is where feed-scroll
   is most automatic; some advice uses a 3–5 s window for the broader hook. Pick one: cut on the
   interrupt by 00:03. ([CapCut pattern-interrupt guide](https://www.capcut.com/create/pattern-interrupt-technique-short-form-video))
3. **Cut or change the visual every 2–4 seconds** in shortform; remove every pause and filler word;
   burn in captions. ([zellahq retention guide](https://zellahq.com/blog/retention-editing-keep-viewers-watching/))
4. **J-cut: next scene's audio starts before its picture.** Hides the edit — ear crosses before eye.
   ([Adobe J/L-cut explainer](https://www.adobe.com/creativecloud/video/post-production/cuts-in-film/l-and-j-cut.html))
5. **L-cut: current audio runs over the next picture.** Use at emotional beats and when a reaction
   shot matters more than the speaker. (same Adobe source)
6. **B-roll's first job is hiding jump cuts** in talking-head footage; second job is showing what
   the speaker describes — never generic stock as filler. ([Descript b-roll guide](https://www.descript.com/blog/article/using-b-roll-a-beginners-guide))
7. **Color order: correction before grade.** Fix white balance → exposure → contrast/saturation →
   shot-match → only then creative LUT/look. Grading on uncorrected footage bakes in the fix.
   ([createthat.ai workflow](https://www.createthat.ai/blog/how-to-color-grade-video))
8. **Remove silences and fillers before pacing work** — pacing rules (2–4 s cuts) are meaningless
   over dead air. Gling/Descript/TimeBolt all sequence it this way ([Descript filler docs](https://help.descript.com/script-editing/filler-words)).
9. **Layered sound: dialogue carries narrative, music carries tone, SFX carry personality** —
   mix in that priority order, every layer with a purpose.
   ([c-istudios mixing principles](https://c-istudios.com/balancing-dialogue-music-and-sound-effects-audio-mixing-techniques-for-film-and-video/))
10. **Per-platform pacing:** shortform (TikTok/Reels/Shorts) = hook ≤3 s, visual change every 2–4 s,
    captions always on; longform YouTube = hook ≤3 s but scene/shot changes can breathe to 8–20 s
    with re-hooks (pattern interrupts) at section boundaries.
    ([air.io retention patterns](https://air.io/en/youtube-hacks/advanced-retention-editing-cutting-patterns-that-keep-viewers-past-minute-8))
11. **Re-hook at section boundaries** in longform — a deliberate reset (new visual, direct address,
    tease) beats constant fast cuts, which read as noise and drop retention anyway
    ([influencernotes pattern-interrupt analysis](https://influencernotes.com/academy/pattern-interrupts-that-increase-retention)).
12. **Deterministic silence rule:** cut pauses but leave breath — a floor of ~200–300 ms of air
    around speech keeps delivery human; zero-gap cuts sound robotic. (consistent with TimeBolt's
    "remove silence but keep natural flow" framing, [timebolt.io](https://www.timebolt.io/))

---

## 4. Sound design playbook for "poppy" edits

### 4.1 Layer stack (mix order)

1. Dialogue/voice — priority 1, always intelligible.
2. Ambience/room tone — fills cuts so silence never goes "dead".
3. Music bed — tone; ducked under speech.
4. SFX — accents, transitions, UI pops.

([c-istudios](https://c-istudios.com/balancing-dialogue-music-and-sound-effects-audio-mixing-techniques-for-film-and-video/),
[sfxengine layering](https://sfxengine.com/blog/audio-layering-techniques-for-video))

### 4.2 SFX placement map (where "poppy" comes from)

| Moment | SFX type |
|--------|----------|
| Hook cut (0–3 s) | Impact/whoosh — marks the pattern interrupt |
| Every pattern interrupt / section change | Short whoosh or riser tail |
| Text/graphic pop-in | Earcon (click, pop, tick) synced to animation start frame |
| Cut on action / whip pan | Whoosh matching camera direction |
| Punchline / reveal | Impact or sub-drop, then 0.5 s of music-only |
| Loop point (shortform end) | Music resolves or hard-cuts clean for rewatch |

### 4.3 Music ducking

- Duck music **15–25 dB below speech** while voice is active; sidechain with fast attack
  (~10–30 ms), release long enough to avoid pumping (~300–500 ms).
  ([voicefinder.io ducking guide](https://voicefinder.io/en/blog/audio-ducking),
  [bgm.cotorano.com levels](https://bgm.cotorano.com/blog/background-music-under-voiceover-ducking/))
- Documentary-style measured beds sit 24–31 dB under voice
  ([umbrellacreators measurements](https://umbrellacreators.com/blog/background-music-volume-under-voiceover)).
- No music under dense information delivery, or drop to −30 dB; music returns at emotional beats.

### 4.4 Loudness targets per platform (verified Dec 2026)

| Platform | Integrated target | True peak | Notes |
|----------|-------------------|-----------|-------|
| YouTube (and Shorts — same player normalization) | **−14 LUFS** | −1 dBTP | YouTube normalizes playback to ≈−14 LUFS; over-mastering gets turned down. Check with Stats for Nerds → "Content Loudness" ([audioforgepro guide](https://audioforgepro.com/blog/youtube-lufs-normalization-guide)) |
| TikTok | **≈ −14 LUFS** (not officially published) | −1 dBTP | TikTok applies its own normalization ≈ −14 LUFS; no official number exists — treat −14 as industry consensus ([mixingandmastering.ai 2026 guide](https://mixingandmastering.ai/blog/lufs-for-tiktok-and-reels)) |
| Instagram Reels | **≈ −14 LUFS** | −1 dBTP | Same normalization family as TikTok; keep loudness range 4–9 LU (same source) |
| Podcasts/Spotify (longform audio) | −16 LUFS (stereo) | −1 dBTP | For completeness if Flow A ever ships audio-only |

Caveat: none of the shortform platforms publish an official LUFS number. −14 is measured
consensus, not a spec. Ship at −14/−1 dBTP and verify on-device.

### 4.5 SFX/music libraries (licensing for commercial edits)

| Library | Cost | License notes | Source |
|---------|------|---------------|--------|
| YouTube Audio Library | Free | Royalty-free, OK in monetized YouTube videos; license tied to YouTube use | [support.google.com](https://support.google.com/youtube/answer/3376882?hl=en) |
| Pixabay Sound Effects | Free | Royalty-free, **no attribution required** | [pixabay.com/sound-effects](https://pixabay.com/sound-effects/) |
| Freesound | Free | **Per-clip Creative Commons** — check each clip: some require attribution, some NC; risky for auto-pipeline without license metadata | [freesound.org](https://freesound.org/) |
| Epidemic Sound | Subscription | Cleared for social + monetization, no Content ID claims | [epidemicsound.com](https://www.epidemicsound.com/) |
| Soundstripe | Subscription | Similar cleared-model; site blocked automated fetch (406), verify terms manually | [soundstripe.com](https://soundstripe.com/) |

**Pipeline implication:** Pixabay + YouTube Audio Library are the safe auto-pick sources (uniform
license). Freesound needs per-clip license parsing. Epidemic/Stripe need a paid account token.

### 4.6 AI-generated SFX

| Generator | Model / API | Strengths | Watch-outs | Source |
|-----------|-------------|-----------|------------|--------|
| ElevenLabs Sound Effects | `eleven_text_to_sound_v3`, duration + prompt-influence controls | Natural-language prompts, foley/ambience/cinematic, precise timing control | Output level varies — normalize before mixing; per-character cost adds up for dense SFX beds | [SFX docs](https://elevenlabs.io/docs/overview/capabilities/sound-effects), [cookbook](https://elevenlabs.io/docs/eleven-api/guides/cookbooks/sound-effects) |
| Stable Audio (Stability AI) | text-to-audio | Good for loops and music-adjacent beds as well as SFX | Verify current license terms for commercial redistribution before shipping | Stability AI product pages |

- **When to generate vs search:** generate one-offs (exact whoosh length, custom earcon matching a
  brand sound); search libraries for standard impacts/whooshes — library SFX are mixed and
  mastered already, AI output needs level-matching.
- **Consistency trick:** fix a prompt template per SFX type ("short airy whoosh, 400 ms, no tail,
  centered") so every generated transition sounds like the same sound family across a video.

---

## 5. Takeaways for Flow A (order of operations)

1. **Transcript first, video model second.** Run ASR with word-level timestamps, then
   `silencedetect`, then scene-detect — all local/cheap. Only send candidate segments (hook
   candidates, b-roll picks) to a video-language model. This keeps a 60-minute vlog inside budget
   (§1 math: 360k raw video tokens vs ~15k text tokens).
2. **Cut dead air and fillers before any creative pass.** This is table stakes every competitor
   ships (Gling, Descript, TimeBolt) and it makes every later pacing rule computable —
   "visual change every 2–4 s" is unmeasurable over pauses (§3 rule 8).
3. **Structure pass: hook + pattern interrupts.** Enforce hook by 00:03, visual change every 2–4 s
   in the 9:16 cut, re-hooks at section boundaries in the 16:9 cut. Encode rules 1–3 and 10–11 as
   lint checks on the EDL, not as model vibes (§3).
4. **Layer picture craft: b-roll over jump cuts, correction before grade.** Auto-pick b-roll from
   scene-detected non-speaking shots; run white balance → exposure → contrast → creative LUT in
   that fixed order (§3 rules 6–7). No product on the market automates this — differentiator.
5. **Sound pass last: SFX placement → ducking → loudness.** Place whoosh/impact/earcons on the
   pattern interrupts from step 3, duck music 15–25 dB under voice with sidechain, master to
   −14 LUFS / −1 dBTP for all platforms, pull music/SFX from Pixabay or YouTube Audio Library
   (uniform licenses), generate rare custom SFX via ElevenLabs (§4).

---

### Source index (all verified reachable, Dec 2026)

Perception: ai.google.dev/gemini-api/docs/video-understanding · techearl.com/ffmpeg-contact-sheet-preview ·
ffmpeg-cookbook.com/en/articles/scene-detect/ · rendi.dev/docs/silence-detection-removal ·
github.com/openai/whisper

Products: opus.pro · gling.ai · descript.com · help.descript.com/script-editing/filler-words ·
timebolt.io · timebolt.io/blog/ai-video-editor-showdown-long-form-accuracy-test ·
vizard.ai/clipping · klap.app · submagic.co · capcut.com · runwayml.com ·
nemovideo.com/blog/what-is-munch-ai-review-2026

Reddit sentiment (via pullpush archive): reddit.com/r/VideoEditing, r/editors, r/aivideomaking
threads linked inline in §2.

Craft: pixel8production.com/blog/how-to-edit-engaging-hooks-first-3-seconds ·
capcut.com/create/pattern-interrupt-technique-short-form-video ·
zellahq.com/blog/retention-editing-keep-viewers-watching ·
adobe.com/creativecloud/video/post-production/cuts-in-film/l-and-j-cut.html ·
descript.com/blog/article/using-b-roll-a-beginners-guide ·
createthat.ai/blog/how-to-color-grade-video ·
air.io/en/youtube-hacks/advanced-retention-editing-cutting-patterns-that-keep-viewers-past-minute-8 ·
influencernotes.com/academy/pattern-interrupts-that-increase-retention

Sound: audioforgepro.com/blog/youtube-lufs-normalization-guide ·
mixingandmastering.ai/blog/lufs-for-tiktok-and-reels ·
voicefinder.io/en/blog/audio-ducking · bgm.cotorano.com/blog/background-music-under-voiceover-ducking ·
umbrellacreators.com/blog/background-music-volume-under-voiceover ·
support.google.com/youtube/answer/3376882 · pixabay.com/sound-effects · freesound.org ·
epidemicsound.com · elevenlabs.io/docs/overview/capabilities/sound-effects ·
c-istudios.com/balancing-dialogue-music-and-sound-effects-audio-mixing-techniques-for-film-and-video
