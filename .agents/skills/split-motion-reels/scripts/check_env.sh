#!/usr/bin/env bash
set -euo pipefail

echo "=== Split Motion Reels: Environment Preflight ==="
MISSING=0

check_cmd() {
  local name="$1"
  local cmd="$2"
  local hint="$3"
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[OK]   $name: $($cmd --version 2>&1 | head -n 1)"
  else
    echo "[MISS] $name not found. Install: $hint"
    MISSING=1
  fi
}

# Node.js >= 22.19 check
if command -v node >/dev/null 2>&1; then
  NODE_VER=$(node -v | sed 's/^v//')
  MAJOR=$(echo "$NODE_VER" | cut -d. -f1)
  MINOR=$(echo "$NODE_VER" | cut -d. -f2)
  if [ "$MAJOR" -gt 22 ] || { [ "$MAJOR" -eq 22 ] && [ "$MINOR" -ge 19 ]; }; then
    echo "[OK]   Node.js: v$NODE_VER (>= 22.19 required)"
  else
    echo "[WARN] Node.js: v$NODE_VER found, but HyperFrames requires >= 22.19"
    MISSING=1
  fi
else
  echo "[MISS] Node.js not found. Install: brew install node@22 (or nvm install 22)"
  MISSING=1
fi

check_cmd "FFmpeg" "ffmpeg" "brew install ffmpeg / apt install ffmpeg"
check_cmd "FFprobe" "ffprobe" "installed with ffmpeg"
check_cmd "Python 3" "python3" "brew install python3 / apt install python3"

if command -v hyperframes >/dev/null 2>&1; then
  echo "[OK]   HyperFrames (global): $(hyperframes --version 2>&1 | head -n 1)"
else
  echo "[INFO] HyperFrames not installed globally (you can use 'npx hyperframes' or 'npm install -g hyperframes')"
fi

if command -v whisper >/dev/null 2>&1; then
  echo "[OK]   Whisper CLI available"
else
  echo "[INFO] Whisper CLI not found (HyperFrames built-in 'npx hyperframes transcribe' can be used instead)"
fi

if [ -n "${ELEVENLABS_API_KEY:-}" ]; then
  echo "[OK]   ELEVENLABS_API_KEY is set"
else
  echo "[INFO] ELEVENLABS_API_KEY not set (optional; needed for ElevenLabs TTS, otherwise use 'npx hyperframes tts' or A-roll audio)"
fi

echo "================================================="
if [ "$MISSING" -eq 0 ]; then
  echo "Preflight passed! Ready to render reels."
else
  echo "Some core dependencies are missing. See references/setup-guide.md."
  exit 1
fi
