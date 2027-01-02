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
FIRST_LOGIN="$ROOT_DIR/tools/apply-branding-first-login.sh"
[[ -s "$MANIFEST" && -s "$FIRST_LOGIN" && -s "$ROOT_DIR/branding/konsole/SETH-OS-Glass.colors" && -s "$ROOT_DIR/branding/konsole/SETH-OS.profile" && -s "$ROOT_DIR/tools/apply-konsole-branding.sh" && -s "$ROOT_DIR/tools/apply-panel-layout.sh" && -s "$ROOT_DIR/tools/brand-session-and-system-identity.sh" && -s "$ROOT_DIR/tools/apply-window-appearance.sh" && -s "$ROOT_DIR/branding/SETH-OS.colors" && -s "$ROOT_DIR/branding/PHOTO-CREDITS.md" && -s "$ROOT_DIR/tools/validate-wallpaper.py" && -s "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/metadata.json" && -s "$ROOT_DIR/branding/plasma-layout-template/seth-os-dock/contents/layout.js" && -s "$ROOT_DIR/branding/sddm/theme.conf.user" && -s "$ROOT_DIR/branding/calamares/branding.desc" && -s "$ROOT_DIR/branding/plymouth/seth-os.plymouth" && -s "$ROOT_DIR/tools/apply-calamares-branding.sh" && -s "$ROOT_DIR/tools/apply-plymouth-branding.sh" && -s "$ROOT_DIR/tools/install-video-wallpaper.sh" && -s "$ROOT_DIR/tools/apply-seth-os-visual-branding.sh" && -s "$ROOT_DIR/branding/assets/seth-os-logo.svg" && -s "$ROOT_DIR/branding/assets/seth-os-splash.webp" ]] || fail "Project files missing. Clone the SETH-OS branch into /tmp/seth-os first."
mapfile -t packages < <(sed -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' "$MANIFEST")
(("${#packages[@]}" > 0)) || fail "Package manifest is empty."

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends "${packages[@]}"

# Prepare all four approved Recraft wallpapers in a staging directory first.
# Existing wallpapers remain untouched unless every download, conversion and validation succeeds.
WALLPAPER_ROOT="/usr/share/wallpapers"
WALLPAPER_DIR="$WALLPAPER_ROOT/SETH-OS/contents/images"
WALLPAPER="$WALLPAPER_DIR/3840x2160.jpg"
WALLPAPER_STAGE="$(mktemp -d "$WALLPAPER_ROOT/.seth-os-wallpapers.XXXXXX")"
cleanup_wallpaper_stage(){ rm -rf "$WALLPAPER_STAGE"; }
trap cleanup_wallpaper_stage EXIT

RECRAFT_WALLPAPERS=(
  "https://img.recraft.ai/c0-wIBgSGrUDr3qQchVQO3GBsVi-DN5zc3uSSDgUFD4/raw:1/plain/abs://prod/images/408b5448-16e6-41b3-b535-36eea9dadb71"
  "https://img.recraft.ai/Kuy9BWAxeJ9lUmBzKwyD3xCCm-4i7JKuKe5CJ2_IumM/raw:1/plain/abs://prod/images/d03f90c8-39d8-46df-9e1f-7e5b71f37203"
  "https://img.recraft.ai/gHPbFA49Y3iNAPmYE0A1lmThfwe0OnCXWRDCyQjSsOY/raw:1/plain/abs://prod/images/5af70893-8de9-4a72-9c7f-f822cf169971"
  "https://img.recraft.ai/YipGt4U4serKamDpkaD18jKlT3ojKai3t5dd9ybuRc8/raw:1/plain/abs://prod/images/e399ba98-2bb4-47c9-b9ae-23d2bdef53c5"
)
for index in 0 1 2 3; do
  source_file="$WALLPAPER_STAGE/source-$((index + 1)).image"
  output_file="$WALLPAPER_STAGE/seth-os-$((index + 1)).jpg"
  curl -fL --retry 3 --connect-timeout 20 "${RECRAFT_WALLPAPERS[$index]}" -o "$source_file"
  ffmpeg -hide_banner -loglevel error -y -i "$source_file" \
    -vf "scale=3840:2160:force_original_aspect_ratio=increase,crop=3840:2160" \
    -frames:v 1 -q:v 2 "$output_file"
  python3 "$ROOT_DIR/tools/validate-wallpaper.py" "$output_file" 3840 2160
done

# Commit the wallpaper set only after all four 4K JPEGs have passed validation.
install -d -m 0755 "$WALLPAPER_ROOT"
rm -rf "$WALLPAPER_ROOT/SETH-OS"
install -d -m 0755 "$WALLPAPER_DIR"
for index in 1 2 3 4; do
  install -m 0644 "$WALLPAPER_STAGE/seth-os-$index.jpg" "$WALLPAPER_DIR/seth-os-$index.jpg"
done
cp "$WALLPAPER_DIR/seth-os-1.jpg" "$WALLPAPER"
rm -f /usr/share/sddm/themes/breeze/seth-os-background.svg /usr/share/sddm/themes/breeze/seth-os-background.jpg
cleanup_wallpaper_stage
trap - EXIT

# Build the native Plasma 6 video-wallpaper plugin and install the generated SETH-OS clip.
bash "$ROOT_DIR/tools/install-video-wallpaper.sh"

install -d -m 0755 /usr/share/seth-os /usr/share/applications /usr/share/doc/seth-os /usr/libexec /etc/xdg/autostart /usr/share/sddm/themes/breeze
install -m 0644 "$ROOT_DIR/branding/sddm/theme.conf.user" /usr/share/sddm/themes/breeze/theme.conf.user
# Install the official PNG artwork consistently across GRUB, SDDM and Calamares.
bash "$ROOT_DIR/tools/apply-seth-os-visual-branding.sh"
bash "$ROOT_DIR/tools/apply-sddm-branding.sh"
bash "$ROOT_DIR/tools/apply-calamares-branding.sh"
bash "$ROOT_DIR/tools/apply-plymouth-branding.sh"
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
install -m 0755 "$FIRST_LOGIN" /usr/libexec/seth-os-first-login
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
chmod 0644 /etc/xdg/autostart/seth-os-first-login.desktop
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
Les fonctionnalités d'intelligence artificielle sont réservées à une version ultérieure.
Le fond d’écran photoréaliste SETH-OS 4K est appliqué automatiquement à la première ouverture de session KDE.
INFO


# Apply SETH-OS identity to KDE's About Distribution module and remove Kubuntu-only Live welcome artifacts.
install -d -m 0755 /etc/xdg
cat > /etc/xdg/kcm-about-distrorc <<'ABOUT'
[General]
LogoPath=/usr/share/seth-os/branding/logo.png
Name=SETH-OS
UseOSReleaseVersion=false
Version=1.0
Website=https://github.com/danielservice225-dot/Seth-Os
ABOUT

# Preserve any non-Kubuntu XDG config directories while removing the Kubuntu vendor path.
plasma_env="/etc/xdg/plasma-workspace/env/env.sh"
if [[ -f "$plasma_env" ]]; then
  cat > "$plasma_env" <<'PLASMAENV'
## SETH-OS: keep standard XDG configuration paths without Kubuntu-specific branding.
_xdg_dirs="${XDG_CONFIG_DIRS:-/etc/xdg}"
_xdg_clean=""
IFS=: read -r -a _xdg_parts <<< "$_xdg_dirs"
for _xdg_part in "${_xdg_parts[@]}"; do
  [[ -n "$_xdg_part" && "$_xdg_part" != *kubuntu-default-settings* ]] || continue
  if [[ -z "$_xdg_clean" ]]; then _xdg_clean="$_xdg_part"; else _xdg_clean="$_xdg_clean:$_xdg_part"; fi
done
export XDG_CONFIG_DIRS="${_xdg_clean:-/etc/xdg}"
unset _xdg_dirs _xdg_clean _xdg_parts _xdg_part
PLASMAENV
fi

# Plasma Welcome auto-discovers QML pages; disable only Kubuntu's branded page.
welcome_page="/usr/share/plasma/plasma-welcome/extra-pages/01-Kubuntu.qml"
if [[ -f "$welcome_page" ]]; then
  mv "$welcome_page" "$welcome_page.disabled"
fi

# Do not seed Kubuntu/KFocus-branded web shortcuts into new Live or installed user desktops.
# Keep the underlying documentation package available; remove only its desktop shortcut.
rm -f /etc/skel/Desktop/org.kubuntu.web.home.desktop
rm -f /etc/skel/Desktop/org.kfocus.web.howtos.desktop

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
printf 'SETH-OS 1.0\n\l\n' > /etc/issue
printf 'SETH-OS 1.0\n' > /etc/issue.net

/usr/libexec/seth-os-brand-session

printf 'SETH-OS Plasma customization complete. KDE Plasma, Ubuntu package identity, drivers and security repositories were preserved. Visible desktop-session labels use SETH-OS.\n'
printf 'SETH-OS downloads and validates a 4K photorealistic wallpaper; no illustrated wallpaper or slideshow is installed.\n'
printf 'The generated savanna video is installed and configured as the looping KDE desktop wallpaper; audio is muted by default.\n'
printf 'The 4K still image remains available as a fallback and for SDDM/Calamares.\n'
