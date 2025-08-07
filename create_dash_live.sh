#!/bin/bash

# Exit immediately if any command fails
set -e

# === CONFIGURATION ===

INPUT="input_420p_60s.mp4"      # Input video file
OUTPUT_DIR="dash_output"        # Output folder
SEGMENT_DURATION=4              # Segment duration in seconds
VIDEO_BITRATE="1000k"
AUDIO_BITRATE="128k"

# === CLEAN UP OUTPUT DIRECTORY ===

if [ -d "$OUTPUT_DIR" ]; then
    echo "Cleaning existing output in '$OUTPUT_DIR'..."
    rm -rf "$OUTPUT_DIR"/*
else
    echo "Creating output directory '$OUTPUT_DIR'..."
    mkdir -p "$OUTPUT_DIR"
fi

# === GO TO OUTPUT DIRECTORY ===

cd "$OUTPUT_DIR"

# === RUN FFMPEG DASH LIVE ENCODING ===

ffmpeg -re -i "../$INPUT" \
  -map 0:v -map 0:a \
  -c:v libx264 -b:v "$VIDEO_BITRATE" -preset veryfast \
  -c:a aac -b:a "$AUDIO_BITRATE" -ac 2 \
  -f dash \
  -seg_duration "$SEGMENT_DURATION" \
  -extra_window_size 5 \
  manifest.mpd

sed -i.bak 's/type="dynamic"/type="static"/g' manifest.mpd && rm manifest.mpd.bak