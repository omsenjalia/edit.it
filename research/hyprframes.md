# HyprFrames — Deep Research

Date: 2026-12-15 · Researcher: subagent (edit.it tooling survey)

## 1. Identification verdict

**"HyprFrames" (exact spelling) is NOT a video/motion-graphics tool. No such tool exists under that name.** The user almost certainly means **HyperFrames** by HeyGen — an open-source AI video editor / HTML→MP4 motion-graphics framework (105k GitHub stars). This report treats HyperFrames as the intended subject (Section 2) and briefly documents what the exact spelling actually returns (Section 3).

### Search evidence for the exact spelling "HyprFrames"

| Search run | Result |
|---|---|
| `websearch` tool ("HyprFrames", "'Hypr Frames' motion graphics") | Tool unavailable: HTTP 402 (search integration not paid/active this session) |
| GitHub repository search `hyprframes` | 4 repos, **all Linux Hyprland window-manager border plugins, none video-related**: [deepstaria/hyprframes-plugin](https://github.com/deepstaria/hyprframes-plugin) (5 stars, "change hyprland border shape"), [NeuronixOS/hyprframes](https://github.com/NeuronixOS/hyprframes) (0 stars, PNG window-border slicer), [hyprCore-Linux/hyprframes](https://github.com/hyprCore-Linux/hyprframes) (0 stars, same plugin), [maxmillion021/hyprframe](https://github.com/maxmillion021/hyprframe) (0 stars, shell config) |
| GitHub repository search `"hypr frames"` (quoted) | 0 results |
| GitHub repository search `hyprframe` | 7 repos, rest also Hyprland-related ([EduuG/HyprFrame](https://github.com/EduuG/HyprFrame) title bars, [raluvy95/hyprframe.lua](https://github.com/raluvy95/hyprframe.lua) config lib, [iabarcelona2025/hyprframe_v2](https://github.com/iabarcelona2025/hyprframe_v2) JS) |
| GitHub issues search `hyprframes in:title,body` | 0 results |
| npm registry search `hyprframes` | **0 packages** (https://registry.npmjs.org/-/v1/search?text=hyprframes) |
| PyPI `pypi.org/pypi/hyprframes/json` | 404 — no package |
| npm registry search `hyperframes` | 245 packages; #1 = `hyperframes` "Make videos with code and AI agents: write HTML, render MP4. Open source." |
| DuckDuckGo (html + lite) | Bot challenge page, no results returned |
| Bing, Google, Brave, Ecosia, Startpage, Mojeek, searx.be | Blocked: irrelevant fallback results / 403 / 429 / captcha / JS challenge |
| Reddit `search.json?q=hyprframes`, Product Hunt search | HTTP 403 both |
| Hacker News Algolia `search?query=hyperframes` | 55 hits, **0 hits for "hyprframes"** — every hit is "HyperFrames" |

Conclusion: exact-name matches are exclusively Hyprland (Linux compositor) plugins. The only near-name tool that is a motion-graphics/product-video tool — and the one matching the research brief — is **HyperFrames**.

## 2. HyperFrames (the intended tool)

### 2.1 What it is

- **HeyGen's open-source AI video editor**, "for people and agents. Describe a video... and get a real project you can change down to the frame." Underneath: "a free, open-source framework (Apache 2.0) for turning HTML, CSS, JavaScript, media and seekable animations into deterministic MP4 videos." — https://github.com/heygen-com/hyperframes (README)
- Tagline: "Write HTML. Render video. Built for agents." No React required, no build step (`index.html` plays as-is). — https://github.com/heygen-com/hyperframes
- Repo: `heygen-com/hyperframes`, TypeScript, Apache-2.0, homepage https://hyperframes.studio — https://api.github.com/repos/heygen-com/hyperframes
- Created **2026-03-10**; Show HN posted 2026-04-16 ("Render Video from HTML via Chrome's BeginFrame API") — https://news.ycombinator.com/item?id=47797513

### 2.2 Activity / recency (as of 2026-12-15)

- **104,987 stars, 9,973 forks, 295 open issues, 236 watchers**; last push **2026-12-15** (same day) — https://api.github.com/repos/heygen-com/hyperframes
- npm `hyperframes` **v0.10.45**, published ~2026-12-14 via GitHub OIDC — https://registry.npmjs.org/hyperframes/latest
- **6,511,563 npm downloads** in the last month (2026-11-14 → 2026-12-13) — https://api.npmjs.org/downloads/point/last-month/hyperframes
- Ecosystem repos also active: [heygen-com/hyperframes-launches](https://github.com/heygen-com/hyperframes-launches) (771 stars, open-source compositions behind HeyGen's launch videos, updated 2026-10-04), [heygen-com/hyperframes-community-skills](https://github.com/heygen-com/hyperframes-community-skills) (346 stars, updated 2026-11-24).

### 2.3 Architecture

- **Authoring model:** a composition is an HTML file with timing data attributes — `data-composition-id`, `data-start`, `data-duration`, `data-track-index`, `data-volume` — plus media elements (`<video>`, `<audio>`, `<h1>`) and a paused GSAP timeline exposed as `window.__timelines`. — https://github.com/heygen-com/hyperframes (README "How It Works")
- **Animation adapters:** GSAP, CSS animations, Lottie, Three.js, Anime.js, WAAPI, or a custom frame adapter — all must be *seekable* (frame-accurate when scrubbed). — https://github.com/heygen-com/hyperframes
- **Render pipeline:** "The renderer seeks each frame in headless Chrome and encodes the result with FFmpeg, so the same input produces the same video." Driven via Chrome's BeginFrame API (not live playback): "HyperFrames asks the project for each exact frame instead of depending on live playback, so a slow machine does not drop moments from the finished video." — https://github.com/heygen-com/hyperframes · https://hyperframes.heygen.com/introduction
- **Packages (npm workspace):** `hyperframes` (CLI), `@hyperframes/core` (types, parsers, HTML generator, timing compiler, linter, runtime, frame adapters), `@hyperframes/engine` (Puppeteer + FFmpeg seekable capture), `@hyperframes/producer` (full capture/encode/audio-mix pipeline), `@hyperframes/studio` (browser editor UI), `@hyperframes/player`, `@hyperframes/shader-transitions` (WebGL), `@hyperframes/aws-lambda`, `@hyperframes/gcp-cloud-run`, `@hyperframes/inspector` (finds original HTML/CSS/GSAP lines behind an element, so an agent edits the right lines). — https://github.com/heygen-com/hyperframes · https://registry.npmjs.org/hyperframes/latest
- **Requirements:** Node.js ≥ 22.19 + FFmpeg; render locally, in Docker, `hyperframes cloud render`, or self-hosted AWS Lambda. — https://github.com/heygen-com/hyperframes
- **Determinism as a feature:** "same input, same frames, same output. Built for CI, regression tests"; repo keeps ~240 MB of golden `output.mp4` regression baselines via Git LFS. — https://github.com/heygen-com/hyperframes

### 2.4 How videos are made with it

Four entry paths — https://github.com/heygen-com/hyperframes:

1. **Studio in browser** (free, HeyGen account, built-in agent) — https://hyperframes.studio/agent
2. **Studio desktop app** (Mac/Windows/Linux, free plan) — https://hyperframes.studio/studio/download
3. **Coding agent / CLI** — install skills once, then prompt:
   ```bash
   npx skills add heygen-com/hyperframes   # "Core Skills"
   npx hyperframes init my-video
   npx hyperframes preview                 # live browser preview
   npx hyperframes render                  # MP4
   ```
4. **MCP connector** for Claude / ChatGPT / Grok (beta), listed in Claude's connector directory — https://claude.com/connectors/hyperframes-heygen

- **10 agent skills** ship with the repo. Core set: `/hyperframes` (render contract + work loop), `/hyperframes-cli`, `/hyperframes-registry` (~450 ready-made blocks installed as editable source), `/media-use` (music/SFX/images/voiceover/generate), `/reverse-any-video` (rebuild any MP4 as editable project, checked frame by frame), `/style-sampling` (5 proven series styles). On demand: `/figma`, `/slideshow`, `/remotion-to-hyperframes`, `/agent-wrapped`. — https://github.com/heygen-com/hyperframes
- Skills work in Claude Code, Codex, Cursor, Gemini CLI; installable as a plugin marketplace (`claude plugin marketplace add heygen-com/hyperframes`). — https://github.com/heygen-com/hyperframes
- **Catalog:** `npx hyperframes add flash-through-white` etc. — shader transitions, social overlays, charts, kinetic type, captions, maps, 3D, camera moves — https://hyperframes.heygen.com/catalog
- **frame.md:** a "design system, ready for video" — takes a web `design.md` and inverts it for the camera so an agent composes promos without guessing scale. — https://github.com/heygen-com/hyperframes · https://hyperframes.studio/design

### 2.5 Examples / showcase

- Official showcase: https://hyperframes.heygen.com/examples — script-based editing of talking-head video, captions, "remake any video", launch video from a website, faceless explainers, flat cartoon explainer, real-UI motion graphics from a 1969 newspaper page, 3D one-take trailer, kinetic 3D typography, Remotion project ported, generative motion design. — https://github.com/heygen-com/hyperframes (README gallery)
- **ADOPTERS.md production users:** HeyGen (video product surface), **tldraw** (automated PR-walkthrough videos with GSAP code diffs + narration), **TanStack** (short-form code demos), OptinMonster, reap.video (agent-first clipping/editing), Typeframe, THU-MAIC OpenMAIC, Mini Course Generator. — https://github.com/heygen-com/hyperframes/blob/main/ADOPTERS.md
- Downstream projects render *with* it: Jellypod **Cartoon Studio** ("renders via HyperFrames", 15 pts HN) — https://github.com/Jellypod-Inc/cartoon-studio ; **Revline** uses HyperFrames "as previewing and exporting engine" — https://tryrevline.com ; Minicut building an "Agentic editor (HyperFrames fork)" — https://news.ycombinator.com/item?id=50859500 ; community fork [Spymcconnector/hyperframes-studio-plus](https://github.com/Spymcconnector/hyperframes-studio-plus) (205 stars); Chinese-market pipeline [liangdabiao/hyperframes-fix](https://github.com/liangdabiao/hyperframes-fix) (249 stars).

### 2.6 Community sentiment

- **GitHub:** 105k stars in <9 months, 9,973 forks — extraordinary adoption; 295 open issues suggests heavy use with normal churn. — https://api.github.com/repos/heygen-com/hyperframes
- **Hacker News:** direct Show HN traction is thin (6 points, 0 comments — https://news.ycombinator.com/item?id=47797513), but it is **cited constantly as the category reference** by competitors: Tella ("Remotion and Hyperframes launched earlier this year with React and HTML-based motion graphics respectively" — https://news.ycombinator.com/item?id=50291424), Revline (engine), Tscaps, ManimGX ("Video as code took off with the Opus 5.5 release. People now make videos by writing code, with Remotion, HyperFrames and others" — https://news.ycombinator.com/item?id=50037852).
- **Practitioner comment (2026-12-14):** uses HyperFrames for product music videos; "doesn't use my actual app's HTML, but it's able to update itself very quickly. The result isn't pixel-perfect, but that can be helpful..." — https://news.ycombinator.com/item?id=50892341
- **DEV.to:** several reviews/tutorials, all low engagement (0–1 reactions), e.g. "HyperFrames Review: HeyGen's HTML-to-Video for AI Agents" — https://dev.to/andrew-ooo/hyperframes-review-heygens-html-to-video-for-ai-agents-170i
- **Channels:** Discord, X @HyperFrames_, YouTube @HyperFrames_Official — https://github.com/heygen-com/hyperframes
- Sentiment summary: overwhelmingly positive on adoption/stars; developer-forum buzz is smaller than the star count implies (star count likely boosted by agent-era GitHub culture), but real production adopters are verifiable in ADOPTERS.md.

### 2.7 Pricing

- **Framework:** Apache 2.0 — "no per-render fees or commercial-use thresholds." — https://github.com/heygen-com/hyperframes
- **Studio:** free plan (browser + app) with agent included; new web account gets up to **20,000 credits once**. **Pro: $25/month** — top video/image/voice/music models (HeyGen Video 1, Seedance 2.5, Lyria 3 Pro) + 25,000 credits/month. — https://github.com/heygen-com/hyperframes (README) · https://hyperframes.studio/pricing
- **Sharing:** free plan = 5 review projects per workspace. — https://github.com/heygen-com/hyperframes

### 2.8 Genuinely novel vs repackaged

Repackaged (same as Remotion/Revideo/Motion-Canvas class):
- Headless-Chrome frame capture + FFmpeg encode is the established "web → video" pipeline; HyperFrames itself says it "is inspired by Remotion. Both tools render video with headless Chrome and FFmpeg." — https://github.com/heygen-com/hyperframes
- Timeline data-attributes + track indexes = a conventional NLE model re-expressed in HTML.

Genuinely novel / differentiated:
1. **Plain-HTML, no-build authoring** aimed squarely at LLMs — "agents already write HTML, and the CLI is non-interactive by default." Remotion's React/bundler model is the incumbent bet; HyperFrames' is HTML. — https://github.com/heygen-com/hyperframes
2. **BeginFrame-driven deterministic seek** instead of wall-clock playback, plus golden-MP4 regression tests — QA infrastructure unusual in this space. — https://news.ycombinator.com/item?id=47797513 · https://github.com/heygen-com/hyperframes
3. **Skills-as-distribution:** 10 first-party agent skills, a plugin marketplace, a 450-block catalog installable into any agent, an MCP connector, and an "inspector" that maps rendered pixels back to source lines. This packaging — not the renderer — is the moat. — https://github.com/heygen-com/hyperframes
4. **Editable project, not a black box:** output is a folder of HTML/CSS/JS any tool can re-edit; `/reverse-any-video` rebuilds existing MP4s into that format. — https://hyperframes.heygen.com/introduction

### 2.9 The other "hyprframes" (for the record)

All exact-name matches are Hyprland (Wayland compositor) plugins that draw PNG image borders around windows — e.g. NeuronixOS/hyprframes: "21-patch frame" PNG border slicer built as a C++ Hyprland plugin, `hyprctl dispatch hyprframesreload`. Zero relation to video. — https://github.com/NeuronixOS/hyprframes

## 3. Takeaways for our Blender-MCP video skill

1. **HyperFrames is the default competitor for any 2D motion-graphics job.** An agent writes HTML+GSAP and gets an MP4 in minutes for free; our skill must only claim jobs HTML cannot do — true 3D, physics, volumetrics, camera work, photoreal lighting. Position Blender MCP as the 3D/render engine, not the general video tool. — https://github.com/heygen-com/hyperframes
2. **Steal their production loop.** Their skills teach: plan → write valid source → **lint** → preview → render, with a machine-checkable "render contract." Our Blender skill needs the same: a scene linter/validator (objects, keyframes, frame range, output settings) before any render starts. — https://github.com/heygen-com/hyperframes
3. **Adopt deterministic QA.** They keep golden MP4s and compare frame-by-frame; `/reverse-any-video` verifies rebuilds "frame by frame against the original." We can do this cheaply in Blender: fixed seeds, pinned frame ranges, render reference stills, diff against baselines. — https://github.com/heygen-com/hyperframes
4. **Ship as skills + MCP, exactly like they did.** `npx skills add`-style install, `.agents/plugins/marketplace.json`, plus an MCP connector for chat clients — proven distribution model; our Blender skill should mirror it (marketplace manifest + one-command install + `look`/render tools exposed over MCP). — https://github.com/heygen-com/hyperframes
5. **Address the known objection: "Blender is heavy and slow to render."** A competitor's HN post states it bluntly (ManimGX: "You can use something like Blender, but it's heavy to install and slow to render"). Our differentiators must be headless/incremental renders, containerized MCP setup, and quick preview-quality stills before full renders. — https://news.ycombinator.com/item?id=50037852

Bonus: their `hyperframes-launches` repo publishes the actual compositions behind HeyGen's product launch videos — free reference material for what a "product launch video" structure looks like. — https://github.com/heygen-com/hyperframes-launches

## 4. Sources

- https://github.com/heygen-com/hyperframes (README, ADOPTERS.md, skills/, LICENSE — main source)
- https://api.github.com/repos/heygen-com/hyperframes (stars/forks/dates/license/topics)
- https://registry.npmjs.org/hyperframes/latest (v0.10.45, deps, keywords)
- https://api.npmjs.org/downloads/point/last-month/hyperframes (6.5M/month)
- https://registry.npmjs.org/-/v1/search?text=hyprframes (0 results) · https://registry.npmjs.org/-/v1/search?text=hyperframes (245 results)
- https://api.github.com/search/repositories?q=hyprframes (4 non-video repos) · https://github.com/search?q=hyprframes&type=repositories
- https://github.com/NeuronixOS/hyprframes · https://github.com/deepstaria/hyprframes-plugin (exact-name matches, Hyprland only)
- https://pypi.org/pypi/hyprframes/json (404)
- https://hyperframes.heygen.com/introduction (what it is, frame-seek render)
- https://hyperframes.heygen.com/catalog/blocks/data-chart · https://hyperframes.heygen.com/examples · https://hyperframes.heygen.com/pricing
- https://claude.com/connectors/hyperframes-heygen (MCP connector)
- https://news.ycombinator.com/item?id=47797513 (Show HN, BeginFrame API)
- https://news.ycombinator.com/item?id=50291424 (Tella citing Remotion/HyperFrames) · https://news.ycombinator.com/item?id=50037852 (ManimGX, Blender-heavy claim) · https://news.ycombinator.com/item?id=50380012 (Revline uses HyperFrames as engine) · https://news.ycombinator.com/item?id=47871828 (Cartoon Studio renders via HyperFrames) · https://news.ycombinator.com/item?id=50892341 (practitioner comment)
- https://dev.to/andrew-ooo/hyperframes-review-heygens-html-to-video-for-ai-agents-170i (DEV.to review)
- https://github.com/heygen-com/hyperframes-launches · https://github.com/heygen-com/hyperframes-community-skills · https://github.com/Spymcconnector/hyperframes-studio-plus · https://github.com/liangdabiao/hyperframes-fix (ecosystem)

### Search limitations (disclosed)

The `websearch` tool returned HTTP 402 all session; DuckDuckGo, Google, Bing, Brave, Ecosia, Startpage, Mojeek, searx.be, Reddit, and Product Hunt all blocked automated fetches (captcha/403/429). X/Twitter search could not be queried unauthenticated. Conclusions rest on GitHub + npm + PyPI + Hacker News + DEV.to APIs, which covered every registry and forum named in the brief except X and Reddit (both blocked).
