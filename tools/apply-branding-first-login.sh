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
marker="$config_home/seth-os/appearance-v3"
[[ "${1:-}" == "--force" ]] && rm -f "$marker"
[[ -e "$marker" ]] && exit 0
qdbus_bin="$(command -v qdbus6 || command -v qdbus-qt6 || command -v qdbus || true)"
[[ -n "$qdbus_bin" ]] || exit 0
wallpaper="/usr/share/wallpapers/SETH-OS/contents/images/3840x2160.jpg"
if [[ -s "$wallpaper" ]]; then
  if "$qdbus_bin" org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript '
    var ds = desktops();
    for (var i = 0; i < ds.length; ++i) {
      var d = ds[i];
      d.wallpaperPlugin = "org.kde.image";
      d.currentConfigGroup = Array("Wallpaper", "org.kde.image", "General");
      d.writeConfig("Image", "/usr/share/wallpapers/SETH-OS/contents/images/3840x2160.jpg");
    }
  ' >/dev/null 2>&1; then
    mkdir -p "$(dirname "$marker")"
    touch "$marker"
  else
    printf 'SETH-OS: 4K wallpaper application failed; it will be retried next login.\n' >&2
    exit 1
  fi
else
  # Safe fallback only if the 4K image was not downloaded.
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
    printf 'SETH-OS: background setup failed; it will be retried next login.\n' >&2
    exit 1
  fi
fi
