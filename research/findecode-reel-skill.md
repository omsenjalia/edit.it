# FinDecode-Reel-Skill — Research Report

Date: 2026-12-16 · Task: locate + analyze "FinDecode-Reel-Skill" for edit.it Flow A steal list.

## 1. Location Verdict

**FOUND — local disk, inside this repo:**

`C:\Users\Om Senjalia\Desktop\edit.it\FinDecode-Reel-Skill\`

Not in MaksZeD/motion-remix, not on GitHub. User dropped the folder into the project root.

### Search evidence (all queries + results)

| # | Query | Result |
|---|---|---|
| 1 | GitHub API tree `repos/MaksZeD/motion-remix/git/trees/HEAD?recursive=1` | Full tree returned (46 entries: `art/`, `*.py`, `remix.ipynb`). No "FinDecode", no skill folder. `truncated:false`. |
| 2 | GitHub repo search `search/repositories?q=FinDecode` | 5 hits, all unrelated: `LANGOWweb/findecode` (TypeScript web app), `Kishore-mp45/FINDECODE_GDG` (empty), `sayanchaudhuri14/findecode-newsletter` (SEBI/RBI newsletter), `GD1023/FinDecode` + `Vedang12345/FinDecode` (Java, BSD). None is a reel skill. |
| 3 | GitHub code search `search/code?q=FinDecode+reel+skill` | HTTP 401 (unauthenticated code search blocked). |
| 4 | Web search `"FinDecode" reel skill github instagram finance reels` | HTTP 402, tool failed. No web evidence gathered. |
| 5 | Local recursive search for name `findecode` under `~\.config\opencode\skills`, `~\.claude\skills`, `~\Desktop` (depth 4) | **1 hit:** `C:\Users\Om Senjalia\Desktop\edit.it\FinDecode-Reel-Skill` |

Verdict unambiguous: the folder exists locally at the path above. It is a hand-made production playbook (single `.md` + reference media), not a public GitHub artifact.

## 2. What It Is

Folder contents:

```
FinDecode-Reel-Skill/
├── satyam.antigravity.md              (8.9 KB — the entire playbook)
└── references/
    ├── clips/      clip_01_hook_0-4s.mp4 … clip_06_finale_28-32s.mp4  (6 × 3–4s 60fps segments)
    └── screenshots/ shot_01_hook.jpg … shot_06_finale.jpg, ref_indian_rider.jpg
```

- **`satyam.antigravity.md`** — titled "FinDecode (`@findecode.in`) 9:16 60fps Reel Production Playbook". Owner: Satyam. Purpose (verbatim): *"Complete, zero-ambiguity production system for creating high-retention 9:16 (1080×1920, 60 fps) Indian Fintech & Business Explainer Reels."*
- Target account: `@findecode.in` — Indian fintech/business explainer reels, Hinglish voiceover.
- It is a **reproduction manual**: install deps, load named Antigravity/Gemini skills, follow 5 steps, hit QA gate. Reference clips + keyframe screenshots included as ground truth for quality.
- Related context: built for Google **Antigravity** agent (skills live in `C:\Users\<user>\.gemini\config\skills\`), uses **HyperFrames** (deterministic HTML→MP4 renderer) — NOT Blender, NOT three.js.

### Named skill stack (Section 2, load order)

| Phase | Skill | Role |
|---|---|---|
| Design tokens | `design-md` | Locks colors/typography/dual-polarity into one source of truth |
| Motion | `animate` / `emilkowalski-motion` | easeOutCubic + spring entrances, restraint |
| Video engine | `hyperframes-cli` & `video-hyperframes` | Scaffolds, lints, renders 1080×1920 60fps MP4 |
| Polish | `impeccable-design-polish` | Kills spacing/contrast/alignment "AI slop" pre-render |
| Senior gate | `plan-design-review` | Scores hierarchy/readability, flags generic layouts |
| Media | `imagen` / `imagegen` | Authentic DSLR-style Indian photos when stock missing |

## 3. Pipeline Breakdown

**Prereqs:** Node v20+/v24+, FFmpeg/FFprobe, `npm i -g hyperframes` (caches Chromium + Inter/Space Grotesk fonts), ElevenLabs `Eleven v4` (voice "Viraj – Energetic, Clear Narrator"), real recorded SFX (Motion Bro risers/swooshes/hits — explicitly bans synthesized sine beeps).

**Design system (Sections 3–4):**
- **Dual-polarity color system**, alternated every 4–6s to reset the eye:
  - *Noir Silver & Indigo* (dark) for hook, valuation stats, finale: bg `#0B0D14`, 54×54px indigo grid overlay at 8% alpha, cards `#141824`, accent `#6366F1`/`#818CF8`, glow-on-dark ONLY (`0 0 60px rgba(99,102,241,0.25)`).
  - *Editorial White* (light) for cost breakdowns, unit economics, step-by-step: bg `#F5F4ED` parchment, white cards `2px solid #E2E8F0`, accent `#4F46E5`, shadow-on-light ONLY (`0 20px 50px rgba(15,23,42,0.08)`), never neon glow on white.
  - Hard bans: AI rainbow gradients, random neon, unstyled dark boxes, mid-video font switches, Arial/Roboto fallback.
- **Typography:** Space Grotesk 700 `-0.03em` for display/numbers; Inter 500–700 body; `font-variant-numeric: tabular-nums` on every ₹ price/counter (no digit jitter).

**5-step workflow (Section 5):**
1. **Script & VO** — 30–35s Hinglish script, 0–2s shock hook (example verbatim: *"10 minute mein ₹100 ka samaan pahunchane par Blinkit har order par ₹30 lose karti hai"*). Generate VO, then detect sentence boundaries with `ffmpeg silencedetect=noise=-32dB:d=0.25`.
2. **SFX mix** — real Motion Bro SFX placed at exact scene-cut timestamps from step 1, then `loudnorm=I=-14:TP=-1.5:LRA=11` at 48kHz stereo.
3. **VO-to-visual storyboard** — three rules: *Zero Lag* (every number/icon/card appears the exact second the narrator says it); *Low Text / Sound-Off Ready* (max 2–5 words per beat, staggered depth cards, comparison bars, kinetic text flips like `JUST A HOOK.` → `CART + ADS.`); *Continuous 60fps motion* (0.35–0.45s easeOutCubic entrances, bg scale drift 1.10→1.02, slide-ins, scale pops).
4. **HyperFrames `index.html` contract** — must register `window.__timelines["<composition-id>"] = {duration, fps, seek(t)}` and `data-start`/`data-duration` on `<audio>`, else renderer freezes at t=0. Stage div carries `data-composition-id`, `data-width=1080`, `data-height=1920`.
5. **Lint → render → verify** — `npx hyperframes lint` → `npx hyperframes render --fps 60 --quality standard -o final_60fps.mp4` → `ffprobe` asserts duration/size/width/height/r_frame_rate.

**QA gate (Section 7):** (a) 3×3 contact sheet via `ffmpeg … tile=3x3`, eyeball every cell; (b) listen VO against contact sheet, zero spoken-word/on-screen-number mismatch; (c) brand+motion audit (polarity alternation, fonts, glow/shadow rule, 60fps smoothness); (d) explicit user approval before publishing.

**Reference library:** 6 named clips mapped to beats (hook 0–4s, breakdown 6–10s, valuation 10–14s, cart 15–19s, ads 21–25s, finale 28–32s) + keyframe screenshots per beat + one authentic Indian DSLR photo.

### Craft-quality assessment

High. Rules are numeric, falsifiable, and gated (exact LUFS, exact hex, exact ms windows, ffprobe assertions, contact-sheet QA). Anti-slop discipline (dual polarity, banned gradients, tabular-nums, glow/shadow split) is the strongest part. Weakest: HyperFrames HTML contract is tool-specific; script/hook craft is one example, not a method.

## 4. Steal List for Flow A (raw footage → auto-edit)

1. **Zero-Lag sync rule** — every on-screen number/card appears at the exact second VO says it. Port: after ffmpeg `silencedetect` sentence boundaries, snap cut/overlay timings to them.
2. **Sound-off readability test** — max 2–5 words per beat; visual must carry meaning with audio muted. Port as Flow A caption/overlay budget check.
3. **Dual-polarity rhythm** — alternate dark/light palettes every 4–6s to reset viewer attention. Port: longform color-grade + overlay style alternation, shortform too.
4. **Glow-on-dark / shadow-on-light split** — one lighting rule per polarity, never mixed. Cheap consistency win for overlay/SFX-pop styling.
5. **Tabular-nums on all figures** — any ₹/$/% counter or price gets `font-variant-numeric: tabular-nums`. Kills jitter in money shots.
6. **Real SFX only, cut-synced** — recorded risers/swooshes/hits placed at detected scene cuts; explicit ban on synthesized beeps. Port as Flow A SFX placement rule (aligns with existing "poppy SFX" goal).
7. **Loudness spec** — mix target `I=-14:TP=-1.5:LRA=11` @48kHz stereo. Adopt verbatim as edit.it master spec.
8. **Contact-sheet QA** — `ffmpeg fps=1/5,scale=360:-1,tile=3x3` → visual inspect before ship. Port as Flow A pre-publish gate (plus spoken-word/on-screen-number audit).
9. **Hook pattern** — 0–2s shock hook with a concrete money number ("X order par ₹30 lose"). Port as hook heuristic for Flow A hook selection.
10. **Kinetic text flip** — short phrase swap on beat (`JUST A HOOK.` → `CART + ADS.`) as transition device. Port as overlay transition for b-roll beats.
11. **Locked font pair** — Space Grotesk (display) + Inter (body), never mid-video switch, no system fallback. Adopt as edit.it overlay font policy.
12. **Background scale drift 1.10→1.02** — continuous slow zoom on stills/frozen frames so nothing sits dead. Direct port for b-roll/still handling.
13. **Named-beat reference structure** — 6 clips + 6 keyframes labeled by beat with timestamps. Port: Flow A deliverable includes per-beat reference thumbnails for review.

## 5. Sources

- Local folder: `C:\Users\Om Senjalia\Desktop\edit.it\FinDecode-Reel-Skill\` (found via recursive name search)
- Main file read in full: `satyam.antigravity.md` (165 lines) — all quotes above from it
- `references/clips/*.mp4` (6 files) and `references/screenshots/*.jpg` (7 files) — listed, sizes noted, not transcoded
- GitHub API tree of `MaksZeD/motion-remix` (no match) — https://api.github.com/repos/MaksZeD/motion-remix/git/trees/HEAD?recursive=1
- GitHub repo search `FinDecode` (5 unrelated hits) — https://api.github.com/search/repositories?q=FinDecode
- GitHub code search: 401 unauthenticated; web search: HTTP 402 tool failure (both noted as gaps)
