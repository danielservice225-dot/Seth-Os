#!/usr/bin/env bash
set -Eeuo pipefail
# Apply SETH-OS defaults once per user, only inside a Plasma graphical session.
[[ "${XDG_SESSION_TYPE:-}" == "wayland" || "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0
marker="${XDG_CONFIG_HOME:-$HOME/.config}/seth-os/branding-v1"
[[ -e "$marker" ]] && exit 0
wallpaper="/usr/share/wallpapers/SETH-OS/contents/images/2560x1440.svg"
mkdir -p "$(dirname "$marker")"
if command -v plasma-apply-wallpaperimage >/dev/null 2>&1 && [[ -s "$wallpaper" ]]; then
  plasma-apply-wallpaperimage "$wallpaper" || true
fi
# Avoid risky edits to Plasma's generated panel layout. The transparent panel
# theme is enabled through the SETH-OS Plasma look-and-feel package in a later,
# version-checked step; this script never deletes or replaces existing panels.
touch "$marker"
