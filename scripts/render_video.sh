#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 4 || $# -gt 5 ]]; then
  echo "Usage: $0 FRAME_DIR OUTPUT.mp4 FPS WIDTHxHEIGHT [AUDIO_FILE]" >&2
  echo "Example: $0 ./frames ./episode.mp4 30 1080x1920 ./audio.wav" >&2
  exit 2
fi

FRAME_DIR="$1"
OUTPUT="$2"
FPS="$3"
SIZE="$4"
AUDIO="${5:-}"

command -v ffmpeg >/dev/null 2>&1 || {
  echo "Error: ffmpeg is not installed or not on PATH." >&2
  exit 127
}
[[ -d "$FRAME_DIR" ]] || { echo "Error: frame directory not found: $FRAME_DIR" >&2; exit 2; }
[[ "$FPS" =~ ^[0-9]+([.][0-9]+)?$ ]] || { echo "Error: FPS must be numeric." >&2; exit 2; }
[[ "$SIZE" =~ ^[0-9]+x[0-9]+$ ]] || { echo "Error: size must be WIDTHxHEIGHT." >&2; exit 2; }
if [[ -n "$AUDIO" && ! -f "$AUDIO" ]]; then
  echo "Error: audio file not found: $AUDIO" >&2
  exit 2
fi

mkdir -p "$(dirname "$OUTPUT")"
INPUT_PATTERN="$FRAME_DIR/frame_%04d.png"
[[ -f "$FRAME_DIR/frame_0001.png" ]] || {
  echo "Error: expected sequential frames like frame_0001.png in $FRAME_DIR" >&2
  exit 2
}

FILTER="scale=$(echo "$SIZE" | cut -d x -f1):$(echo "$SIZE" | cut -d x -f2):force_original_aspect_ratio=decrease,pad=$(echo "$SIZE" | cut -d x -f1):$(echo "$SIZE" | cut -d x -f2):(ow-iw)/2:(oh-ih)/2,setsar=1"
if [[ -n "$AUDIO" ]]; then
  ffmpeg -hide_banner -y -framerate "$FPS" -i "$INPUT_PATTERN" -i "$AUDIO" \
    -vf "$FILTER" -c:v libx264 -pix_fmt yuv420p -c:a aac -shortest -movflags +faststart "$OUTPUT"
else
  ffmpeg -hide_banner -y -framerate "$FPS" -i "$INPUT_PATTERN" \
    -vf "$FILTER" -c:v libx264 -pix_fmt yuv420p -an -movflags +faststart "$OUTPUT"
fi

test -s "$OUTPUT"
if command -v ffprobe >/dev/null 2>&1; then
  ffprobe -v error -show_entries format=duration:stream=codec_name,width,height,r_frame_rate \
    -of default=noprint_wrappers=1 "$OUTPUT"
else
  echo "Render created. ffprobe is unavailable; metadata was not independently checked."
fi
echo "Render complete: $OUTPUT"
