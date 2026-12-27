---
name: split-motion-reels
description: Build studio-grade 9:16 animated motion-graphics Reels, Shorts, and TikToks for any topic using HTML, CSS, GSAP, HyperFrames, and FFmpeg. Supports top-half UI/data-storytelling animations paired with bottom-half talking-head A-roll (50/50 split-screen, floating PiP bubble, or background-removed cutout) or faceless avatar/mascot modes. Use whenever the user asks to create an animated reel, split-screen A-roll reel, faceless SaaS/data explainer reel, kinetic caption video, or motion-graphics short modeled on clean editorial wireframe or studio SaaS card aesthetics.
---

# Split Motion Reels

Create high-retention 9:16 vertical animated reels (1080x1920, 30fps) for any topic by pairing crisp top-half motion graphics with your choice of bottom-half presenter layout (A-roll footage or faceless avatar/mascot), driven by HyperFrames (HTML + CSS + GSAP) and FFmpeg.

## When to Use

- Creating an animated explainer Reel, YouTube Short, or TikTok for any topic (tech, business, AI, finance, creator tips, case studies, tutorials).
- Putting a user's talking-head A-roll video in the bottom half while running synchronized UI/data animations in the top half.
- Building faceless animated reels with a lip-synced circular avatar or a roaming mascot.
- Converting a script, voiceover, or raw A-roll clip into a finished MP4 with word-synced captions, sound effects, and CTA cards.

## Bundled References and Assets

Always read the relevant reference files before writing composition code so every layout, color, shadow, and motion curve stays faithful to the inspiration reels:

- `assets/references/contact_sheet_styleA_wireframe.png` - Visual reference for Style A (pure white wireframe UI, top HUD pills, roaming mascot, black-pill inverted captions).
- `assets/references/contact_sheet_styleB_saas_script.png` - Visual reference for Style B (studio off-white canvas, elevated SaaS cards, progressive-reveal captions, circular avatar).
- `assets/references/contact_sheet_styleC_data_story.png` - Visual reference for Style C (data storytelling cards, scanner sweep, bar charts, 1000-dot waffle grid, paywall comparisons, stacked bars).
- `references/design-system.md` - Exact pixel geometry, color tokens, typography, shadows, and all 5 bottom-half layout modes.
- `references/motion-grammar.md` - 14 reusable scene archetypes, GSAP easing curves, pacing rules, and SFX cues.
- `references/setup-guide.md` - Complete installation and verification guide for Node.js, FFmpeg, HyperFrames, ElevenLabs, Whisper, and background removal.
- `assets/templates/reel-starter.html` - Ready-to-edit 1080x1920 HyperFrames HTML composition with Style A/B tokens and all 5 bottom-half modes wired in.
- `scripts/check_env.sh` - Preflight script that verifies Node.js, FFmpeg, HyperFrames, Whisper, and API keys before rendering.

## Core Configuration Matrix

Before generating code, lock in three choices (use the defaults if the user does not specify):

1. **Visual Style**
   - `studio-saas` (default): Soft studio paper (`#F5F5F2`), elevated white cards (`24px` radius), royal blue (`#2563EB`) + semantic accents, clean typographic progressive-reveal captions. Best for data stories, SaaS teardowns, frameworks, and talking-head A-roll.
   - `wireframe-mascot`: Pure white (`#FFFFFF`), top HUD (`• SECTION` + live counter pill), crisp black-stroke wireframe diagrams, roaming pixel/vector mascot, high-contrast black-pill captions with inverted white active word. Best for punchy AI/tech hooks and step-by-step systems.

2. **Bottom-Half Presenter Mode**
   - `aroll-split` (default when user provides A-roll): Full-width 50/50 split-screen. Top 50% animation stage, bottom 50% A-roll (`object-fit: cover`), captions straddling the seam in a protected safe band.
   - `aroll-bubble`: User's A-roll cropped inside a floating circular PiP (`240px` diameter, crisp border + shadow) on the clean white canvas, shifting left/center/right across scenes like Videos 2 and 3.
   - `aroll-cutout`: Presenter isolated with `npx hyperframes remove-background`, floating cleanly in the bottom 36% of the canvas.
   - `faceless-avatar` (default when no A-roll is provided in `studio-saas`): Circular 2D illustrated avatar with audio-driven mouth states shifting smoothly left/center/right.
   - `faceless-mascot` (default when no A-roll is provided in `wireframe-mascot`): No bottom presenter; expanded 72% vertical stage with roaming mascot and bottom caption pill.

3. **Audio and Timing Source**
   - **A-roll provided**: Extract audio with FFmpeg, transcribe word-level timestamps with `npx hyperframes transcribe` (or Whisper), and drive every scene cut and caption directly from the spoken word timestamps.
   - **Faceless / script only**: Generate voiceover via ElevenLabs API (or `npx hyperframes tts` fallback), transcribe word-level timestamps, and lock all GSAP timelines to those exact timestamps.

## Production Workflow

Follow this 7-step loop in order. Do not skip verification steps.

### Step 1: Preflight Environment Check

Run `bash scripts/check_env.sh` (or verify `node -v`, `ffmpeg -version`, and `npx hyperframes doctor`). If any dependency is missing, direct the user to the exact install command in `references/setup-guide.md`.

### Step 2: Script and Retention Beat Map

Structure every 30-60 second reel into tight retention beats (1 visual state change every 1.2-2.2 seconds so the viewer never hits a static dead zone):

- **0.0s - 3.0s (Hook)**: Instant motion on frame 1 (chaos-to-order sort, scanner sweep, or snapping lines) + bold curiosity gap.
- **3.0s - 8.0s (Lock-In Zone)**: 2-3 crisp sentences proving why the viewer should care (hero KPI card, study proof, or core contrast).
- **8.0s - 45.0s (2-3 Visual Body Blocks + Re-Hooks)**: Pair each spoken point with a distinct scene archetype from `references/motion-grammar.md`. Insert a mini mystery/lock card (`1 ?`, `2 ?`, `3 🔒`) before the payoff.
- **Last 5.0s - 8.0s (Comment CTA)**: Interactive comment-box typing animation + 3D keyword pill or DM auto-reply card showing exact deliverables.

### Step 3: Audio Generation and Word-Level Timestamps

- **With A-roll**: Trim silence if requested, then run `npx hyperframes transcribe <aroll.mp4> --format json` (or Whisper with `--word_timestamps True`) to produce `words.json`.
- **Without A-roll**: Synthesize narration via ElevenLabs (1.05x natural energetic cadence, crisp studio voice) or `npx hyperframes tts`, then transcribe to `words.json`.
- **Optional Cutout**: If using `aroll-cutout`, run `npx hyperframes remove-background <aroll.mp4> --output presenter-cutout.webm`.

### Step 4: Initialize Project and Load Starter Template

1. Scaffold a HyperFrames project: `npx hyperframes init <project-name>`.
2. Copy `assets/templates/reel-starter.html` into `<project-name>/index.html`.
3. Set `<body data-style="studio-saas" data-mode="aroll-split">` (matching the chosen style and mode) and inject the exact visual tokens from `references/design-system.md`.

### Step 5: Build Synchronized Scenes, Captions, and SFX

1. Divide the reel into `<section class="scene" data-start="..." data-duration="...">` blocks aligned to `words.json` sentence boundaries.
2. Pick matching archetypes from `references/motion-grammar.md` so no two consecutive scenes use the same layout pattern.
3. Wire all animations into a single master seekable GSAP timeline (`gsap.timeline({ paused: true })`) synced to HyperFrames' frame clock so headless capture is 100% deterministic.
4. Populate the kinetic caption track from `words.json` (3-5 words per chunk, highlighting 1 power word per phrase in accent blue for `studio-saas` or inverted white pill for `wireframe-mascot`).
5. Layer subtle UI sound effects (mechanical ticks for counters, soft pops for card entries, whooshes for sweeps, click-lock for mystery cards) at `-16 dB` to `-12 dB` under the voiceover.

### Step 6: Visual and Technical Quality Inspection (Mandatory)

Never deliver an uninspected render. Run these checks before final export:

1. Run `npx hyperframes check .` to catch timeline overlaps, broken media paths, and layout overflow warnings.
2. Capture 6-8 evenly spaced keyframes (`npx hyperframes snapshot` or FFmpeg frame grabs) and inspect them visually for:
   - Text clipping, overflow, or overlap between the top animation stage, caption band, and bottom A-roll/avatar.
   - Instagram/TikTok UI safe margins (keep critical graphics inside `x: 60px-960px`, `y: 140px-1620px` so right-side action buttons and bottom caption overlays never cover content).
   - Crisp contrast and readable font sizes (captions >= `44px`, card titles >= `32px`, source footnotes >= `18px`).
3. Verify audio loudness and normalize narration + SFX to `-14 LUFS` (`-1.5 dBTP`) using `npx hyperframes normalize-audio` or FFmpeg `loudnorm`.

### Step 7: Final Render

Render the finished 1080x1920 30fps MP4:

```bash
npx hyperframes render . --output out/final-reel.mp4
```

Verify the final file with `ffprobe` (confirm `1080x1920`, `yuv420p`, `30fps`, `aac 48kHz`, non-zero audio stream).

## Gotchas

- **Never use `setInterval`, `requestAnimationFrame` physics, or CSS transitions for timing**: HyperFrames seeks frame-by-frame. Always drive motion with deterministic GSAP timelines or HyperFrames `data-start` / `data-duration` attributes so renders never stutter or desync.
- **Avoid flat dead frames**: Even during a 3-second explanation, animate subtle progress (counter ticks, row focus spotlight dimming inactive rows, avatar/mascot micro-bob, or highlight sweeps).
- **Protect the A-roll seam**: In `aroll-split` mode, place the caption band directly over a subtle soft backdrop or centered on the 50% divider with high contrast so captions remain legible regardless of the user's clothing or background color.
- **Keep source citations real**: Only display a `Source: ...` line under data cards when citing a real verified stat; omit the footer line on conceptual diagrams.
- **Respect platform HUD safe zones**: Keep the rightmost `120px` and bottom `260px` free of essential text or numbers so Instagram/TikTok like buttons and descriptions never obscure your graphics.
