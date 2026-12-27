# Setup and Dependencies Guide

This skill renders 1080x1920 animated reels locally with zero video-editor subscriptions using **HyperFrames** (HTML/CSS/GSAP to MP4), **FFmpeg**, and an optional **ElevenLabs + Whisper** audio pipeline.

---

## 1. Core Requirements (Mandatory)

### A. Node.js 22.19+
HyperFrames requires Node.js `>= 22.19`.

- **macOS (Homebrew)**: `brew install node@22`
- **macOS / Linux (nvm)**: `nvm install 22 && nvm use 22`
- **Windows (winget)**: `winget install OpenJS.NodeJS.LTS`
- **Verify**: `node -v` (must show `v22.19.0` or higher)

### B. FFmpeg and FFprobe
Used by HyperFrames for frame encoding, audio mixing, loudness normalization, and A-roll extraction.

- **macOS**: `brew install ffmpeg`
- **Ubuntu / Debian**: `sudo apt-get update && sudo apt-get install -y ffmpeg`
- **Windows**: `winget install Gyan.FFmpeg`
- **Verify**: `ffmpeg -version && ffprobe -version`

### C. HyperFrames CLI (HeyGen Open-Source HTML Video Engine)
HyperFrames turns plain HTML + CSS + GSAP compositions into deterministic frame-accurate MP4 videos using headless Chromium and FFmpeg.

```bash
# Option 1: Install globally (recommended for fast repeated renders)
npm install -g hyperframes

# Option 2: Run on demand without global install
npx hyperframes --version

# Verify Chromium, FFmpeg, FFprobe, and bundled audio tools
npx hyperframes doctor
```

#### Optional: Install HyperFrames Agent Skills (Claude Code / Cursor / Codex / Gemini CLI)
If you use coding agents alongside this skill, install HyperFrames' companion core skills so the agent also has direct access to HyperFrames' 450+ registry blocks:

```bash
# Universal CLI installer (works across Claude Code, Codex, Cursor, Gemini CLI)
npx skills add heygen-com/hyperframes

# Or inside Claude Code as a plugin:
claude plugin marketplace add heygen-com/hyperframes
claude plugin install hyperframes@hyperframes
```

---

## 2. Audio, Voiceover, and Transcription Setup

### A. Word-Level Timestamps (Required for Kinetic Captions and Beat Sync)

- **Built-in HyperFrames Transcribe (Default, zero extra setup)**:
  ```bash
  npx hyperframes transcribe ./media/aroll.mp4 --output ./media/words.json
  ```
- **Local Whisper / Faster-Whisper (Offline alternative)**:
  ```bash
  pip install openai-whisper
  whisper ./media/aroll.mp4 --model base --word_timestamps True --output_format json --output_dir ./media
  ```

### B. Faceless Voiceover (TTS)

- **ElevenLabs API (Default for studio-grade narration)**:
  1. Export your API key in your shell profile (`~/.zshrc` or `~/.bashrc`):
     ```bash
     export ELEVENLABS_API_KEY="your_api_key_here"
     ```
  2. Recommended model: `eleven_turbo_v2_5` or `eleven_multilingual_v2` at `44100Hz` / `48000Hz` MP3/WAV.
- **HyperFrames Built-in TTS (Zero-config fallback)**:
  ```bash
  npx hyperframes tts "Your script text here" --output ./media/voiceover.mp3
  ```

### C. Presenter Background Removal (Only for `aroll-cutout` Mode)
```bash
npx hyperframes remove-background ./media/aroll.mp4 --output ./media/presenter-cutout.webm
```

---

## 3. Audio Mastering and A-Roll Prep Commands

### Normalize Final Audio to -14 LUFS (Reels/Shorts Standard)
Using HyperFrames:
```bash
npx hyperframes normalize-audio --reference voiceover --target sfx-track --write
```

Or via FFmpeg two-pass loudnorm:
```bash
ffmpeg -i raw-mix.mp4 -af "loudnorm=I=-14:TP=-1.5:LRA=11" -c:v copy -c:a aac -b:a 192k final-mastered.mp4
```

### Prep Raw A-Roll (Optional: Trim Dead Air & Standardize to 30fps)
```bash
ffmpeg -i raw-aroll.mov -vf "fps=30,scale=1080:-2" -c:v libx264 -pix_fmt yuv420p -c:a aac -ar 48000 ./media/aroll-clean.mp4
```

---

## 4. Quick Environment Verification

Run the bundled check script before starting any reel:

```bash
bash scripts/check_env.sh
```

---

## 5. Installing This Skill in Other Agents

- **Claude Code**: Copy the `split-motion-reels/` folder into `~/.claude/skills/split-motion-reels/` (global) or `.claude/skills/split-motion-reels/` (project).
- **Cursor**: Copy `split-motion-reels/` into `.cursor/skills/split-motion-reels/`.
- **Codex / Gemini CLI / OpenCode**: Copy `split-motion-reels/` into your agent's `skills/` directory.
- **Gemini App**: Already saved directly to your Gemini Skills library.
