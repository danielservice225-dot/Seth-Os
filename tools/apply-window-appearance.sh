#!/usr/bin/env bash
set -Eeuo pipefail

# Keep KDE's maintained Breeze window decoration and use only native blur.
[[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0
command -v kwriteconfig6 >/dev/null 2>&1 || exit 0

kwriteconfig6 --file kwinrc --group Plugins --key blurEnabled true
kwriteconfig6 --file kwinrc --group Effect-blur --key BlurStrength 8
kwriteconfig6 --file kwinrc --group Effect-blur --key NoiseStrength 2

if command -v plasma-apply-colorscheme >/dev/null 2>&1 && [[ -s /usr/share/color-schemes/SETH-OS.colors ]]; then
  plasma-apply-colorscheme SETH-OS || true
fi

qdbus_bin=""
for candidate in qdbus6 qdbus-qt6 qdbus; do
  if command -v "$candidate" >/dev/null 2>&1; then qdbus_bin="$(command -v "$candidate")"; break; fi
done
if [[ -n "$qdbus_bin" ]]; then
  "$qdbus_bin" org.kde.KWin /KWin reconfigure >/dev/null 2>&1 || true
fi
