#!/usr/bin/env bash
set -Eeuo pipefail
fail(){ printf 'ERROR: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "Run as root inside Cubic's customization terminal."
[[ -r /etc/os-release ]] || fail "Missing /etc/os-release."
. /etc/os-release
[[ "${ID:-}" == ubuntu && "${VERSION_ID:-}" == 26.04 ]] || fail "Expected Kubuntu/Ubuntu 26.04 base."
[[ "$(dpkg --print-architecture)" == amd64 ]] || fail "Only amd64 is supported."
dpkg-query -W -f='${Status}' plasma-desktop 2>/dev/null | grep -q "install ok installed" || fail "Use the official Kubuntu Desktop ISO."

ROOT_DIR="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
MANIFEST="$ROOT_DIR/packages/plasma-26.04.txt"
WALLPAPER="$ROOT_DIR/branding/seth-os-wallpaper.svg"
WELCOME="$ROOT_DIR/branding/welcome.html"
GUI="$ROOT_DIR/gui/sethia-desktop.py"
LAUNCHER="$ROOT_DIR/tools/launch-sethia-desktop.sh"
FIRST_LOGIN="$ROOT_DIR/tools/apply-branding-first-login.sh"
[[ -s "$MANIFEST" && -s "$WALLPAPER" && -s "$WELCOME" && -s "$GUI" && -s "$LAUNCHER" && -s "$FIRST_LOGIN" && -s "$ROOT_DIR/docs/SETHIA.md" && -s "$ROOT_DIR/branding/seth-os-wallpaper-aurora.svg" && -s "$ROOT_DIR/branding/seth-os-wallpaper-lagoon.svg" && -s "$ROOT_DIR/branding/seth-os-wallpaper-elephant.svg" && -s "$ROOT_DIR/branding/seth-os-wallpaper-elephant-night.svg" && -s "$ROOT_DIR/branding/plasma-theme/metadata.json" && -s "$ROOT_DIR/branding/plasma-theme/plasmarc" && -s "$ROOT_DIR/branding/plasma-theme/widgets/panel-background.svg" && -s "$ROOT_DIR/branding/konsole/SETH-OS-Glass.colors" && -s "$ROOT_DIR/branding/konsole/SETH-OS.profile" && -s "$ROOT_DIR/tools/apply-konsole-branding.sh" && -s "$ROOT_DIR/tools/apply-panel-layout.sh" && -s "$ROOT_DIR/tools/brand-session-and-system-identity.sh" && -s "$ROOT_DIR/tools/apply-window-appearance.sh" && -s "$ROOT_DIR/branding/SETH-OS.colors" && -s "$ROOT_DIR/branding/aurorae/SETH-OS-MacGlass/metadata.desktop" && -s "$ROOT_DIR/branding/aurorae/SETH-OS-MacGlass/SETH-OS-MacGlassrc" && -s "$ROOT_DIR/branding/aurorae/SETH-OS-MacGlass/decoration.svg" && -s "$ROOT_DIR/branding/aurorae/SETH-OS-MacGlass/close.svg" && -s "$ROOT_DIR/branding/aurorae/SETH-OS-MacGlass/minimize.svg" && -s "$ROOT_DIR/branding/aurorae/SETH-OS-MacGlass/maximize.svg" && -s "$ROOT_DIR/branding/aurorae/SETH-OS-MacGlass/restore.svg" && -s "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/metadata.json" && -s "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/contents/layout.js" && -s "$ROOT_DIR/branding/sddm/theme.conf.user" && -s "$ROOT_DIR/branding/calamares/branding.desc" && -s "$ROOT_DIR/tools/apply-calamares-branding.sh" && -s "$ROOT_DIR/tools/apply-plymouth-branding.sh" ]] || fail "Project files missing. Clone the SETH-OS branch into /tmp/seth-os first."
mapfile -t packages < <(sed -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' "$MANIFEST")
(("${#packages[@]}" > 0)) || fail "Package manifest is empty."

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends "${packages[@]}"
bash "$ROOT_DIR/tools/apply-calamares-branding.sh"
bash "$ROOT_DIR/tools/apply-plymouth-branding.sh"
install -d -m 0755 /usr/share/wallpapers/SETH-OS/contents/images /usr/share/seth-os /usr/share/applications /usr/share/doc/seth-os /usr/libexec /etc/xdg/autostart /usr/share/sddm/themes/breeze
install -m 0644 "$WALLPAPER" /usr/share/wallpapers/SETH-OS/contents/images/2560x1440.svg
install -m 0644 "$ROOT_DIR/branding/sddm/theme.conf.user" /usr/share/sddm/themes/breeze/theme.conf.user
install -d -m 0755 /etc/xdg /etc/skel/.config
cat > /etc/xdg/kdeglobals <<'ICONTHEME'
[Icons]
Theme=Papirus-Dark
ICONTHEME
cat > /etc/skel/.config/kdeglobals <<'ICONTHEME'
[Icons]
Theme=Papirus-Dark
ICONTHEME
install -m 0644 "$ROOT_DIR/branding/seth-os-wallpaper-elephant.svg" /usr/share/sddm/themes/breeze/seth-os-background.svg
install -m 0644 "$ROOT_DIR/branding/seth-os-wallpaper-aurora.svg" /usr/share/wallpapers/SETH-OS/contents/images/aurora-2560x1440.svg
install -m 0644 "$ROOT_DIR/branding/seth-os-wallpaper-lagoon.svg" /usr/share/wallpapers/SETH-OS/contents/images/lagoon-2560x1440.svg
install -m 0644 "$ROOT_DIR/branding/seth-os-wallpaper-elephant.svg" /usr/share/wallpapers/SETH-OS/contents/images/elephant-cote-divoire-2560x1440.svg
install -m 0644 "$ROOT_DIR/branding/seth-os-wallpaper-elephant-night.svg" /usr/share/wallpapers/SETH-OS/contents/images/elephant-night-2560x1440.svg
install -d -m 0755 /usr/share/konsole /usr/share/plasma/desktoptheme/SETH-OS/widgets
install -m 0644 "$ROOT_DIR/branding/konsole/SETH-OS-Glass.colors" /usr/share/konsole/SETH-OS-Glass.colors
install -m 0644 "$ROOT_DIR/branding/konsole/SETH-OS.profile" /usr/share/konsole/SETH-OS.profile
install -m 0755 "$ROOT_DIR/tools/apply-konsole-branding.sh" /usr/libexec/seth-os-apply-konsole-branding
install -m 0755 "$ROOT_DIR/tools/apply-panel-layout.sh" /usr/libexec/seth-os-apply-panel-layout
install -m 0755 "$ROOT_DIR/tools/brand-session-and-system-identity.sh" /usr/libexec/seth-os-brand-session
install -m 0755 "$ROOT_DIR/tools/apply-window-appearance.sh" /usr/libexec/seth-os-apply-window-appearance
install -d -m 0755 /usr/share/color-schemes
install -m 0644 "$ROOT_DIR/branding/SETH-OS.colors" /usr/share/color-schemes/SETH-OS.colors
install -d -m 0755 /usr/share/aurorae/themes/SETH-OS-MacGlass
install -m 0644 "$ROOT_DIR/branding/aurorae/SETH-OS-MacGlass/"* /usr/share/aurorae/themes/SETH-OS-MacGlass/
install -m 0644 "$ROOT_DIR/branding/plasma-theme/metadata.json" /usr/share/plasma/desktoptheme/SETH-OS/metadata.json
install -m 0644 "$ROOT_DIR/branding/plasma-theme/plasmarc" /usr/share/plasma/desktoptheme/SETH-OS/plasmarc
install -m 0644 "$ROOT_DIR/branding/plasma-theme/widgets/panel-background.svg" /usr/share/plasma/desktoptheme/SETH-OS/widgets/panel-background.svg
install -d -m 0755 /usr/share/plasma/layout-templates/seth-os-dock/contents
install -m 0644 "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/metadata.json" /usr/share/plasma/layout-templates/seth-os-dock/metadata.json
install -m 0644 "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/contents/layout.js" /usr/share/plasma/layout-templates/seth-os-dock/contents/layout.js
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
    "Description": "Collection of original SETH-OS desktop wallpapers",
    "Version": "1.0",
    "License": "CC0-1.0"
  }
}
WALLPAPERJSON
install -m 0644 "$WELCOME" /usr/share/seth-os/welcome.html
install -m 0644 "$GUI" /usr/share/seth-os/sethia-desktop.py
install -m 0755 "$LAUNCHER" /usr/share/seth-os/launch-sethia-desktop.sh
install -m 0755 "$FIRST_LOGIN" /usr/libexec/seth-os-first-login
install -m 0644 "$ROOT_DIR/docs/SETHIA.md" /usr/share/doc/seth-os/SETHIA.md
cat > /etc/xdg/autostart/seth-os-first-login.desktop <<'AUTOSTART'
[Desktop Entry]
Type=Application
Name=SETH-OS first-login setup
Exec=/usr/libexec/seth-os-first-login
OnlyShowIn=KDE;
NoDisplay=true
X-KDE-autostart-phase=1
AUTOSTART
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
cat > /usr/share/applications/sethia.desktop <<'DESKTOP'
[Desktop Entry]
Version=1.0
Type=Application
Name=SETHIA
Comment=Assistant local de SETH-OS
Exec=/usr/share/seth-os/launch-sethia-desktop.sh
Icon=utilities-terminal
Terminal=false
Categories=Utility;Chat;
DESKTOP
chmod 0644 /usr/share/applications/seth-os-welcome.desktop /usr/share/applications/sethia.desktop /etc/xdg/autostart/seth-os-first-login.desktop
install -d -m 0755 /etc/skel/Desktop /etc/skel/.config /etc/skel/.local/share/konsole
printf "[org.kde.kdecoration2]\\nlibrary=org.kde.kwin.aurorae\\ntheme=SETH-OS-MacGlass\\nButtonsOnLeft=XIA\\nButtonsOnRight=\\n\\n[Plugins]\\nblurEnabled=true\\n" > /etc/skel/.config/kwinrc
install -m 0644 "$ROOT_DIR/branding/konsole/SETH-OS.profile" /etc/skel/.local/share/konsole/SETH-OS.profile
printf "[Desktop Entry]\nDefaultProfile=SETH-OS.profile\nProfile=SETH-OS.profile\n" > /etc/skel/.config/konsolerc
cp /usr/share/applications/seth-os-welcome.desktop /etc/skel/Desktop/
chmod 0644 /etc/skel/Desktop/seth-os-welcome.desktop
cat > /etc/skel/README-SETH-OS.txt <<'INFO'
SETH-OS Plasma — édition prototype
Bienvenue. Installez les mises à jour de sécurité régulièrement.
Cette image est un prototype : sauvegardez vos données et signalez les problèmes.
SETHIA est facultative. Le modèle IA et son moteur ne sont pas inclus dans l'ISO.
Le fond d'écran SETH-OS est appliqué automatiquement à la première ouverture de session KDE.
INFO

# Change the human-readable identity, but preserve ID=ubuntu for package compatibility.
OS_RELEASE="/usr/lib/os-release"
if [[ -f "$OS_RELEASE" ]]; then
  sed -i -e 's/^NAME=.*/NAME="SETH-OS"/' \
         -e 's/^PRETTY_NAME=.*/PRETTY_NAME="SETH-OS 1.0 (KDE Plasma)"/' \
         "$OS_RELEASE"
fi
if [[ -f /etc/lsb-release ]]; then
  sed -i -e 's/^DISTRIB_ID=.*/DISTRIB_ID=SETH-OS/' \
         -e 's/^DISTRIB_DESCRIPTION=.*/DISTRIB_DESCRIPTION="SETH-OS 1.0"/' \
         /etc/lsb-release
fi
printf 'SETH-OS 1.0\\n\\l\\n' > /etc/issue
printf 'SETH-OS 1.0\\n' > /etc/issue.net

/usr/libexec/seth-os-brand-session

printf '\\nSETH-OS Plasma customization complete. KDE Plasma, Ubuntu package identity, drivers and security repositories were preserved. Visible desktop-session labels use SETH-OS.\\n'
printf 'SETH-OS wallpaper collection installed, including two Côte d’Ivoire elephant editions. The Plasma panel layout is not forced until validated on the target Plasma build.\\n'
printf 'Automatic wallpaper setup runs at first KDE login. SETHIA remains optional.\\n'
