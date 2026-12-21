#!/bin/sh
# Download a YouTube video's audio as mp3 on this machine (home IP), for
# uploading in the app via "Upload mp3 instead" when the server is blocked.
#
# Usage: scripts/yt-audio.sh <youtube-url-or-video-id>
# Needs: brew install yt-dlp ffmpeg
set -eu

if [ $# -ne 1 ]; then
  echo "Usage: $0 <youtube-url-or-video-id>" >&2
  exit 1
fi

case "$1" in
  http*) url="$1" ;;
  *) url="https://www.youtube.com/watch?v=$1" ;;
esac

out_dir="${YT_AUDIO_DIR:-$HOME/Downloads}"
id=$(yt-dlp --no-playlist --print id "$url")
file="$out_dir/$id.mp3"

yt-dlp --no-playlist -x --audio-format mp3 --audio-quality 0 \
  -o "$out_dir/%(id)s.%(ext)s" "$url"

echo "Saved: $file"
[ "$(uname)" = "Darwin" ] && open -R "$file"
