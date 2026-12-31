#!/usr/bin/env bash
set -Eeuo pipefail
fail(){ printf 'ERROR: %s\\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "Run as root inside the SETH-OS Cubic customization environment."

PLUGIN_ID="luisbocanegra.smart.video.wallpaper.reborn"
PLUGIN_COMMIT="b066e7c9042e962f18ddbd8f1842db41f49d4667"
PLUGIN_URL="https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/archive/$PLUGIN_COMMIT.tar.gz"
VIDEO_URL="https://cdn.creativeclaw.co/u/f262e0ab/videos/bb3d2cec-4fbe-40c1-9d1c-37f359dda6e5.mp4"
VIDEO_DIR="/usr/share/wallpapers/SETH-OS/videos"
VIDEO_PATH="$VIDEO_DIR/seth-os-savanna.mp4"
WORK_DIR="/tmp/seth-os-smart-video-wallpaper"
ARCHIVE="/tmp/seth-os-smart-video-wallpaper.tar.gz"

for command in cmake curl ffmpeg ffprobe make tar; do
  command -v "$command" >/dev/null 2>&1 || fail "Required build/runtime command missing: $command"
done

rm -rf "$WORK_DIR" "$ARCHIVE"
install -d -m 0755 "$WORK_DIR" "$VIDEO_DIR"
curl -fL --retry 3 --connect-timeout 20 "$PLUGIN_URL" -o "$ARCHIVE"
tar -xzf "$ARCHIVE" --strip-components=1 -C "$WORK_DIR"
[[ -s "$WORK_DIR/CMakeLists.txt" && -s "$WORK_DIR/package/metadata.json" ]] || fail "Upstream wallpaper plugin source archive is incomplete."
grep -q "\"Id\": \"$PLUGIN_ID\"" "$WORK_DIR/package/metadata.json" || fail "Unexpected upstream wallpaper plugin ID."

cmake -S "$WORK_DIR" -B "$WORK_DIR/build" -DCMAKE_BUILD_TYPE=Release -DBUILD_PLUGIN=ON -DINSTALL_WALLPAPER=ON
cmake --build "$WORK_DIR/build" --parallel "$(nproc)"
cmake --install "$WORK_DIR/build"
[[ -s "/usr/share/plasma/wallpapers/$PLUGIN_ID/metadata.json" ]] || fail "Plasma video wallpaper plugin was not installed."

curl -fL --retry 3 --connect-timeout 20 "$VIDEO_URL" -o "$VIDEO_PATH"
[[ -s "$VIDEO_PATH" ]] || fail "SETH-OS savanna video download is empty."
duration="$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$VIDEO_PATH")"
python3 - "$duration" <<'PY'
import sys
try:
    duration = float(sys.argv[1])
except (ValueError, IndexError):
    raise SystemExit("Could not read the downloaded video duration.")
if not 4.0 <= duration <= 15.0:
    raise SystemExit(f"Unexpected video duration: {duration:.2f}s")
PY
ffmpeg -v error -i "$VIDEO_PATH" -frames:v 1 -f null - || fail "Downloaded SETH-OS video failed media decoding validation."
chmod 0644 "$VIDEO_PATH"
rm -rf "$WORK_DIR" "$ARCHIVE"
printf 'SETH-OS live wallpaper ready: %s (%ss, plugin %s).\\n' "$VIDEO_PATH" "$duration" "$PLUGIN_ID"
