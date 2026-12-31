#!/usr/bin/env bash
set -Eeuo pipefail
# Apply SETH-OS defaults once per user, only inside a Plasma graphical session.
[[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0
marker="${XDG_CONFIG_HOME:-$HOME/.config}/seth-os/branding-v1"
[[ -e "$marker" ]] && exit 0
wallpaper="/usr/share/wallpapers/SETH-OS/contents/images/2560x1440.svg"
mkdir -p "$(dirname "$marker")"
if command -v plasma-apply-wallpaperimage >/dev/null 2>&1 && [[ -s "$wallpaper" ]]; then
  plasma-apply-wallpaperimage "$wallpaper" || true
fi
# Select the packaged SETH-OS desktop theme without replacing panel layout.
if command -v kwriteconfig6 >/dev/null 2>&1; then
  kwriteconfig6 --file plasmarc --group Theme --key name SETH-OS || true
elif command -v kwriteconfig5 >/dev/null 2>&1; then
  kwriteconfig5 --file plasmarc --group Theme --key name SETH-OS || true
fi
touch "$marker"
