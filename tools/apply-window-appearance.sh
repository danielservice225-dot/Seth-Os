#!/usr/bin/env bash
set -Eeuo pipefail

# Apply SETH-OS window decoration and visual defaults inside the current Plasma user session.
[[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0
command -v kwriteconfig6 >/dev/null 2>&1 || exit 0

kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.kwin.aurorae
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme SETH-OS-MacGlass
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnLeft XIA
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnRight ""
kwriteconfig6 --file kwinrc --group Plugins --key blurEnabled true

if command -v plasma-apply-colorscheme >/dev/null 2>&1 && [[ -s /usr/share/color-schemes/SETH-OS.colors ]]; then
  plasma-apply-colorscheme SETH-OS || true
fi

# Ask KWin to reload the decoration without terminating the user's session.
qdbus_bin=""
for candidate in qdbus6 qdbus; do
  if command -v "$candidate" >/dev/null 2>&1; then qdbus_bin="$(command -v "$candidate")"; break; fi
done
if [[ -n "$qdbus_bin" ]]; then
  "$qdbus_bin" org.kde.KWin /KWin reconfigure >/dev/null 2>&1 || true
fi
