#!/usr/bin/env bash
# Web copies of the project media in content/ (git-ignored) for a module's pages.
# Photos: auto-rotated, metadata (GPS included) stripped, max 1600 px, WebP.
# Videos: H.264 + AAC, at most 1080p, metadata stripped, fast start, with a poster frame.
# Usage: scripts/build-media.sh   (needs ImageMagick and ffmpeg)
set -euo pipefail

SRC=content
OUT=web/shinster/demo/media
PHOTO_MAX=1600
PHOTO_QUALITY=80
VIDEO_CRF=24
POSTER_AT=2

# source folder → published project folder
declare -A PHOTOS=([projectA]=project-a [projectB]=project-b)
declare -A VIDEOS=([reel]=reel)

for folder in "${!PHOTOS[@]}"; do
  dest="$OUT/${PHOTOS[$folder]}"
  mkdir -p "$dest"
  for photo in "$SRC/photos/$folder"/*; do
    name=$(basename "${photo%.*}")
    convert "$photo" -auto-orient -strip -resize "${PHOTO_MAX}x${PHOTO_MAX}>" \
      -quality "$PHOTO_QUALITY" "$dest/$name.webp"
    echo "$dest/$name.webp"
  done
done

for folder in "${!VIDEOS[@]}"; do
  dest="$OUT/${VIDEOS[$folder]}"
  mkdir -p "$dest"
  for video in "$SRC/videos/$folder"/*.mp4; do
    name=$(basename "${video%.*}")
    ffmpeg -loglevel error -y -i "$video" -map_metadata -1 \
      -vf "scale='min(1920,iw)':-2" -c:v libx264 -preset slow -crf "$VIDEO_CRF" -pix_fmt yuv420p \
      -c:a aac -b:a 128k -movflags +faststart "$dest/$name.mp4"
    ffmpeg -loglevel error -y -ss "$POSTER_AT" -i "$dest/$name.mp4" -frames:v 1 \
      -vf "scale=1280:-2" -c:v libwebp -quality "$PHOTO_QUALITY" "$dest/$name-poster.webp"
    echo "$dest/$name.mp4"
  done
done
