#!/usr/bin/env bash
set -Eeuo pipefail

# Apply the SETH-OS wallpaper once per user, only inside a Plasma session.
[[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
marker="$config_home/seth-os/wallpaper-v1"
wallpaper="/usr/share/wallpapers/SETH-OS/contents/images/2560x1440.svg"

[[ "${1:-}" == "--force" ]] && rm -f "$marker"
[[ -e "$marker" ]] && exit 0
[[ -s "$wallpaper" ]] || exit 0
command -v plasma-apply-wallpaperimage >/dev/null 2>&1 || exit 0

mkdir -p "$(dirname "$marker")"
if plasma-apply-wallpaperimage "$wallpaper"; then
  touch "$marker"
else
  printf 'SETH-OS: wallpaper application failed; it will be retried next login.\n' >&2
  exit 1
fi
