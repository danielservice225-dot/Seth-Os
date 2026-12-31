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
WELCOME="$ROOT_DIR/branding/welcome.html"
GUI="$ROOT_DIR/gui/sethia-desktop.py"
LAUNCHER="$ROOT_DIR/tools/launch-sethia-desktop.sh"
FIRST_LOGIN="$ROOT_DIR/tools/apply-branding-first-login.sh"
[[ -s "$MANIFEST" && -s "$WELCOME" && -s "$GUI" && -s "$LAUNCHER" && -s "$FIRST_LOGIN" && -s "$ROOT_DIR/docs/SETHIA.md" && -s "$ROOT_DIR/branding/konsole/SETH-OS-Glass.colors" && -s "$ROOT_DIR/branding/konsole/SETH-OS.profile" && -s "$ROOT_DIR/tools/apply-konsole-branding.sh" && -s "$ROOT_DIR/tools/apply-panel-layout.sh" && -s "$ROOT_DIR/tools/brand-session-and-system-identity.sh" && -s "$ROOT_DIR/tools/apply-window-appearance.sh" && -s "$ROOT_DIR/branding/SETH-OS.colors" && -s "$ROOT_DIR/branding/PHOTO-CREDITS.md" && -s "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/metadata.json" && -s "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/contents/layout.js" && -s "$ROOT_DIR/branding/sddm/theme.conf.user" && -s "$ROOT_DIR/branding/calamares/branding.desc" && -s "$ROOT_DIR/branding/plymouth/seth-os.plymouth" && -s "$ROOT_DIR/tools/apply-calamares-branding.sh" && -s "$ROOT_DIR/tools/apply-plymouth-branding.sh" ]] || fail "Project files missing. Clone the SETH-OS branch into /tmp/seth-os first."
mapfile -t packages < <(sed -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' "$MANIFEST")
(("${#packages[@]}" > 0)) || fail "Package manifest is empty."

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends "${packages[@]}"

# Download the generated photographic-style 4K wallpaper and validate its actual JPEG dimensions.
WALLPAPER_DIR="/usr/share/wallpapers/SETH-OS/contents/images"
WALLPAPER="$WALLPAPER_DIR/3840x2160.jpg"
WALLPAPER_URL="https://cdn.creativeclaw.co/u/f262e0ab/images/291ec8af-9660-4647-9590-3e57b1694a5e.jpg"
rm -f /usr/share/sddm/themes/breeze/seth-os-background.svg /usr/share/sddm/themes/breeze/seth-os-background.jpg
rm -rf /usr/share/wallpapers/SETH-OS
install -d -m 0755 "$WALLPAPER_DIR"
curl -fL --retry 3 --connect-timeout 20 "$WALLPAPER_URL" -o "$WALLPAPER"
python3 - "$WALLPAPER" <<'PY'
import os, sys
path = sys.argv[1]
if os.path.getsize(path) < 500_000:
    raise SystemExit("SETH-OS wallpaper download is unexpectedly small.")
with open(path, "rb") as f:
    data = f.read()
if len(data) < 2 or data[0] != 255 or data[1] != 216:
    raise SystemExit("SETH-OS wallpaper is not a JPEG.")
sof = {0xC0, 0xC1, 0xC2, 0xC3, 0xC5, 0xC6, 0xC7, 0xC9, 0xCA, 0xCB, 0xCD, 0xCE, 0xCF}
i = 2
dimensions = None
while i < len(data) - 9:
    if data[i] != 0xFF:
        i += 1
        continue
    while i < len(data) and data[i] == 0xFF:
        i += 1
    if i >= len(data):
        break
    marker = data[i]
    i += 1
    if marker in (0xD8, 0xD9) or 0xD0 <= marker <= 0xD7:
        continue
    if i + 2 > len(data):
        break
    length = int.from_bytes(data[i:i+2], "big")
    if length < 2 or i + length > len(data):
        break
    if marker in sof:
        height = int.from_bytes(data[i+3:i+5], "big")
        width = int.from_bytes(data[i+5:i+7], "big")
        dimensions = (width, height)
        break
    i += length
if not dimensions or dimensions[0] < 3840 or dimensions[1] < 2160:
    raise SystemExit(f"SETH-OS wallpaper must be at least 3840x2160; got {dimensions}.")
print(f"SETH-OS 4K wallpaper validated: {dimensions[0]}x{dimensions[1]}")
PY

bash "$ROOT_DIR/tools/apply-calamares-branding.sh"
bash "$ROOT_DIR/tools/apply-plymouth-branding.sh"
install -d -m 0755 /usr/share/seth-os /usr/share/applications /usr/share/doc/seth-os /usr/libexec /etc/xdg/autostart /usr/share/sddm/themes/breeze
install -m 0644 "$WALLPAPER" /usr/share/sddm/themes/breeze/seth-os-background.jpg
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
install -d -m 0755 /usr/share/konsole
install -m 0644 "$ROOT_DIR/branding/konsole/SETH-OS-Glass.colors" /usr/share/konsole/SETH-OS-Glass.colors
install -m 0644 "$ROOT_DIR/branding/konsole/SETH-OS.profile" /usr/share/konsole/SETH-OS.profile
install -m 0755 "$ROOT_DIR/tools/apply-konsole-branding.sh" /usr/libexec/seth-os-apply-konsole-branding
install -m 0755 "$ROOT_DIR/tools/apply-panel-layout.sh" /usr/libexec/seth-os-apply-panel-layout
install -m 0755 "$ROOT_DIR/tools/brand-session-and-system-identity.sh" /usr/libexec/seth-os-brand-session
install -m 0755 "$ROOT_DIR/tools/apply-window-appearance.sh" /usr/libexec/seth-os-apply-window-appearance
install -d -m 0755 /usr/share/color-schemes
install -m 0644 "$ROOT_DIR/branding/SETH-OS.colors" /usr/share/color-schemes/SETH-OS.colors
install -d -m 0755 /usr/share/plasma/layout-templates/seth-os-dock/contents
install -m 0644 "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/metadata.json" /usr/share/plasma/layout-templates/seth-os-dock/metadata.json
install -m 0644 "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/contents/layout.js" /usr/share/plasma/layout-templates/seth-os-dock/contents/layout.js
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
printf "[Plugins]\\nblurEnabled=true\\n\\n[Effect-blur]\\nBlurStrength=8\\nNoiseStrength=2\\n" > /etc/skel/.config/kwinrc
install -m 0644 "$ROOT_DIR/branding/konsole/SETH-OS.profile" /etc/skel/.local/share/konsole/SETH-OS.profile
printf "[Desktop Entry]\nDefaultProfile=SETH-OS.profile\nProfile=SETH-OS.profile\n" > /etc/skel/.config/konsolerc
cp /usr/share/applications/seth-os-welcome.desktop /etc/skel/Desktop/
chmod 0644 /etc/skel/Desktop/seth-os-welcome.desktop
cat > /etc/skel/README-SETH-OS.txt <<'INFO'
SETH-OS Plasma — édition prototype
Bienvenue. Installez les mises à jour de sécurité régulièrement.
Cette image est un prototype : sauvegardez vos données et signalez les problèmes.
SETHIA est facultative. Le modèle IA et son moteur ne sont pas inclus dans l'ISO.
Le fond d’écran photoréaliste SETH-OS 4K est appliqué automatiquement à la première ouverture de session KDE.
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
printf 'SETH-OS downloads and validates a 4K photorealistic wallpaper; no illustrated wallpaper or slideshow is installed.\\n'
printf 'The SETH-OS 4K wallpaper is applied at first KDE login. SETHIA remains optional.\\n'
