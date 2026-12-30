#!/usr/bin/env bash
set -Eeuo pipefail

fail(){ printf 'ERROR: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "Run as root inside Cubic's customization terminal."
[[ -r /etc/os-release ]] || fail "Missing /etc/os-release."
# shellcheck disable=SC1091
. /etc/os-release
[[ "${ID:-}" == ubuntu && "${VERSION_ID:-}" == 26.04 ]] || fail "Expected Kubuntu/Ubuntu 26.04 base."
[[ "$(dpkg --print-architecture)" == amd64 ]] || fail "Only amd64 is supported."
dpkg-query -W -f='${Status}' plasma-desktop 2>/dev/null | grep -q "install ok installed" || fail "This source image does not contain KDE Plasma. Use the official Kubuntu Desktop ISO."

ROOT_DIR="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
MANIFEST="$ROOT_DIR/packages/plasma-26.04.txt"
WALLPAPER="$ROOT_DIR/branding/seth-os-wallpaper.svg"
WELCOME="$ROOT_DIR/branding/welcome.html"
[[ -s "$MANIFEST" && -s "$WALLPAPER" && -s "$WELCOME" ]] || fail "Project files missing. Clone the SETH-OS branch into /tmp/seth-os first."

mapfile -t packages < <(sed -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' "$MANIFEST")
(("${#packages[@]}" > 0)) || fail "Package manifest is empty."

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends "${packages[@]}"

install -d -m 0755 /usr/share/wallpapers/SETH-OS/contents/images /usr/share/seth-os /usr/share/applications
install -m 0644 "$WALLPAPER" /usr/share/wallpapers/SETH-OS/contents/images/1920x1080.svg
cat > /usr/share/wallpapers/SETH-OS/metadata.desktop <<'WALLPAPER'
[Desktop Entry]
Name=SETH-OS
X-KDE-PluginInfo-Name=SETH-OS
X-KDE-PluginInfo-Author=SETH-OS Project
X-KDE-PluginInfo-License=CC0-1.0
WALLPAPER
cat > /usr/share/wallpapers/SETH-OS/metadata.json <<'WALLPAPERJSON'
{
  "KPlugin": {
    "Id": "SETH-OS",
    "Name": "SETH-OS",
    "Description": "Original SETH-OS desktop wallpaper",
    "Version": "1.0",
    "License": "CC0-1.0"
  }
}
WALLPAPERJSON
install -m 0644 "$WELCOME" /usr/share/seth-os/welcome.html
cat > /usr/share/applications/seth-os-welcome.desktop <<'DESKTOP'
[Desktop Entry]
Version=1.0
Type=Application
Name=Bienvenue sur SETH-OS
Name[fr]=Bienvenue sur SETH-OS
Comment=Découvrir cette édition de SETH-OS
Exec=xdg-open /usr/share/seth-os/welcome.html
Icon=help-about
Terminal=false
Categories=System;Documentation;
DESKTOP
chmod 0644 /usr/share/applications/seth-os-welcome.desktop
install -d -m 0755 /etc/skel/Desktop
cp /usr/share/applications/seth-os-welcome.desktop /etc/skel/Desktop/
chmod 0644 /etc/skel/Desktop/seth-os-welcome.desktop

cat > /etc/skel/README-SETH-OS.txt <<'INFO'
SETH-OS Plasma — édition de test
Bienvenue. Connectez-vous à Internet pour les mises à jour de sécurité.
Cette image est un prototype : sauvegardez vos données et signalez les problèmes.
L'assistant IA, lorsqu'il sera disponible, restera facultatif et soumis à votre accord.
Le fond d'écran SETH-OS est disponible dans les paramètres de fond d'écran Plasma.
INFO

printf '\nSETH-OS Plasma customization complete. KDE Plasma and base packages were preserved.\n'
