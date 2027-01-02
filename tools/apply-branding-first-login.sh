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
marker="$config_home/seth-os/live-wallpaper-v1"
[[ "${1:-}" == "--force" ]] && rm -f "$marker"
[[ -e "$marker" ]] && exit 0
qdbus_bin="$(command -v qdbus6 || command -v qdbus-qt6 || command -v qdbus || true)"
[[ -n "$qdbus_bin" ]] || exit 0
wallpaper="/usr/share/wallpapers/SETH-OS/contents/images/3840x2160.jpg"
video="/usr/share/wallpapers/SETH-OS/videos/seth-os-savanna.mp4"
plugin_id="luisbocanegra.smart.video.wallpaper.reborn"

if [[ -s "$video" && -s "/usr/share/plasma/wallpapers/$plugin_id/metadata.json" ]]; then
  if "$qdbus_bin" org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript "
    var ds = desktops();
    var pluginId = \"$plugin_id\";
    var videoPath = \"$video\";
    for (var i = 0; i < ds.length; ++i) {
      var d = ds[i];
      d.wallpaperPlugin = pluginId;
      d.currentConfigGroup = Array(\"Wallpaper\", pluginId, \"General\");
      d.writeConfig(\"VideoUrls\", JSON.stringify([{filename: videoPath, enabled: true, loop: true}]));
      d.writeConfig(\"MuteMode\", \"5\");
      d.writeConfig(\"PauseMode\", \"0\");
      d.writeConfig(\"ResumeLastVideo\", \"true\");
    }
  " >/dev/null 2>&1; then
    mkdir -p "$(dirname "$marker")"
    touch "$marker"
    printf '%s\n' 'SETH-OS: animated savanna video wallpaper configured.'
    exit 0
  fi
  printf '%s\n' 'SETH-OS: video wallpaper setup failed; falling back to the 4K still image.' >&2
fi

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
    printf '%s\n' 'SETH-OS: 4K wallpaper application failed; it will be retried next login.' >&2
    exit 1
  fi
else
  printf '%s\n' 'SETH-OS: no local wallpaper asset was found.' >&2
fi
