#!/usr/bin/env bash
set -Eeuo pipefail

# Apply SETH-OS defaults only inside a Plasma session.
[[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config_home/seth-os"
marker="$config_home/seth-os/terminal-glass-v1"

# Keep user-customized Konsole settings intact after the first application.
if [[ ! -e "$marker" ]]; then
  if command -v kwriteconfig6 >/dev/null 2>&1; then
    kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile "SETH-OS.profile"
    kwriteconfig6 --file konsolerc --group "Desktop Entry" --key Profile "SETH-OS.profile"
    touch "$marker"
  fi
fi
