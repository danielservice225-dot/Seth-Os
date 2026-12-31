#!/usr/bin/env bash
set -Eeuo pipefail
[[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0
if command -v kwriteconfig6 >/dev/null 2>&1; then
  kwriteconfig6 --file kdeglobals --group Icons --key Theme Papirus-Dark
fi
for helper in seth-os-apply-window-appearance seth-os-apply-panel-layout seth-os-apply-konsole-branding; do
  [[ -x "/usr/libexec/$helper" ]] && "/usr/libexec/$helper" || true
done
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
marker="$config_home/seth-os/appearance-v2"
[[ "${1:-}" == "--force" ]] && rm -f "$marker"
[[ -e "$marker" ]] && exit 0
qdbus_bin="$(command -v qdbus6 || command -v qdbus-qt6 || command -v qdbus || true)"
[[ -n "$qdbus_bin" ]] || exit 0
if "$qdbus_bin" org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript '
  var ds = desktops();
  for (var i = 0; i < ds.length; ++i) {
    var d = ds[i];
    d.wallpaperPlugin = "org.kde.color";
    d.currentConfigGroup = Array("Wallpaper", "org.kde.color", "General");
    d.writeConfig("Color", "8,21,41");
  }
' >/dev/null 2>&1; then
  mkdir -p "$(dirname "$marker")"
  touch "$marker"
else
  printf 'SETH-OS: solid background could not be applied; it will be retried next login.\n' >&2
  exit 1
fi
if [[ -s /usr/share/plasma/desktoptheme/SETH-OS/metadata.json ]]; then
  if command -v plasma-apply-desktoptheme >/dev/null 2>&1; then
    plasma-apply-desktoptheme SETH-OS || true
  elif command -v kwriteconfig6 >/dev/null 2>&1; then
    kwriteconfig6 --file plasmarc --group Theme --key name SETH-OS
  fi
fi
