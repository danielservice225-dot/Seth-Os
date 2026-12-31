#!/usr/bin/env bash
set -Eeuo pipefail

# Apply the SETH-OS wallpaper once per user, only inside a Plasma session.
[[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0

if command -v kwriteconfig6 >/dev/null 2>&1; then
  kwriteconfig6 --file kdeglobals --group Icons --key Theme Papirus-Dark
fi

if [[ -x /usr/libexec/seth-os-apply-window-appearance ]]; then
  /usr/libexec/seth-os-apply-window-appearance || true
fi

if [[ -x /usr/libexec/seth-os-apply-panel-layout ]]; then
  /usr/libexec/seth-os-apply-panel-layout || true
fi

if [[ -x /usr/libexec/seth-os-apply-konsole-branding ]]; then
  /usr/libexec/seth-os-apply-konsole-branding || true
fi

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
marker="$config_home/seth-os/wallpaper-v1"
wallpaper="/usr/share/wallpapers/SETH-OS/contents/images/2560x1440.svg"

[[ "${1:-}" == "--force" ]] && rm -f "$marker"
[[ -e "$marker" ]] && exit 0
[[ -s "$wallpaper" ]] || exit 0
# Select the SETH-OS Plasma style when it is installed.
if [[ -s /usr/share/plasma/desktoptheme/SETH-OS/metadata.json ]]; then
  if command -v plasma-apply-desktoptheme >/dev/null 2>&1; then
    plasma-apply-desktoptheme SETH-OS || true
  elif command -v kwriteconfig6 >/dev/null 2>&1; then
    kwriteconfig6 --file plasmarc --group Theme --key name SETH-OS
  fi
fi

command -v plasma-apply-wallpaperimage >/dev/null 2>&1 || exit 0

mkdir -p "$(dirname "$marker")"
if plasma-apply-wallpaperimage "$wallpaper"; then
  touch "$marker"
else
  printf 'SETH-OS: wallpaper application failed; it will be retried next login.\n' >&2
  exit 1
fi
