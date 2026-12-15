# Remotion — Deep Research

Research date: 2026-12-15. Primary sources first (official docs, GitHub, official blog). Secondary sources marked. Every factual claim carries a source URL; analysis/opinion is labeled **Analysis**.

---

## Summary

- Remotion is a React-based programmatic video framework: you write React components, Remotion renders them frame-by-frame into real MP4/WebM/GIF files. Tagline: "🎥 Make videos programmatically with React" ([GitHub README](https://github.com/remotion-dev/remotion)).
- Maturity: 79.6k stars, 7.0k forks, 43,447 commits, ~1,200 pages of docs ([GitHub README](https://github.com/remotion-dev/remotion)). Latest release v4.0.550, published 14 Dec 2026; releases ship roughly weekly with 20+ PRs each ([GitHub Releases](https://github.com/remotion-dev/remotion/releases)).
- Version state: current line is 4.0.x; **Remotion 5.0 is announced but not yet released**, with a public migration doc listing breaking changes ([v5.0 migration](https://www.remotion.dev/docs/5-0-migration)).
- License: **source-available, NOT OSI open source**. Free License for individuals, teams ≤3 people, non-profits and evaluators; anyone else needs a paid Company License (Creators $25/mo/seat, Automators $0.01/render with $100/mo minimum, Enterprise from $500/mo) ([License FAQ](https://www.remotion.dev/docs/license/faq), [License page](https://www.remotion.dev/license)). Feature parity between free and paid: "There is no difference in functionality" ([License FAQ](https://www.remotion.dev/docs/license/faq)).
- Strategic center of gravity in 2026 is **AI agents**: "Remotion now has Agent Skills and it has become the default way people make videos with Remotion" (Jonny Burger, 11 Nov 2026) ([official blog](https://www.remotion.dev/blog/make-videos-programmatically-interactively-and-agentically)).
- Headline positioning: "Make videos agentically / interactively / programmatically" ([GitHub README](https://github.com/remotion-dev/remotion)).

---

## Architecture

### Core model

- The core idea: "Remotion gives you a frame number and a blank canvas, to which you can render anything you want using React. A video is a function of images over time." ([The core idea](https://www.remotion.dev/docs/idea))
- A video has exactly 4 properties: `width`, `height`, `durationInFrames`, `fps`. First frame is `0`, last is `durationInFrames - 1` ([The core idea](https://www.remotion.dev/docs/idea)).
- A **Composition** = React component + video metadata, registered in `src/Root.tsx` via `<Composition id durationInFrames fps width height component />` ([The core idea](https://www.remotion.dev/docs/idea)).
- State is frame-derived, never time-driven: `useCurrentFrame()` returns the current frame; `useVideoConfig()` returns fps/duration/width/height ([interpolate docs](https://www.remotion.dev/docs/interpolate)).
- **Timeline primitive** is `<Sequence>` with `from`, `durationInFrames`, `trimBefore`, `loop`, `playbackRate`, `freeze`, `premountFor`; sequences nest and cascade (child at `from=30` inside `from=60` starts at 90). Children of a Sequence get a shifted frame clock ([`<Sequence>` docs](https://www.remotion.dev/docs/sequence)).
- Note: docs now say direct `<Sequence>` usage "is not recommended anymore" — new code uses `Interactive.create()` wrappers or `<Track>` so Studio shows a single timeline layer ([`<Sequence>` docs](https://www.remotion.dev/docs/sequence)).

### Animation primitives

- `interpolate(frame, inputRange, outputRange, options)` — multi-keyframe range mapping with `extrapolateLeft/Right` (`extend` | `clamp` | `wrap` | `identity`), `easing`, **per-segment easing arrays** (v4.0.462), `output: 'perceptual-scale'` for visually-linear scale (v4.0.490), CSS transform-string outputs (scale/translate/rotate/transform-origin), `Easing.step1` for discrete string/boolean switching (v4.0.509/530), and `posterize` for stepped/stop-motion sampling (v4.0.470) ([interpolate docs](https://www.remotion.dev/docs/interpolate)).
- `spring({frame, fps, from, to, config, delay, durationInFrames})` — physics-based animation with `mass` (default 1), `damping` (default 10), `stiffness` (default 100), `overshootClamping`. Ported from Reanimated 2 ([spring docs](https://www.remotion.dev/docs/spring)).
- `spring()` + `interpolate()` compose: spring drives 0→1, interpolate maps that to pixels ([interpolate docs](https://www.remotion.dev/docs/interpolate)).

### How rendering works

- Rendering engine is **Node.js/Bun**: `bundle()` → `selectComposition()`/`getCompositions()` → `renderMedia()` / `renderStill()` / `renderFrames()` / `stitchFramesToVideo()` ([Server-Side Rendering overview](https://www.remotion.dev/docs/ssr)).
- `renderMedia()` opens **headless Chrome** (`chromeMode: 'headless-shell'` default, or `'chrome-for-testing'` for GPU on Linux), serves the Webpack bundle over a local port, seeks the composition to each frame, captures screenshots (`imageFormat: 'jpeg'` default, `png` for transparency), then encodes with a **bundled FFmpeg + Rust compositor binary** (no FFmpeg install needed since v3.3/v4.0) ([renderMedia() docs](https://www.remotion.dev/docs/renderer/render-media), [Remotion 4.0 blog](https://www.remotion.dev/blog/4-0)).
- Parallelism: `concurrency` defaults to half the CPU threads capped at 8; "parallel encoding" renders frames and encodes video simultaneously; `slowestFrames` returned for profiling ([renderMedia() docs](https://www.remotion.dev/docs/renderer/render-media)).
- Async assets inside components are held with `delayRender()` / continued with `continueRender()`, with a per-call timeout (default 30s) ([renderMedia() docs](https://www.remotion.dev/docs/renderer/render-media), [timeout docs](https://www.remotion.dev/docs/timeout)).
- **Distributed render target matrix**: local CLI, Node API, **AWS Lambda** (splits frames across up to 200 concurrent Lambdas; official claims: 80s video in 15s, 2h video in 12min, cost from $0.01/min) ([Lambda page](https://www.remotion.dev/lambda)), Vercel Sandbox, Google Cloud Run, GitHub Actions (`npx remotion render` in a workflow), Docker, Azure Container Apps, Cloudflare Containers ([SSR overview](https://www.remotion.dev/docs/ssr)).
- Lambda render speed was a specific engineering focus: seamless AAC chunk concatenation removed a final re-encode step in v4.0.130 (["Lambda renders are now faster"](https://www.remotion.dev/blog/faster-lambda)).
- Newer path: **client-side rendering** via `@remotion/web-renderer` (`renderMediaOnWeb()`, WebGPU/WebGL2/2D effect backends) — appears in the official automation/license API list ([License FAQ](https://www.remotion.dev/docs/license/faq)). In Remotion 5.0 WebGL/WebGPU become enabled by default during rendering ([v5.0 migration](https://www.remotion.dev/docs/5-0-migration)).

### Remotion Studio (preview/edit loop)

- Studio = interactive preview + timeline + props editor + Render Button; props can be defined with a **Zod schema** so they are type-safe and editable graphically; renders triggered in Studio are trackable from the CLI ([Remotion 4.0 blog](https://www.remotion.dev/blog/4-0)).
- Studio is deployable as a static site (`npx remotion bundle`), and the deployed URL is itself renderable: `npx remotion render https://…` with `--props` (["You can now deploy the Remotion Studio"](https://www.remotion.dev/blog/deployable-studio)).
- 2026 additions: Studio is "fully interactive" — select, drag, trim, crop elements ([official blog](https://www.remotion.dev/blog/make-videos-programmatically-interactively-and-agentically)); plus timeline markers, keyframes, OpenTimelineIO import/export, Elements browser ([Studio docs](https://www.remotion.dev/docs/studio)).

### Licensing mechanics (important for us)

- "Automation" = any code calling `renderMedia()`, `renderStill()`, Lambda/CloudRun/Vercel/Web render APIs, `npx remotion render`, or embedding `<Player>` — those users fall under paid "Remotion for Automators" ($0.01/render, $100/mo min) ([License FAQ](https://www.remotion.dev/docs/license/faq)).
- Seats are per human using Remotion (including people prompting AI agents); "No Seat is needed for: AI agents" ([License FAQ](https://www.remotion.dev/docs/license/faq)).
- Allowed: LLM services that generate Remotion code and render it, where end users cannot upload their own Remotion projects ([License FAQ](https://www.remotion.dev/docs/license/faq)).
- Telemetry: client-side rendering sends telemetry by default and it cannot be disabled; server-side telemetry is voluntary for Free/Creators today but **mandatory for Automators in 5.0** ([License FAQ](https://www.remotion.dev/docs/license/faq), [v5.0 migration](https://www.remotion.dev/docs/5-0-migration)).
- Explicit self-description: "Remotion is source-available software, but it is not open source software according to the OSI definition" ([License FAQ](https://www.remotion.dev/docs/license/faq)).

---

## Ecosystem & AI angle

### Agent Skills (the 2026 story)

- Remotion ships official **Agent Skills** installable via `npx remotion skills add`, `npx skills add remotion-dev/skills`, or `gh skill install remotion-dev/skills`; `npx create-video@latest --skills` installs them at scaffold time. Source lives in `packages/skills` in the repo ([Agent Skills docs](https://www.remotion.dev/docs/agents/skills), [GitHub README](https://github.com/remotion-dev/remotion)).
- Skill set: `/remotion-best-practices`, `/remotion-create`, `/remotion-markup`, `/remotion-studio`, `/remotion-render`, `/remotion-maps`, `/remotion-elements`, `/remotion-captions`, `/remotion-saas`, `/remotion-interactivity`, `/remotion-docs` (docs-as-Markdown lookup), `/remotion-license` (can open Stripe Checkout via MCP/WebMCP), `/remotion-upgrade`, `/remotion-multimedia` ([Agent Skills docs](https://www.remotion.dev/docs/agents/skills)).
- Official **agent plugins** exist for Claude Code, Codex (ChatGPT desktop), Grok Build, GitHub Copilot CLI, Kimi Code, MiniMax Code — each bundles the skills ([Plugins docs](https://www.remotion.dev/docs/agents/plugins)).
- Getting-started flow is agent-first: docs tell you to open the project in Claude Code/Codex/OpenCode and use prompts like `/remotion-create Make me a promo video for a record store`, then `/remotion-studio` to preview ([Your first video](https://www.remotion.dev/docs/your-first-video)).
- Install snippet the docs give agents verbatim: `npx -y skills@latest add remotion-dev/skills -g -y` then "use them to create a video" ([Installation](https://www.remotion.dev/docs)).

### Prompt → video

- Official **Prompt Showcase**: community videos built with Remotion Skills + Claude Code/Codex/OpenCode, each entry is a prompt with a rendered result (e.g. "News article headline highlight", "Travel Route on Map with 3D landmarks", "Product Demo for Presscut", "Launch Video on X", "Bar + Line Chart (combined)") ([Prompt Showcase](https://remotion.dev/prompts)).
- Official templates aimed at AI video products: **Prompt to Motion Graphics SaaS Starter Kit**, **Prompt to Video**, **AI Video** (with optional OpenRouter generation), plus Render Server (Express), Three.js, TikTok, Audiogram, Stargazer, Recorder, Overlay, Code Hike ([Templates](https://www.remotion.dev/templates), [v4.0.550 release notes](https://github.com/remotion-dev/remotion/releases)).
- AI-adjacent packages: `@remotion/captions` (incl. Whisper CLI transcription, WebVTT export), `@remotion/whisper-webgpu`, LLM-friendly docs fetch skill ([v4.0.550 release notes](https://github.com/remotion-dev/remotion/releases), [Agent Skills docs](https://www.remotion.dev/docs/agents/skills)).

### Asset/component ecosystem

- **Elements**: shareable "reusable video components" from Element libraries, browsable inside Studio and installable via `remotion elements add-library` ([v4.0.547/v4.0.550 release notes](https://github.com/remotion-dev/remotion/releases)).
- **Effects catalog**: 100+ drag-into-Studio effects (blur, glow, halftone, film burn, chromatic aberration, shatter, lightning, rain/snow, LUT color grading) with WebGPU → WebGL2 → 2D backend fallback ([Effects catalog](https://www.remotion.dev/effects), [renderMedia `preferredEffectBackend`](https://www.remotion.dev/docs/renderer/render-media)).
- **Transitions catalog**: 23 presentation functions for `<TransitionSeries>` (fade, slide, wipe, filmBurn, cube, crossZoom, zoomBlur, ripple, bookFlip…) ([Transitions catalog](https://remotion.dev/transitions)).
- Multimedia stack: Remotion sponsored and now recommends **Mediabunny** (MPL-2.0) as the web multimedia toolkit, phasing out its own Media Parser/WebCodecs ([Mediabunny blog](https://www.remotion.dev/blog/mediabunny)).

---

## Community usage patterns

- **Personalized/templated video at scale** is the canonical commercial use: YARX renders personalized marathon finisher videos for hundreds of attendees by calling Remotion from C# on fleets of VMs (they migrated from FFmpeg because overlay animation was too limited) ([YARX success story](https://www.remotion.dev/success-stories/yarx)).
- **Product launch/demo videos**: Typeframes (text-to-product-video SaaS) uses `<Player>` for real-time preview and Lambda for rendering; "Remotion is pretty much the magic behind the curtain" ([Typeframes success story](https://www.remotion.dev/success-stories/typeframes)).
- **Short-form AI video businesses built on Remotion**: Submagic ($1M ARR in 3 months), AIVideo.com ($1M/yr), Revid.ai ($1M ARR in 15 months), Crayo.ai (~$6M/yr) — all listed as Remotion users by the company (["Making a million dollars with Remotion"](https://www.remotion.dev/success-stories/a-million-dollars)).
- **Event/brand asset pipelines**: Shortvid.io open-source compositions for conference announcement videos (used by Devfest Nantes); MakeStories exports Web Stories to MP4 with sub-minute render times ([Shortvid](https://www.remotion.dev/success-stories/shortvid), [MakeStories](https://www.remotion.dev/success-stories/makestories)).
- **Data-driven videos**: `calculateMetadata()` lets a composition fetch data, then adjust duration/resolution/props before rendering — the docs have a dedicated "Parameterized rendering" section ([Remotion 4.0 blog](https://www.remotion.dev/blog/4-0)).
- **CI rendering**: official docs show a GitHub Actions workflow that runs `npx remotion render MyComp out/video.mp4` with `--props` from workflow inputs and uploads the artifact ([SSR overview](https://www.remotion.dev/docs/ssr)).
- **2026 agent-era usage (secondary, Hacker News)**: Show HN posts include FreeMotion (browser Remotion editor that complains "the feedback loop felt broken… prompt, copy code, set up a local Node environment… just to see a 5-second preview" and "LLMs usually generate generic CSS") ([HN item](https://news.ycombinator.com/item?id=46732672)), VibeKnow (document→explainer-video agent) ([HN search](https://hn.algolia.com/api/v1/search?query=remotion&tags=story)), Autolectures (lecture videos from prompts) ([HN search](https://hn.algolia.com/api/v1/search?query=remotion&tags=story)), and a full video edit done with Codex + Remotion ([HN search](https://hn.algolia.com/api/v1/search?query=remotion&tags=story)).
- **Analysis**: the recurring community friction points are (a) local environment setup before first preview, (b) LLM output looking "generic CSS", (c) preview latency. Any competitor/skill that shortens prompt→preview wins mindshare — this is exactly the gap our Blender-MCP skill must not repeat.

---

## Creative techniques

What makes Remotion output look premium (all cited):

1. **Clamped, eased interpolation as the default idiom** — `extrapolateLeft/Right: 'clamp'` plus `Easing.bezier(...)` per segment; multi-keyframe arrays for in/out fades ([interpolate docs](https://www.remotion.dev/docs/interpolate)).
2. **Spring physics instead of linear ramps** — overshoot/bounce by default (`damping: 10`), tuned via `mass`/`stiffness`, `durationInFrames` to stretch a spring to an exact length ([spring docs](https://www.remotion.dev/docs/spring)).
3. **Staggered delays** — same animation offset per instance (`frame - delay`, `spring({delay})`) to build trails and explosions; the official Apple-fireworks tutorial layers `<Move delay>`, `<Trail amount>` and `<Explosion>` wrappers and a `<Freeze>`-based slow-motion remap for speed ramps ([Learn: Apple fireworks](https://www.remotion.dev/learn/apple-wow)).
4. **Transitions as named presentations** — `<TransitionSeries>` with `linearTiming()` + easing, 23 built-in presentations (filmBurn, crossZoom, zoomBlur…) rather than hand-rolled crossfades ([Transitions catalog](https://remotion.dev/transitions)).
5. **Motion blur & temporal effects** — `@remotion/motion-blur` (`<Trail>`, `<CameraMotionBlur>`, `HtmlInCanvasMotionBlur`) added in v3.3 ([Remotion 3.3 blog](https://www.remotion.dev/blog/3-3)).
6. **Post-processing effects stack** — the `@remotion/effects` catalog (glow, light leaks, grain/noise, halftone, chromatic aberration, vignette, LUT grading) draggable into Studio, accelerated via WebGPU/WebGL2 ([Effects catalog](https://www.remotion.dev/effects), [renderMedia docs](https://www.remotion.dev/docs/renderer/render-media)).
7. **Typography discipline** — `@remotion/layout-utils` `fitText()`/`measureText()`/`fillTextBox()` for text that must fit boxes at any resolution (font-load validation becomes strict in 5.0) ([v5.0 migration](https://www.remotion.dev/docs/5-0-migration)).
8. **Path animation** — `@remotion/paths`: `evolvePath()`, `interpolatePath(s)`, `getPointAtLength()` for drawn-on SVG routes (map/route animations are a top Prompt Showcase category) ([Remotion 3.3 blog](https://www.remotion.dev/blog/3-3), [Prompt Showcase](https://remotion.dev/prompts)).
9. **Stepped/stop-motion feel via `posterize`** — quantize input frames inside `interpolate()` for a hand-animated cadence ([interpolate docs](https://www.remotion.dev/docs/interpolate)).
10. **Composable wrapper components as the style system** — animations are React components wrapping children (`<Move>`, `<Shrinking>`, `<Trail>`), applied inside-out; "everything is very composable" ([Learn: Apple fireworks](https://www.remotion.dev/learn/apple-wow)).

---

## Remotion vs a Blender-based pipeline (conceptual)

**Analysis** (no source needed for reasoning; facts cited above):

| Dimension | Remotion (React → headless Chrome) | Blender (scene graph → Cycles/Eevee via MCP) |
|---|---|---|
| Rendering substrate | DOM/CSS/SVG/Canvas/WebGL pixels captured per frame ([renderMedia docs](https://www.remotion.dev/docs/renderer/render-media)) | 3D scene, shaders, physics, real lighting/camera |
| Text & layout | Native CSS layout, `fitText()`, web fonts — strongest for typography-heavy motion graphics ([v5.0 migration](https://www.remotion.dev/docs/5-0-migration)) | Text objects/curves work but layout is manual and verbose |
| Preview loop | Studio: millisecond-scale React re-render, interactive scrubbing ([Studio docs](https://www.remotion.dev/docs/studio)) | Viewport/playblast; heavy scenes preview slowly |
| Scale-out | Trivial: frames are independent, so Lambda distributes 200× ([Lambda page](https://www.remotion.dev/lambda)) | Blender headless (`-b`) can also chunk frames, but no packaged scheduler |
| Agent ergonomics | JSX is flat, declarative, schema-validatable (Zod props); official skills/plugins ([Plugins docs](https://www.remotion.dev/docs/agents/plugins)) | Python/bpy scripts + object state; harder for an LLM to hold a whole scene in context |
| Realism ceiling | 2D/2.5D/Three.js — no path tracing, no real materials | Physically-based render, volumetrics, motion blur in-engine |
| Licensing | Source-available; paid for companies >3 people or automations ([License FAQ](https://www.remotion.dev/docs/license/faq)) | GPL — free for any use |
| Verdict | Remotion wins for UI/launch/data/typography videos and agent iteration speed | Blender wins for 3D product shots, camera moves, lighting, cinematic look |

**Analysis**: the two are complementary, not competing. A Blender-MCP video skill should steal Remotion's *contract* (frame-as-function, composition metadata, sequence timing, spring/interpolate vocabulary, skill-per-phase structure) while keeping Blender's *renderer* (real 3D). Remotion's own docs concede the gap direction: they integrate `@remotion/three` for 3D rather than pretending DOM can do it ([GitHub README](https://github.com/remotion-dev/remotion)).

---

### Source index (distinct URLs)

1. https://github.com/remotion-dev/remotion
2. https://github.com/remotion-dev/remotion/releases
3. https://www.remotion.dev/license
4. https://www.remotion.dev/docs/license/faq
5. https://www.remotion.dev/docs/idea
6. https://www.remotion.dev/docs/interpolate
7. https://www.remotion.dev/docs/spring
8. https://www.remotion.dev/docs/sequence
9. https://www.remotion.dev/docs/ssr
10. https://www.remotion.dev/docs/renderer/render-media
11. https://www.remotion.dev/docs/studio
12. https://www.remotion.dev/docs/5-0-migration
13. https://www.remotion.dev/docs/agents/skills
14. https://www.remotion.dev/docs/agents/plugins
15. https://www.remotion.dev/docs/your-first-video
16. https://www.remotion.dev/docs
17. https://www.remotion.dev/docs/create-videos-with-code
18. https://www.remotion.dev/blog
19. https://www.remotion.dev/blog/make-videos-programmatically-interactively-and-agentically
20. https://www.remotion.dev/blog/4-0
21. https://www.remotion.dev/blog/faster-lambda
22. https://www.remotion.dev/blog/deployable-studio
23. https://www.remotion.dev/blog/mediabunny
24. https://www.remotion.dev/blog/3-3
25. https://www.remotion.dev/templates
26. https://remotion.dev/prompts
27. https://www.remotion.dev/success-stories
28. https://www.remotion.dev/success-stories/a-million-dollars
29. https://www.remotion.dev/success-stories/typeframes
30. https://www.remotion.dev/success-stories/yarx
31. https://www.remotion.dev/success-stories/shortvid
32. https://www.remotion.dev/success-stories/makestories
33. https://www.remotion.dev/lambda
34. https://www.remotion.dev/effects
35. https://remotion.dev/transitions
36. https://www.remotion.dev/learn/apple-wow
37. https://www.remotion.dev/showcase
38. https://news.ycombinator.com/item?id=46732672
39. https://hn.algolia.com/api/v1/search?query=remotion&tags=story

---

## Takeaways for our Blender-MCP video skill

1. **Adopt the frame-as-function contract verbatim.** Every element in our scene spec must be a pure function of `frame` (Blender: evaluate drivers/keyframes at `frame` before render), with explicit `width/height/fps/durationInFrames` composition metadata and schema-validated props — this is what makes renders deterministic, parallelizable, and agent-verifiable ([Remotion core idea](https://www.remotion.dev/docs/idea), [interpolate docs](https://www.remotion.dev/docs/interpolate)).
2. **Ship one skill per phase, mirroring Remotion's skill split**: `/editit-create` (decompose → scene spec), `/editit-markup` (scene/construction best practices), `/editit-render` (Blender CLI/MCP render + progress), `/editit-preview` (fast playblast), `/editit-docs` (lookup). Remotion proved this pattern is "the default way people make videos" in 2026 ([Agent Skills docs](https://www.remotion.dev/docs/agents/skills), [official blog](https://www.remotion.dev/blog/make-videos-programmatically-interactively-and-agentically)).
3. **Make preview latency the top feature.** Community pain is prompt→preview friction ([HN item](https://news.ycombinator.com/item?id=46732672)). Our skill needs a one-command low-res playblast/render of a single frame or short range before any full render — the Blender analog of the Studio Render Button and `renderStill()` ([Studio docs](https://www.remotion.dev/docs/studio), [SSR overview](https://www.remotion.dev/docs/ssr)).
4. **Expose timing vocabulary in the scene JSON**: `sequence(from, durationInFrames)`, `interpolate(keyframes, easing, clamp)`, `spring(mass, damping, stiffness, delay)`, plus named transitions (fade/slide/wipe/filmBurn). Give the agent these primitives instead of raw F-curve handles — Remotion's catalogs (23 transitions, 100+ effects) are what make agent output look premium ([Transitions catalog](https://remotion.dev/transitions), [Effects catalog](https://www.remotion.dev/effects), [spring docs](https://www.remotion.dev/docs/spring)).
5. **Design render targets early: local first, distributed second, CI always.** Provide `render one frame`, `render frame range`, `render full → MP4` as separate bounded commands with progress + cancellation (`cancelSignal` pattern), and a GitHub-Actions-style documented path — plus remember the license lesson: keep our skill's own outputs unencumbered and never copy Remotion source (source-available, not OSI open source) ([renderMedia docs](https://www.remotion.dev/docs/renderer/render-media), [SSR overview](https://www.remotion.dev/docs/ssr), [License FAQ](https://www.remotion.dev/docs/license/faq)).
