#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in packages/plasma-26.04.txt tools/inspect-live-branding.sh branding/welcome.html tools/install-cubic-builder.sh tools/customize-plasma-chroot.sh tools/apply-branding-first-login.sh tools/verify-iso.sh tools/apply-konsole-branding.sh tools/apply-panel-layout.sh tools/brand-session-and-system-identity.sh tools/apply-window-appearance.sh tools/apply-calamares-branding.sh tools/apply-plymouth-branding.sh tools/install-video-wallpaper.sh branding/calamares/branding.desc tools/validate-wallpaper.py branding/PHOTO-CREDITS.md branding/plymouth/seth-os.plymouth branding/sddm/theme.conf.user; do
  [[ -s "$root/$f" ]] || { echo "Missing or empty: $f" >&2; exit 1; }
done
bash -n "$root/tools/install-cubic-builder.sh" "$root/tools/customize-plasma-chroot.sh" "$root/tools/inspect-live-branding.sh" "$root/tools/apply-konsole-branding.sh" "$root/tools/apply-panel-layout.sh" "$root/tools/brand-session-and-system-identity.sh" "$root/tools/apply-window-appearance.sh" "$root/tools/apply-branding-first-login.sh" "$root/tools/verify-iso.sh" "$root/tools/apply-calamares-branding.sh" "$root/tools/apply-plymouth-branding.sh" "$root/tools/install-video-wallpaper.sh"
grep -q '^ca-certificates
! grep -Eiq '^(xfce4|xubuntu-desktop)' "$root/packages/plasma-26.04.txt"
grep -q 'preserve ID=ubuntu' "$root/tools/customize-plasma-chroot.sh"
grep -q 'org.kde.color' "$root/tools/apply-branding-first-login.sh"
grep -q 'Papirus-Dark' "$root/branding/sddm/theme.conf.user"
grep -q 'plasma-apply-colorscheme SETH-OS' "$root/tools/apply-window-appearance.sh"
grep -q 'blurEnabled true' "$root/tools/apply-window-appearance.sh"
grep -q 'seth-os-dock' "$root/tools/customize-plasma-chroot.sh"
grep -q 'start-here-kde' "$root/branding/plasma-layout-template/seth-os-dock/contents/layout.js"
grep -q 'componentName: seth-os' "$root/branding/calamares/branding.desc"
grep -q 'productName: SETH-OS' "$root/branding/calamares/branding.desc"
grep -q 'productWelcome: seth-os-wallpaper-4k.jpg' "$root/branding/calamares/branding.desc"
grep -q 'background=seth-os-background.jpg' "$root/branding/sddm/theme.conf.user"
grep -q '3840x2160.jpg' "$root/tools/customize-plasma-chroot.sh"
grep -q 'validate-wallpaper.py' "$root/tools/customize-plasma-chroot.sh"
grep -q '3840 2160' "$root/tools/customize-plasma-chroot.sh"
python3 -m py_compile "$root/tools/validate-wallpaper.py"
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:|productLogo:' "$root/branding/calamares/branding.desc"
grep -q 'branding: seth-os' "$root/tools/apply-calamares-branding.sh"
grep -q '^ModuleName=details$' "$root/branding/plymouth/seth-os.plymouth"
! grep -q 'plymouth-theme-spinner' "$root/packages/plasma-26.04.txt"
! grep -E -e 'seth-os-wallpaper(-aurora|-lagoon|-elephant|-elephant-night)?\.svg' -e '2560x1440\.svg' "$root/tools/customize-plasma-chroot.sh" "$root/tools/apply-branding-first-login.sh" "$root/branding/sddm/theme.conf.user" >/dev/null
for f in "$root"/branding/seth-os-wallpaper*.svg "$root"/branding/aurorae/SETH-OS-MacGlass/*.svg "$root"/branding/plasma-theme/widgets/*.svg; do
  [[ ! -e "$f" ]] || { echo "Legacy hand-drawn SVG asset remains: $f" >&2; exit 1; }
done
echo "SETH-OS checks passed: native Breeze/Papirus UI, SETH-OS animated video wallpaper integration, no hand-drawn UI SVGs."
 "$root/packages/plasma-26.04.txt"
grep -q '^libplasma-dev
! grep -Eiq '^(xfce4|xubuntu-desktop)' "$root/packages/plasma-26.04.txt"
grep -q 'preserve ID=ubuntu' "$root/tools/customize-plasma-chroot.sh"
grep -q 'org.kde.color' "$root/tools/apply-branding-first-login.sh"
grep -q 'Papirus-Dark' "$root/branding/sddm/theme.conf.user"
grep -q 'plasma-apply-colorscheme SETH-OS' "$root/tools/apply-window-appearance.sh"
grep -q 'blurEnabled true' "$root/tools/apply-window-appearance.sh"
grep -q 'seth-os-dock' "$root/tools/customize-plasma-chroot.sh"
grep -q 'start-here-kde' "$root/branding/plasma-layout-template/seth-os-dock/contents/layout.js"
grep -q 'componentName: seth-os' "$root/branding/calamares/branding.desc"
grep -q 'productName: SETH-OS' "$root/branding/calamares/branding.desc"
grep -q 'productWelcome: seth-os-wallpaper-4k.jpg' "$root/branding/calamares/branding.desc"
grep -q 'background=seth-os-background.jpg' "$root/branding/sddm/theme.conf.user"
grep -q '3840x2160.jpg' "$root/tools/customize-plasma-chroot.sh"
grep -q 'validate-wallpaper.py' "$root/tools/customize-plasma-chroot.sh"
grep -q '3840 2160' "$root/tools/customize-plasma-chroot.sh"
python3 -m py_compile "$root/tools/validate-wallpaper.py"
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:|productLogo:' "$root/branding/calamares/branding.desc"
grep -q 'branding: seth-os' "$root/tools/apply-calamares-branding.sh"
grep -q '^ModuleName=details$' "$root/branding/plymouth/seth-os.plymouth"
! grep -q 'plymouth-theme-spinner' "$root/packages/plasma-26.04.txt"
! grep -E -e 'seth-os-wallpaper(-aurora|-lagoon|-elephant|-elephant-night)?\.svg' -e '2560x1440\.svg' "$root/tools/customize-plasma-chroot.sh" "$root/tools/apply-branding-first-login.sh" "$root/branding/sddm/theme.conf.user" >/dev/null
for f in "$root"/branding/seth-os-wallpaper*.svg "$root"/branding/aurorae/SETH-OS-MacGlass/*.svg "$root"/branding/plasma-theme/widgets/*.svg; do
  [[ ! -e "$f" ]] || { echo "Legacy hand-drawn SVG asset remains: $f" >&2; exit 1; }
done
echo "SETH-OS checks passed: native Breeze/Papirus UI, no hand-drawn wallpaper/window/panel SVGs, SETH-OS installer labels."
 "$root/packages/plasma-26.04.txt"
grep -q '^qml6-module-qtmultimedia
! grep -Eiq '^(xfce4|xubuntu-desktop)' "$root/packages/plasma-26.04.txt"
grep -q 'preserve ID=ubuntu' "$root/tools/customize-plasma-chroot.sh"
grep -q 'org.kde.color' "$root/tools/apply-branding-first-login.sh"
grep -q 'Papirus-Dark' "$root/branding/sddm/theme.conf.user"
grep -q 'plasma-apply-colorscheme SETH-OS' "$root/tools/apply-window-appearance.sh"
grep -q 'blurEnabled true' "$root/tools/apply-window-appearance.sh"
grep -q 'seth-os-dock' "$root/tools/customize-plasma-chroot.sh"
grep -q 'start-here-kde' "$root/branding/plasma-layout-template/seth-os-dock/contents/layout.js"
grep -q 'componentName: seth-os' "$root/branding/calamares/branding.desc"
grep -q 'productName: SETH-OS' "$root/branding/calamares/branding.desc"
grep -q 'productWelcome: seth-os-wallpaper-4k.jpg' "$root/branding/calamares/branding.desc"
grep -q 'background=seth-os-background.jpg' "$root/branding/sddm/theme.conf.user"
grep -q '3840x2160.jpg' "$root/tools/customize-plasma-chroot.sh"
grep -q 'validate-wallpaper.py' "$root/tools/customize-plasma-chroot.sh"
grep -q '3840 2160' "$root/tools/customize-plasma-chroot.sh"
python3 -m py_compile "$root/tools/validate-wallpaper.py"
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:|productLogo:' "$root/branding/calamares/branding.desc"
grep -q 'branding: seth-os' "$root/tools/apply-calamares-branding.sh"
grep -q '^ModuleName=details$' "$root/branding/plymouth/seth-os.plymouth"
! grep -q 'plymouth-theme-spinner' "$root/packages/plasma-26.04.txt"
! grep -E -e 'seth-os-wallpaper(-aurora|-lagoon|-elephant|-elephant-night)?\.svg' -e '2560x1440\.svg' "$root/tools/customize-plasma-chroot.sh" "$root/tools/apply-branding-first-login.sh" "$root/branding/sddm/theme.conf.user" >/dev/null
for f in "$root"/branding/seth-os-wallpaper*.svg "$root"/branding/aurorae/SETH-OS-MacGlass/*.svg "$root"/branding/plasma-theme/widgets/*.svg; do
  [[ ! -e "$f" ]] || { echo "Legacy hand-drawn SVG asset remains: $f" >&2; exit 1; }
done
echo "SETH-OS checks passed: native Breeze/Papirus UI, no hand-drawn wallpaper/window/panel SVGs, SETH-OS installer labels."
 "$root/packages/plasma-26.04.txt"
grep -q 'install-video-wallpaper.sh' "$root/tools/customize-plasma-chroot.sh"
grep -q 'VideoUrls' "$root/tools/apply-branding-first-login.sh"
grep -q 'luisbocanegra.smart.video.wallpaper.reborn' "$root/tools/apply-branding-first-login.sh"
grep -q 'seth-os-savanna.mp4' "$root/tools/install-video-wallpaper.sh"
grep -q 'ffprobe' "$root/tools/install-video-wallpaper.sh"
! grep -Eiq '^(xfce4|xubuntu-desktop)' "$root/packages/plasma-26.04.txt"
grep -q 'preserve ID=ubuntu' "$root/tools/customize-plasma-chroot.sh"
grep -q 'org.kde.color' "$root/tools/apply-branding-first-login.sh"
grep -q 'Papirus-Dark' "$root/branding/sddm/theme.conf.user"
grep -q 'plasma-apply-colorscheme SETH-OS' "$root/tools/apply-window-appearance.sh"
grep -q 'blurEnabled true' "$root/tools/apply-window-appearance.sh"
grep -q 'seth-os-dock' "$root/tools/customize-plasma-chroot.sh"
grep -q 'start-here-kde' "$root/branding/plasma-layout-template/seth-os-dock/contents/layout.js"
grep -q 'componentName: seth-os' "$root/branding/calamares/branding.desc"
grep -q 'productName: SETH-OS' "$root/branding/calamares/branding.desc"
grep -q 'productWelcome: seth-os-wallpaper-4k.jpg' "$root/branding/calamares/branding.desc"
grep -q 'background=seth-os-background.jpg' "$root/branding/sddm/theme.conf.user"
grep -q '3840x2160.jpg' "$root/tools/customize-plasma-chroot.sh"
grep -q 'validate-wallpaper.py' "$root/tools/customize-plasma-chroot.sh"
grep -q '3840 2160' "$root/tools/customize-plasma-chroot.sh"
python3 -m py_compile "$root/tools/validate-wallpaper.py"
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:|productLogo:' "$root/branding/calamares/branding.desc"
grep -q 'branding: seth-os' "$root/tools/apply-calamares-branding.sh"
grep -q '^ModuleName=details$' "$root/branding/plymouth/seth-os.plymouth"
! grep -q 'plymouth-theme-spinner' "$root/packages/plasma-26.04.txt"
! grep -E -e 'seth-os-wallpaper(-aurora|-lagoon|-elephant|-elephant-night)?\.svg' -e '2560x1440\.svg' "$root/tools/customize-plasma-chroot.sh" "$root/tools/apply-branding-first-login.sh" "$root/branding/sddm/theme.conf.user" >/dev/null
for f in "$root"/branding/seth-os-wallpaper*.svg "$root"/branding/aurorae/SETH-OS-MacGlass/*.svg "$root"/branding/plasma-theme/widgets/*.svg; do
  [[ ! -e "$f" ]] || { echo "Legacy hand-drawn SVG asset remains: $f" >&2; exit 1; }
done
echo "SETH-OS checks passed: native Breeze/Papirus UI, no hand-drawn wallpaper/window/panel SVGs, SETH-OS installer labels."
