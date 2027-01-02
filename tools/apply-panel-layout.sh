#!/usr/bin/env bash
set -Eeuo pipefail

[[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* || "${DESKTOP_SESSION:-}" == *"plasma"* ]] || exit 0
template="/usr/share/plasma/layout-templates/seth-os-dock/contents/layout.js"
config="$HOME/.config/plasma-org.kde.plasma.desktop-appletsrc"
state="$HOME/.config/seth-os/panel-layout-v1"
[[ -s "$template" ]] || exit 0
[[ ! -e "$state" ]] || exit 0

qdbus_bin=""
for candidate in qdbus6 qdbus; do
  if command -v "$candidate" >/dev/null 2>&1; then qdbus_bin="$(command -v "$candidate")"; break; fi
done
[[ -n "$qdbus_bin" ]] || { echo "SETH-OS: qdbus not available; keeping current panel." >&2; exit 0; }

mkdir -p "$(dirname "$state")"
if [[ -f "$config" ]]; then
  backup="$HOME/.config/seth-os/panel-backup-$(date +%Y%m%d-%H%M%S).rc"
  cp -a "$config" "$backup"
fi

# Create the new dock first. Remove old panels only if the new template loaded
# and produced a panel, so a failed template never leaves the desktop panel-less.
js='var oldIds = panelIds.slice();
var loaded = loadTemplate("seth-os-dock");
var newIds = panelIds.filter(function(id) { return oldIds.indexOf(id) === -1; });
if (loaded && newIds.length > 0) {
  oldIds.forEach(function(id) {
    var oldPanel = panelById(id);
    if (oldPanel) oldPanel.remove();
  });
  "SETHOS_PANEL_APPLIED";
} else {
  "SETHOS_PANEL_FAILED";
}'
result="$("$qdbus_bin" org.kde.plasmashell /PlasmaShell evaluateScript "$js" 2>&1 || true)"
if [[ "$result" == *"SETHOS_PANEL_APPLIED"* ]]; then
  touch "$state"
  echo "SETH-OS centered dock applied."
else
  echo "SETH-OS: centered dock was not applied; existing panel kept. $result" >&2
fi
