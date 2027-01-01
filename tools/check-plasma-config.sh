#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
required=(packages/plasma-26.04.txt tools/inspect-live-branding.sh branding/welcome.html tools/install-cubic-builder.sh tools/customize-plasma-chroot.sh tools/apply-branding-first-login.sh tools/verify-iso.sh tools/apply-konsole-branding.sh tools/apply-panel-layout.sh tools/brand-session-and-system-identity.sh tools/apply-window-appearance.sh tools/apply-calamares-branding.sh tools/apply-plymouth-branding.sh tools/apply-seth-os-visual-branding.sh tools/install-video-wallpaper.sh branding/calamares/branding.desc branding/plymouth/seth-os.plymouth branding/plymouth/seth-os.script branding/sddm/theme.conf.user branding/assets/seth-os-logo.png branding/assets/seth-os-splash.png tools/validate-wallpaper.py branding/PHOTO-CREDITS.md)
for f in "${required[@]}"; do [[ -s "$root/$f" ]] || { echo "Missing or empty: $f" >&2; exit 1; }; done
bash -n "$root"/tools/*.sh
grep -q '^ca-certificates$' "$root/packages/plasma-26.04.txt"
grep -q '^libplasma-dev$' "$root/packages/plasma-26.04.txt"
grep -q '^qml6-module-qtmultimedia$' "$root/packages/plasma-26.04.txt"
grep -q '^qml6-module-qt5compat-graphicaleffects$' "$root/packages/plasma-26.04.txt"
! grep -Eiq '^(xfce4|xubuntu-desktop)' "$root/packages/plasma-26.04.txt"
grep -q 'preserve ID=ubuntu' "$root/tools/customize-plasma-chroot.sh"
grep -q 'install-video-wallpaper.sh' "$root/tools/customize-plasma-chroot.sh"
grep -q 'apply-seth-os-visual-branding.sh' "$root/tools/customize-plasma-chroot.sh"
grep -q 'apply-plymouth-branding.sh' "$root/tools/customize-plasma-chroot.sh"
grep -q 'VideoUrls' "$root/tools/apply-branding-first-login.sh"
grep -q 'luisbocanegra.smart.video.wallpaper.reborn' "$root/tools/apply-branding-first-login.sh"
grep -q 'seth-os-savanna.mp4' "$root/tools/install-video-wallpaper.sh"
grep -q 'ffprobe' "$root/tools/install-video-wallpaper.sh"
grep -q 'Papirus-Dark' "$root/branding/sddm/theme.conf.user"
grep -q '^background=seth-os-background.png$' "$root/branding/sddm/theme.conf.user"
grep -q '^productWelcome: seth-os-boot-splash.png$' "$root/branding/calamares/branding.desc"
grep -q 'seth-os-boot-splash.png' "$root/tools/apply-calamares-branding.sh"
grep -q 'seth-os-splash.png' "$root/tools/apply-plymouth-branding.sh"
grep -q '^ModuleName=script$' "$root/branding/plymouth/seth-os.plymouth"
grep -q '^ScriptFile=seth-os.script$' "$root/branding/plymouth/seth-os.plymouth"
grep -q '3840x2160.jpg' "$root/tools/customize-plasma-chroot.sh"
grep -q 'validate-wallpaper.py' "$root/tools/customize-plasma-chroot.sh"
grep -q '3840 2160' "$root/tools/customize-plasma-chroot.sh"
python3 -m py_compile "$root/tools/validate-wallpaper.py"
file "$root/branding/assets/seth-os-logo.png" | grep -q 'PNG image data'
file "$root/branding/assets/seth-os-splash.png" | grep -q 'PNG image data'
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:|productLogo:' "$root/branding/calamares/branding.desc"
echo "SETH-OS branding configuration checks passed."
