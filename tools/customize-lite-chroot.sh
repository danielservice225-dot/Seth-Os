#!/usr/bin/env bash
set -Eeuo pipefail

fail(){ printf 'ERROR: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "Run as root inside Cubic's customization terminal."
[[ -r /etc/os-release ]] || fail "Missing /etc/os-release."
# shellcheck disable=SC1091
. /etc/os-release
[[ "${ID:-}" == ubuntu ]] || fail "Expected an Ubuntu-family filesystem."
[[ "${VERSION_ID:-}" == 26.04 ]] || fail "Expected Ubuntu 26.04 base; detected ${VERSION_ID:-unknown}."
[[ "$(dpkg --print-architecture)" == amd64 ]] || fail "Only amd64 is supported in this prototype."

ROOT_DIR="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
MANIFEST="$ROOT_DIR/packages/lite-26.04.txt"
WALLPAPER="$ROOT_DIR/branding/seth-os-wallpaper.svg"
WELCOME="$ROOT_DIR/branding/welcome.html"
[[ -s "$MANIFEST" && -s "$WALLPAPER" && -s "$WELCOME" ]] || fail "Project files missing. Clone the SETH-OS branch into /tmp/seth-os first."

mapfile -t packages < <(sed -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' "$MANIFEST")
(("${#packages[@]}" > 0)) || fail "Package manifest is empty."

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends "${packages[@]}"

install -d -m 0755 /usr/share/backgrounds/seth-os /usr/share/seth-os /usr/share/applications
install -m 0644 "$WALLPAPER" /usr/share/backgrounds/seth-os/wallpaper.svg
install -d -m 0755 /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml
cat > /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml <<'XFCE'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="desktop" type="empty">
    <property name="backdrop" type="empty">
      <property name="screen0" type="empty">
        <property name="monitorVirtual-1" type="empty">
          <property name="workspace0" type="empty">
            <property name="last-image" type="string" value="/usr/share/backgrounds/seth-os/wallpaper.svg"/>
            <property name="image-style" type="int" value="5"/>
          </property>
        </property>
      </property>
    </property>
  </property>
</channel>
XFCE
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
chmod 0755 /etc/skel/Desktop/seth-os-welcome.desktop

cat > /etc/skel/README-SETH-OS.txt <<'INFO'
SETH-OS Lite — édition de test
Bienvenue. Connectez-vous à Internet pour les mises à jour de sécurité.
Cette image est un prototype : sauvegardez vos données et signalez les problèmes.
L'assistant IA, lorsqu'il sera disponible, restera facultatif et soumis à votre accord.
INFO

printf '\nSETH-OS Lite customization complete. No base desktop packages were removed.\n'
