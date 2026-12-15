# Community practices: beautiful product / motion-graphic videos in 2026

Research date: 2026-12-15. Scope: tools, workflows, prompts, AI limits, LLM+code-renderer
combos, as discussed on Hacker News, Reddit, X, dev.to and tool-vendor blogs. Prefer 2024–2026
material.

Method note on coverage gaps (no threads invented):
- **Reddit direct access blocked**: old.reddit.com returns a JS-only shell; redlib mirrors
  returned 429/410/418; DuckDuckGo, lite.duckduckgo and searx.be served captchas; r.jina.ai
  proxy unusable. All Reddit content below came from the **PullPush archive API**
  (`api.pullpush.io/reddit/search/...`), which returns real posts and comments with ids —
  canonical `reddit.com/r/<sub>/comments/<id>/` URLs are cited and verified via that API.
- **X access blocked**: Nitter is dead (nitter.net carries an Oct 2026 notice: X Corp. cease
  and desist letters, project has no legal counsel); xcancel.com returns HTTP 451. Real X
  post URLs below were recovered via the fxtwitter API (`api.fxtwitter.com`) and HN `url`
  fields. One X-focused search attempt returned nothing usable — noted, not faked.
- HN Algolia API (`hn.algolia.com`) was the reliable primary source for threads and comments.
- Bing worked but ignored `site:` operators, so it was used only for discovery, not citation.

---

## 1. Tool landscape

**Code-driven renderers (the "video as code" stack)**

- **Remotion** — React components rendered frame-by-frame via headless Chrome + FFmpeg.
  Dominates every thread about agent-made video. Free for individuals/companies ≤3 people;
  Creators $25/seat/mo, Automators $0.01/render (pricing cited in Roboto's Dec 2026 post).
  HN Revideo thread: `https://news.ycombinator.com/item?id=40646741`
- **Revideo** — open-source (MIT) Remotion alternative with a generator-function model,
  built because "MoviePy has no preview" and "Remotion is not FOSS". Same thread:
  `https://news.ycombinator.com/item?id=40646741`
- **HyperFrames** — HeyGen's Apache-2.0 tool: agent writes HTML, CSS and a *paused GSAP
  timeline*; renderer steps it frame-by-frame in headless Chrome → MP4. Runs via `npx`,
  nothing installed in the project. Show HN:
  `https://news.ycombinator.com/item?id=47797513`, repo
  `https://github.com/heygen-com/hyperframes`
- **Motion Canvas** — TypeScript animation library; agent-skill wrappers now exist for it
  (VideoZero/skills). HN: `https://news.ycombinator.com/item?id=46935182`,
  `https://news.ycombinator.com/item?id=47465950`
- **Manim family** — Manim CE (434 pts, `https://news.ycombinator.com/item?id=44994071`),
  **Manim-Web** (WebGPU port, `https://news.ycombinator.com/item?id=47155375`),
  **ManimGX** — Rust + wgpu core, Manim-compatible Python API, one pip install; claimed
  90× faster than Manim CE and 18.7× faster than Blender Workbench. HN:
  `https://news.ycombinator.com/item?id=50037852`, X announcement by the author:
  `https://x.com/sinaatalay/status/2109045945149395421` ("For 40 years we built GUIs for
  humans. Now we build APIs for agents.")
- **After Effects is not gone** — `aftr`: "Use After Effects with Claude Code, Cursor and
  Antigravity": `https://news.ycombinator.com/item?id=48886809`. AE community still active
  (r/AfterEffects post "We're flooding After Effects with tools nobody plans to maintain",
  218 upvotes, archive id `1v1rj4i`).
- **Editors with agent surfaces** — Revline (motion graphics exposed as React/GSAP via
  HyperFrames, MCP control): `https://news.ycombinator.com/item?id=50380012`; Velorn
  (desktop editor with MCP agent control): `https://news.ycombinator.com/item?id=49311785`;
  Diffusion Studio editor "built for coding agents":
  `https://news.ycombinator.com/item?id=49257843`; VEED's GPT-6 Astra "open-edit" video
  editor: `https://news.ycombinator.com/item?id=49611103`.
- **Browser preview fixes** — FreeMotion (Remotion editor in browser, kills the
  prompt→install→ffmpeg loop): `https://news.ycombinator.com/item?id=46732672`;
  Effects (Skia-based Remotion competitor; notes Chrome screenshot overhead):
  `https://news.ycombinator.com/item?id=50762183`.
- **Curated directories** — remotion.directory `https://news.ycombinator.com/item?id=46929728`,
  Remotion Bits `https://news.ycombinator.com/item?id=46863634`.

**Generative-video models (used for shots, not for motion graphics)**

- Google Veo 3.1 with start/end frame is currently the best model for *generative* motion
  graphics; text rendering inside a single prompt remains the big issue (u/ramsrigoutham,
  r/motiongraphics): `https://www.reddit.com/r/motiongraphics/comments/1r3435n/`
- Seedance 2.0 repeatedly named as the runner-up (same thread; also SuperCMO skills below).
- RunwayML with its node-based workflows is agency-usable but "not yet predictable enough
  to pitch as a solve without caveats" (u/Dr_TattyWaffles, same thread).

---

## 2. Workflows praised

**Claude Code / Codex + code renderer is the default agent workflow**

- **Kiln (Opus 5.5 launch video)** — built their launch video from their own codebase with
  iterative Claude Code feedback: "it worked!! It took a lot of iteration cycles over 2-3
  days" (author `jackogrady`). HN: `https://news.ycombinator.com/item?id=50106616`,
  longer write-up `https://news.ycombinator.com/item?id=48223369`, blog:
  `https://kiln.tech/blog/we_made_our_launch_video_in_claude_code`. Lessons from that post:
  - Claude is good at web tech, therefore good at video.
  - Animate the *real* app UI (browser-rendered overlays + ffmpeg), not mockups.
  - **Audio drives timing, not video** — cut to the VO, not the other way round.
  - A video-specific style guide is required (web style guides don't transfer).
  - One web component per beat, one file per segment — small diffs are what make iteration work.
  - Iteration *is* the work: first video took 2 days, the next took 2 hours once the style
    doc and reusable segments existed.
  - Open-sourced their tooling as `videowright` (github.com/scosman/videowright).
- **Adithyan — "I Edited This Video 100% With Codex"** — pipeline: SAM3 (prompt → static
  mask) → MatAnyone (video + mask → tracked alpha matte) → Remotion (compose background +
  alpha + text). Kept a `storyboard.json` in the repo, ran multiple Codex instances in
  parallel per storyboard section. Honest caveat: **"This took longer than manual editing
  for me"** (8–9 hours), because masking/matting primitives had to be rebuilt first.
  `https://adithyan.io/blog/codex-text-effects-toolchain`
- **Roboto Studio** — every site animation is a Remotion scene built by Claude Code in under
  ten minutes, kept consistent by an agent skill that forces composition from a shared kit
  instead of hand-rolled chrome and easings:
  `https://robotostudio.com/blog/how-to-use-remotion-agent-skills-with-claude-code`
- **r/Remotion: "Building a consistent animation style with Claude Code"** — 16 Compositions
  on `@remotion/player`, all agent-built. First attempt (six scenes prompted individually)
  drifted hard: font sizes 14→19px for the same role, gaps 2→22px, tint opacity 8→18%.
  Fix: move the visual language *out of prompts and into code* — scene kit
  (`Panel`/`Connector`/`Badge` + type/spacing/tint tokens + easing *roles*
  `enter`/`exit`/`move`/`sweep`), a `SKILL.md` with an aggressive trigger, and ADRs marking
  design debates closed. Result: 4–9 commits over 3–7 days per scene → **one scene per day,
  ~10 min of agent time per scene**. Downsides: one scene can eat a full context window;
  taste stays human. `https://www.reddit.com/r/Remotion/comments/1uoqbrl/`
- **Remotion ships official Agent Skills** — `npx remotion skills add` installs
  `/remotion-best-practices`, `/remotion-create`, `/remotion-markup` (typography, timing,
  audio, fonts), `/remotion-studio`, `/remotion-render`, `/remotion-maps`, etc., for Claude
  Code, Codex, Grok Build, Kimi Code and OpenCode:
  `https://www.remotion.dev/skills`
- **Agent skill for product launch videos** (memex-lab):
  `https://github.com/memex-lab/product-launch-video-skill` (HN:
  `https://news.ycombinator.com/item?id=48353874`); "Montage — quickly build product launch
  videos with coding agents": `https://news.ycombinator.com/item?id=47263802`; URL→launch-video
  generators (Teasr, Teaser, UrlToVideo): `https://news.ycombinator.com/item?id=50037525`,
  `https://news.ycombinator.com/item?id=47089528`, `https://news.ycombinator.com/item?id=47512632`.
- **Dev-side render pipelines** (dev.to, Dec 2026): mapping 15 MCP servers that let Claude
  Code drive Premiere/Resolve/Final Cut while "reels still render as code"
  `https://dev.to/keyframes/i-mapped-15-mcp-servers-that-let-claude-code-drive-premiere-resolve-and-final-cut-my-reels-still-22cd`;
  deterministic Markdown→video compiler with Next.js+Zod+Remotion
  `https://dev.to/dandan_wu_d4296173d9a3f9f/how-i-built-a-deterministic-markdown-to-video-compiler-with-nextjs-zod-and-remotion-1jgk`;
  content-addressed partial scene caching cut TTS iteration cost 80%
  `https://dev.to/maiminso/how-we-cut-remotion-tts-iteration-costs-by-80-with-content-addressed-partial-scene-caching-2ion`;
  one scene rendered at 16:9, 9:16 and 1:1 without cropping
  `https://dev.to/kael_studioph/one-remotion-scene-three-sizes-169-916-and-11-without-cropping-27cd`;
  app promo videos "100% code, even the music"
  `https://dev.to/dhivakar1010/my-app-promo-videos-are-100-code-even-the-music-1ena`.

**Community sentiment (real Reddit threads, PullPush-verified)**

- r/motiongraphics "Claude with remotion ai?" — sparked by a viral launch video on X after
  which "many startup companies have been going absolutely crazy and firing their motion
  designers". Top comments:
  - u/Icy_Wrangler5613: *"It's shit when compared to real motion design work. It's more
    like an in between of PowerPoint presentation and a basic junior motion designer work…
    Can it replace those slide animations, yes. Can it replace a motion designer, absolutely no."*
  - u/Glad_Jeweler7525: *"NGL my remotion experience is I feel like I am working with a
    shitty motion designer."*
  - u/Appropriate_Ad1320: Remotion is "a total time-saver" for chart animations, timelines,
    map animations — what makes the final video stand out is polished prompts, templates and
    an easy customization workflow.
  - u/touchet29: *"You have to be specific and make sure your agent understands the
    capabilities of Remotion… You're getting screen recordings because of your prompts."*
  - u/theburner356: 45 days tweaking an AI video generator — *"I had to learn how Claude
    thinks. I had to learn how remotion reads code."*
  `https://www.reddit.com/r/motiongraphics/comments/1qod86t/`
- r/motiongraphics "AI and motion graphics — No BS discussion": two camps named —
  programmatic (Remotion) vs generative (video models); agency user says AI is "hit or miss";
  another poster: prompting "can feel like a slot machine… What if you create a system of
  assets and animations you believe are good and use that for the prompt and the backend of
  the agent (so that it has better 'taste')?"
  `https://www.reddit.com/r/motiongraphics/comments/1r3435n/`
- r/aivideo: "launch videos used to cost $300k" — the cost-collapse narrative driving all
  of the above: `https://old.reddit.com/r/aivideo/comments/1lissfn/launch_videos_used_to_cost_300k/`

---

## 3. Premium techniques (what separates "not slop" from slop)

**Anti-slop rules — Roboto Studio's HyperFrames post (Dec 2026)**
`https://robotostudio.com/blog/hyperframes-slop-fix`

What an agent produces when nobody stops it: ideas as stacked text lines fading in; flat
backgrounds that only change on a cut; blur-and-lift on every exit, punch-in/screen-shake on
anything important; sheens, shadows and 3D tilts sprinkled everywhere "to make it look
expensive". Their diagnosis: *"It renders exactly what it's given, and it's given the average
of every motion graphics tutorial the model has read."* Fixes, none of them renderer-specific:

1. **Pin a brief before anything renders** — four answers at the top of the project README:
   platform, goal, voice, length/aspect. Goal decides the ending (product tour ends on URL,
   pitch ends on CTA); leave it open and the agent copies the ending of whatever reference
   it saw.
2. **Three approval gates before the full build** — voice casting → storyboard → style frame.
3. **Measure the reference instead of describing it** — pull exact numbers off a reference
   frame rather than saying "make it premium".
4. **Taste rules**: show the verb (visualize the action, not the noun); one idea at a time,
   then pull back; every film makes the next one faster (reusable segments).
5. Same post cites an r/ClaudeAI thread comparing HyperFrames vs Remotion vs Claude's own
   motion tool: with a step-by-step brief and a design-system kit, both renderers "pretty
   much gave the same result" — **the renderer isn't the problem; the input is.**

**Timing and structure**

- Audio-first timing (Kiln): cut the picture to the voiceover; one component/beat, one file
  per segment so diffs stay reviewable: `https://kiln.tech/blog/we_made_our_launch_video_in_claude_code`
- Storyboard as data: `storyboard.json` in-repo, parallel agent instances per section
  (Adithyan): `https://adithyan.io/blog/codex-text-effects-toolchain`
- Easing *roles* instead of raw curves (`enter`/`exit`/`move`/`sweep`), type/spacing/tint
  tokens, and ADRs that forbid relitigating basic style decisions (r/Remotion 1uoqbrl, above).

**Cost and speed engineering**

- Remotion rendering is the throughput ceiling: in the Revideo thread, an engineer reports
  roughly **1–2 full-HD frames per second per instance** — so preview early, render final
  once: `https://news.ycombinator.com/item?id=40646741`
- Chrome/screenshot overhead is real enough to motivate Skia-based competitors
  (`https://news.ycombinator.com/item?id=50762183`) and partial-scene caching (dev.to 80% TTS
  iteration saving, link above).

---

## 4. AI-video-gen limits (2026 state)

- **Shot-to-shot consistency is the core unsolved problem** for generative product ads.
  SuperCMO's open-source ad-campaign skills work around it with a storyboard plus
  **master reference images** per shot, and switch models per shot type (Veo vs Seedance
  prompting styles differ): `https://news.ycombinator.com/item?id=49888905`,
  repo `https://github.com/SupercmoHQ/superCMO-skills`
- **Text rendering inside generated video is still broken** in single prompts → community
  workaround: generate the shot, overlay text in code (r/motiongraphics 1r3435n, above).
- **Character consistency** is why "15-minute AI video with character consistency" tools
  exist at all: `https://news.ycombinator.com/item?id=46683198`
- **Unpredictability** — agency RunwayML user: good results possible, "not yet predictable
  enough to where I am confident in pitching it as a solve for projects without a ton of
  caveats" (r/motiongraphics 1r3435n).
- **LLMs still struggle with video code itself** — in the Revideo comments: video code is a
  domain where models are "not yet good enough" without a renderer that gives fast feedback
  (`https://news.ycombinator.com/item?id=40646741`). FreeMotion's maker: the feedback loop
  (prompt → copy code → install deps → run ffmpeg → see 5 seconds) is what breaks agent
  workflows, not model quality (`https://news.ycombinator.com/item?id=46732672`).
- **AI ads provoke backlash** — HN comment on the Opus 5.5 launch video: "I've already
  starting seeing AI generated ads on Twitter and it fills me with utter disgust" (reply
  argues product demos that show the *real* product are a different case):
  `https://news.ycombinator.com/item?id=50106616`
- **Model comparison is now benchmarked** — Cliphouse Motion Graphics Benchmark (Oct 2026,
  v1.1): one brief, 14 models, 2 independent runs, three briefs (product launch, kinetic
  typography, data story); every model must return a complete deterministic Remotion 4 TSX
  module (no `Math.random()`, no timers, fixed palette, 80px safe margin):
  `https://cliphou.se/benchmark/` (HN: `https://news.ycombinator.com/item?id=50011813`)

---

## 5. LLM + code-renderer combos (the pattern that keeps winning)

Shape: **LLM writes code → deterministic renderer draws frames → human gates taste.**

1. **Remotion (React) + Claude Code/Codex** — official agent skills
   (`https://www.remotion.dev/skills`), studio skills for MotionCanvas
   (`https://news.ycombinator.com/item?id=47465950`), launch-video skill
   (`https://github.com/memex-lab/product-launch-video-skill`).
2. **HyperFrames (HTML/CSS/GSAP) + agent** — HeyGen's Apache-2.0 renderer; Revline exposes
   the same motion graphics through MCP for its AI-native editor
   (`https://news.ycombinator.com/item?id=50380012`).
3. **Manim/ManimGX (Python) + agent** — ManimGX's announcement *is* an agent prompt:
   "Follow http://manimgx.academa.ai/llms.txt to make me a 3D animation of the solar
   system, and open it" (`https://x.com/sinaatalay/status/2109045945149395421`,
   `https://news.ycombinator.com/item?id=50037852`). Academa ships a WebGPU Manim with a
   built-in AI agent; "Math-to-Manim" and Manim-Studio (prompt→video) extend the same idea.
4. **Compiler-in-the-loop** — "AI-authored motion graphics with a compiler in the loop":
   `https://samsonaligba.com/video-compiler-for-agents-and-humans`
5. **Veo/Seedance for shots, code for chrome** — hybrid: generative model for
   hero/photographic shots, code renderer for titles, lower-thirds, charts, UI overlays
   (SuperCMO skills + Adithyan's SAM3/MatAnyone/Remotion compositing, links above).

Common success factors across all five: deterministic frame output, fast preview loop,
shared component/token kit, a skill file that fires before scene work, and human approval
gates before full renders.

---

## 6. Named accounts and tools worth following

| Name | What | Link |
|---|---|---|
| Sina Atalay (@sinaatalay) | ManimGX, "APIs for agents" thesis | https://x.com/sinaatalay/status/2109045945149395421 |
| Kiln / lectogram (jackogrady, scosman) | Opus 5.5 launch video, videowright | https://kiln.tech/blog/we_made_our_launch_video_in_claude_code |
| Roboto Studio (Aayush, Sne, Jono) | HyperFrames slop-fix + Remotion skill system | https://robotostudio.com/blog/hyperframes-slop-fix |
| Adithyan | Codex full-edit toolchain (SAM3+MatAnyone+Remotion) | https://adithyan.io/blog/codex-text-effects-toolchain |
| memex-lab | product-launch-video-skill | https://github.com/memex-lab/product-launch-video-skill |
| SuperCMO (SupercmoHQ) | open-source video ad campaign skills | https://github.com/SupercmoHQ/superCMO-skills |
| Revline | AI-native editor, MCP-exposed motion graphics | https://news.ycombinator.com/item?id=50380012 |
| FreeMotion (lococococo) | browser Remotion editor, feedback-loop critique | https://news.ycombinator.com/item?id=46732672 |
| VideoZero / Revideo | MIT Remotion alternative + MotionCanvas agent skills | https://news.ycombinator.com/item?id=40646741 , https://news.ycombinator.com/item?id=46935182 |
| Cliphouse | Motion Graphics Benchmark (14 models, Remotion TSX) | https://cliphou.se/benchmark/ |
| photon_hq | Hollywood-style launch video thread (X-linked) | https://news.ycombinator.com/item?id=47854877 |
| VEED | GPT-6 Astra open-edit video editor | https://news.ycombinator.com/item?id=49611103 |
| aftr (Arman-Luthra) | After Effects + Claude Code bridge | https://news.ycombinator.com/item?id=48886809 |

---

## 7. Takeaways for the edit.it Blender-MCP skill

1. **Audio drives the edit, not the picture.** Kiln's hard-won lesson: build the skill so a
   voiceover (or temp track) lands first, and every Blender shot/beat derives its in/out
   points from waveform markers. One scene/beat per file so agent diffs stay small.
   (Source: kiln.tech launch-video post.)
2. **Ship a kit, not prompts.** Before any scene work, load a skill that forces composition
   from shared Blender primitives — panel/text/badge objects, type/spacing/color tokens, and
   easing *roles* (`enter`/`exit`/`move`/`sweep`) instead of raw F-curve handles — plus ADRs
   that mark style debates closed. This is the single fix that took Roboto from 3–7 days and
   4–9 commits per scene to ~10 minutes of agent time per scene.
3. **Gate taste before rendering.** Copy Roboto's process: pin a four-line brief (platform,
   goal, voice, length/aspect) at the top of the project, then require three approvals —
   voice/asset casting, storyboard, style frame — before any full render. Enforce written
   anti-slop rules: show the verb, one idea per beat then pull back, no default sheens/
   shadows/punch-ins, measure reference frames instead of describing "premium".
4. **Optimize the feedback loop, not the final frame first.** Every complaint about agent
   video (FreeMotion, Effects, Revideo's 1–2 fps Remotion renders) is about preview latency.
   For Blender: cheap low-res/Workbench or EEVEE preview renders via MCP as the iteration
   loop, full Cycles render only after human sign-off; cache unchanged scenes.
5. **Deterministic-by-construction output + storyboard-as-data.** Follow the Cliphouse
   benchmark contract and Adithyan's workflow: storyboard in a JSON file, one scene per file,
   no randomness/time-dependence in scene code, parallel agent instances per section. This
   is what makes renders reproducible and diffs reviewable — the precondition for everything
   else in this list.

---

## Sources

Hacker News (hn.algolia.com / news.ycombinator.com):
1. https://news.ycombinator.com/item?id=40646741 — Show HN: Revideo (MIT Remotion alternative, render-cost comments)
2. https://news.ycombinator.com/item?id=44994071 — Manim
3. https://news.ycombinator.com/item?id=47155375 — Manim-Web
4. https://news.ycombinator.com/item?id=50037852 — ManimGX
5. https://news.ycombinator.com/item?id=46732672 — Show HN: FreeMotion
6. https://news.ycombinator.com/item?id=46935182 — VideoZero
7. https://news.ycombinator.com/item?id=47465950 — MotionCanvas agent skills
8. https://news.ycombinator.com/item?id=48353874 — product-launch-video skill (Remotion)
9. https://news.ycombinator.com/item?id=47263802 — Montage, launch videos with coding agents
10. https://news.ycombinator.com/item?id=48223369 — How we made our launch video with Claude Code
11. https://news.ycombinator.com/item?id=50106616 — Opus 5.5 made our product launch video
12. https://news.ycombinator.com/item?id=49611103 — VEED open-edit video editor (GPT-6 Astra)
13. https://news.ycombinator.com/item?id=49888905 — SuperCMO video ad campaign skills
14. https://news.ycombinator.com/item?id=50380012 — Revline AI-native video editor
15. https://news.ycombinator.com/item?id=50762183 — Effects (Skia Remotion competitor)
16. https://news.ycombinator.com/item?id=47797513 — Show HN: HyperFrames
17. https://news.ycombinator.com/item?id=46945931 — Codex text-effects toolchain (HN)
18. https://news.ycombinator.com/item?id=46929728 — remotion.directory
19. https://news.ycombinator.com/item?id=48886809 — After Effects with Claude Code (aftr)
20. https://news.ycombinator.com/item?id=47854877 — Hollywood-style launch video (photon_hq, X-linked)
21. https://news.ycombinator.com/item?id=47512632 — Url to Video (product URL → AI video ad)
22. https://news.ycombinator.com/item?id=50011813 — LLM Motion Graphics Benchmark (Cliphouse)
23. https://news.ycombinator.com/item?id=46683198 — LongStories character consistency
24. https://news.ycombinator.com/item?id=48894215 — AI-authored motion graphics with a compiler in the loop
25. https://news.ycombinator.com/item?id=50037525 — Teasr: product URL → launch video

Reddit (via PullPush archive API; direct Reddit blocked):
26. https://www.reddit.com/r/motiongraphics/comments/1qod86t/ — Claude with remotion ai?
27. https://www.reddit.com/r/motiongraphics/comments/1r3435n/ — AI and motion graphics: No BS discussion
28. https://www.reddit.com/r/Remotion/comments/1uoqbrl/ — Building a consistent animation style with Claude Code
29. https://old.reddit.com/r/aivideo/comments/1lissfn/launch_videos_used_to_cost_300k/
30. https://www.reddit.com/r/AfterEffects/ — r/AfterEffects (post id 1v1rj4i, "tools nobody plans to maintain", 218 u)

X (via fxtwitter API; Nitter dead, xcancel 451):
31. https://x.com/sinaatalay/status/2109045945149395421 — ManimGX announcement
32. https://twitter.com/photon_hq/status/2046656633749860430 — photon_hq (referenced by HN 47854877)

Blogs and docs:
33. https://kiln.tech/blog/we_made_our_launch_video_in_claude_code
34. https://adithyan.io/blog/codex-text-effects-toolchain
35. https://robotostudio.com/blog/how-to-use-remotion-agent-skills-with-claude-code
36. https://robotostudio.com/blog/hyperframes-slop-fix
37. https://www.remotion.dev/skills
38. https://github.com/heygen-com/hyperframes
39. https://github.com/memex-lab/product-launch-video-skill
40. https://github.com/SupercmoHQ/superCMO-skills
41. https://cliphou.se/benchmark/
42. https://samsonaligba.com/video-compiler-for-agents-and-humans

dev.to:
43. https://dev.to/keyframes/i-mapped-15-mcp-servers-that-let-claude-code-drive-premiere-resolve-and-final-cut-my-reels-still-22cd
44. https://dev.to/dandan_wu_d4296173d9a3f9f/how-i-built-a-deterministic-markdown-to-video-compiler-with-nextjs-zod-and-remotion-1jgk
45. https://dev.to/maiminso/how-we-cut-remotion-tts-iteration-costs-by-80-with-content-addressed-partial-scene-caching-2ion
46. https://dev.to/kael_studioph/one-remotion-scene-three-sizes-169-916-and-11-without-cropping-27cd
47. https://dev.to/dhivakar1010/my-app-promo-videos-are-100-code-even-the-music-1ena
48. https://dev.to/skillselion/the-remotion-skill-for-claude-code-why-your-css-fade-will-not-render-and-where-the-rule-lives-1d61
