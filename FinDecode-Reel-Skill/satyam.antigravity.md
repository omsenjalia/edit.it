# `satyam.antigravity.md` — FinDecode (`@findecode.in`) 9:16 60fps Reel Production Playbook

> **Owner:** Satyam (`@findecode.in`)  
> **Purpose:** Complete, zero-ambiguity production system for creating high-retention `9:16` (`1080×1920`, `60 fps`) Indian Fintech & Business Explainer Reels. Anyone receiving this folder can install the exact dependencies, load the exact Antigravity/OpenDesign skills, and reproduce the exact same visual quality, pacing, and audio mix.

---

## 1. System Prerequisites & Installation (Fresh PC Setup)

Before running any workflow, verify or install the following tools on the target PC:

### 1.1 Node.js (v20+ / v24+ LTS)
Check if installed:
```powershell
node -v; npm -v
```
Install if missing (Windows `winget`):
```powershell
winget install OpenJS.NodeJS.LTS
```

### 1.2 FFmpeg & FFprobe (Audio/Video Processing & Loudness)
Check if installed:
```powershell
ffmpeg -version; ffprobe -version
```
Install if missing (Windows `winget`):
```powershell
winget install Gyan.FFmpeg
```

### 1.3 HyperFrames CLI (Deterministic 60fps HTML-to-MP4 Renderer)
Install or run via `npx`:
```powershell
npm install -g hyperframes
# Or per-project:
npx hyperframes --version
```
*Note:* HyperFrames automatically downloads/caches Chromium and Google Fonts (`Inter`, `Space Grotesk`) on first run.

### 1.4 Audio & Asset Sources
- **Voiceover:** ElevenLabs (`Eleven v4` model, voice: `Viraj - Energetic, Clear Narrator` or equivalent clear Indian Hindi/Hinglish narrator).
- **Sound Effects (SFX):** Real recorded documentary/motion SFX (e.g., `Motion Bro` Risers, Swooshes, Hits, Camera Shutters). **Never** use Python-synthesized beeps or robotic sine-wave audio.
- **Authentic Indian Imagery:** Real DSLR-style Indian photography (e.g., `references/screenshots/ref_indian_rider.jpg`, Indian chai tapri, Indian mall, dark store).

---

## 2. Required Antigravity / OpenDesign Skills

Load and follow these skills in order during production. If any skill is missing on the target machine, install/enable it from the Agent Marketplace or `C:\Users\<user>\.gemini\config\skills\`:

| Phase | Skill Name | Why It Is Used |
| :--- | :--- | :--- |
| **1. Design Tokens** | `design-md` | Locks brand colors, typography, and dual-polarity rules into a single source of truth. |
| **2. Motion & Pacing** | `animate` / `emilkowalski-motion` | Governs purposeful `easeOutCubic` / spring entrances, micro-interactions, and restraint. |
| **3. Video Engine** | `hyperframes-cli` & `video-hyperframes` | Scaffolds, lints (`hyperframes lint`), and renders `1080×1920` `60fps` MP4s deterministically. |
| **4. Visual Polish** | `impeccable-design-polish` | Audits spacing, contrast, alignment, and eliminates "AI slop" before final render. |
| **5. Senior Gate** | `plan-design-review` | Scores visual hierarchy, readability, and flags generic layouts before shipping. |
| **6. Media Assets** | `imagen` / `imagegen` | Generates authentic DSLR-style Indian reference photos when real stock is unavailable. |

---

## 3. Brand Identity & Dual-Polarity Color System

**Strict Rule:** Never use generic AI rainbow gradients, random neon colors, or unstyled dark boxes. Alternate between **Noir Silver & Indigo** and **Editorial White** so the viewer's eye resets every 4–6 seconds.

### 3.1 Dark Polarity — Noir Silver & Indigo
Use for: **0–3s Shock Hook, High-Impact Valuation/Stats, Profit Engine, and Finales.**
- **Canvas Background:** `#0B0D14`
- **Technical Grid Overlay:** `linear-gradient(rgba(99, 102, 241, 0.08) 1px, transparent 1px)` + `90deg` at `54px × 54px`
- **Card Surface:** `#141824` or `linear-gradient(160deg, #181D2F 0%, #0F1320 100%)`
- **Primary Accent:** `#6366F1` (Indigo) & `#818CF8` (Soft Indigo)
- **Text Hierarchy:** `#F8FAFC` (Primary), `#E2E8F0` (Silver), `#94A3B8` (Muted)
- **Lighting Rule (CRITICAL):** **Glow on Dark ONLY.** Use subtle rim glow (`box-shadow: 0 0 60px rgba(99, 102, 241, 0.25)`). Never use flat muddy shadows on dark backgrounds.

### 3.2 Light Polarity — Editorial White
Use for: **Cost Breakdowns, Unit Economics, Cart Comparisons, and Step-by-Step Explanations.**
- **Canvas Background:** `#F5F4ED` (Warm Editorial Parchment)
- **Technical Grid Overlay:** `linear-gradient(rgba(15, 23, 42, 0.06) 1px, transparent 1px)` + `90deg` at `54px × 54px`
- **Card Surface:** `#FFFFFF` with `2px solid #E2E8F0`
- **Primary Accent:** `#4F46E5` (Deep Indigo)
- **Text Hierarchy:** `#0F172A` (Ink), `#64748B` (Muted)
- **Lighting Rule (CRITICAL):** **Shadows on White ONLY.** Use crisp drop shadows (`box-shadow: 0 20px 50px rgba(15, 23, 42, 0.08)`). Never use neon glow on white backgrounds.

---

## 4. Locked Typography

Never switch fonts mid-video or fall back to Arial/Roboto/system-ui.
- **Display / Numbers / Headings:** `'Space Grotesk', sans-serif` (`font-weight: 700`, `letter-spacing: -0.03em`)
- **Body / Labels / Subtitles:** `'Inter', sans-serif` (`font-weight: 500–700`)
- **Tabular Numbers:** Always set `font-variant-numeric: tabular-nums` on all prices (`₹100`, `-₹30`, `₹500 CR`) and counters so digits never jitter.

---

## 5. Step-by-Step Production Workflow

### Step 1: Script & Voiceover (ElevenLabs `Eleven v4`)
1. Write a tight 30–35 second Hinglish script with a **0–2s shock hook** (e.g., *"10 minute mein ₹100 ka samaan pahunchane par Blinkit har order par ₹30 lose karti hai"*).
2. Generate VO in ElevenLabs (`Eleven v4`, no inline timestamps in the prompt).
3. Detect exact sentence boundaries using FFmpeg:
   ```powershell
   ffmpeg -i assets/vo.mp3 -af silencedetect=noise=-32dB:d=0.25 -f null -
   ```

### Step 2: Real SFX Mixing (`loudnorm` to `-14 LUFS`)
Mix the VO with real `Motion Bro` Risers, Swooshes, and Hits placed at the exact scene-cut timestamps from Step 1, then normalize:
```powershell
ffmpeg -y -i raw_mix.wav -af "loudnorm=I=-14:TP=-1.5:LRA=11" -ar 48000 -ac 2 assets/audio_mix.wav
```

### Step 3: Exact VO-to-Visual Storyboard
- **Zero Lag Rule:** Every number, icon, and card must appear **at the exact second** the narrator speaks it.
- **Low Text, Sound-Off Ready:** Max 2–5 words per beat. Use staggered depth cards, comparison bars, and kinetic flips (`JUST A HOOK.` → `CART + ADS.`).
- **Continuous 60fps Motion:** Every scene must animate smoothly (`0.35s–0.45s` `easeOutCubic` entrances, background scale drift `1.10 → 1.02`, slide-ins, scale pops).

### Step 4: HyperFrames `index.html` Architecture (Mandatory)
To prevent HyperFrames from freezing at `t=0`, your `index.html` **must** register `window.__timelines` and `data-start` on `<audio>`:
```html
<div id="stage" data-composition-id="findecode-reel" data-width="1080" data-height="1920">
  <audio id="vo" src="assets/audio_mix.wav" data-start="0" data-duration="34.5" preload="auto"></audio>
  <!-- Scenes -->
</div>
<script>
  window.__timelines = window.__timelines || {};
  window.__timelines["findecode-reel"] = {
    duration: 34.5,
    fps: 60,
    seek: (t) => renderFrame(t)
  };
  renderFrame(0);
</script>
```

### Step 5: Lint, Render & Verify
```powershell
npx hyperframes lint
npx hyperframes render --fps 60 --quality standard -o "final_60fps.mp4"
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_type,width,height,r_frame_rate -of default=noprint_wrappers=1 "final_60fps.mp4"
```

---

## 6. Reference Library (`references/`)

### 3–4 Second 60fps Animation Clips (`references/clips/`)
- `clip_01_hook_0-4s.mp4` — Noir Silver & Indigo hook + staggered depth comparison cards (`₹100` vs `-₹30`)
- `clip_02_breakdown_6-10s.mp4` — Editorial White alternating slide-in cost breakdown cards
- `clip_03_valuation_10-14s.mp4` — Noir Indigo scale-pop valuation (`₹1 LAKH CR`) + `3 PROFIT SECRETS`
- `clip_04_cart_15-19s.mp4` — Editorial White cart economics (`₹100 → ₹600`) + `4× MARGIN` pop
- `clip_05_ads_21-25s.mp4` — Noir Indigo staggered feature cards (`Handling & Surge` + `₹500 CR ADS`)
- `clip_06_finale_28-32s.mp4` — Kinetic flip (`JUST A HOOK.` → `CART + ADS.`) + `@findecode.in` CTA

### Visual Reference Screenshots (`references/screenshots/`)
- `shot_01_hook.jpg` through `shot_06_finale.jpg` — Keyframes of every beat
- `ref_indian_rider.jpg` — Authentic Indian DSLR rider reference

---

## 7. Pre-Publish QA Checklist (Mandatory)

1. **Contact Sheet:** Extract a 3×3 contact sheet (`ffmpeg -i final_60fps.mp4 -vf "fps=1/5,scale=360:-1,tile=3x3" contact.jpg`) and visually inspect every frame.
2. **VO-to-Visual Audit:** Listen to the voiceover while checking the contact sheet — verify zero mismatch between spoken words and on-screen numbers/visuals.
3. **Brand & Motion Check:** Confirm Noir Silver & Indigo + Editorial White alternation, `Space Grotesk` + `Inter` fonts, glow-on-dark / shadow-on-light, and smooth 60fps motion.
4. **User Approval:** Always get explicit user approval before publishing to `@findecode.in`.
