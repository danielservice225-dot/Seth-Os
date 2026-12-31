#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fail(){ printf 'Branding audit failed: %s\n' "$1" >&2; exit 1; }
[[ -s "$root/branding/PHOTO-CREDITS.md" ]] || fail "4K wallpaper provenance file missing."
grep -q "cdn.creativeclaw.co" "$root/tools/customize-plasma-chroot.sh" || fail "4K wallpaper source URL missing."
grep -q "validate-wallpaper.py" "$root/tools/customize-plasma-chroot.sh" || fail "4K JPEG validator is not called."
grep -q "3840 2160" "$root/tools/customize-plasma-chroot.sh" || fail "4K minimum dimensions are not requested."
python3 -m py_compile "$root/tools/validate-wallpaper.py"
[[ -s "$root/branding/calamares/branding.desc" ]] || fail "Calamares descriptor missing."
[[ -s "$root/branding/plymouth/seth-os.plymouth" ]] || fail "Plymouth descriptor missing."
grep -q '^componentName: seth-os$' "$root/branding/calamares/branding.desc" || fail "Calamares component is not seth-os."
grep -q 'productName: SETH-OS' "$root/branding/calamares/branding.desc" || fail "Installer name is not SETH-OS."
grep -q 'productWelcome: seth-os-wallpaper-4k.jpg' "$root/branding/calamares/branding.desc" || fail "4K photo is not configured in Calamares."
grep -q 'background=seth-os-background.jpg' "$root/branding/sddm/theme.conf.user" || fail "4K photo is not configured in SDDM."
grep -q '3840x2160.jpg' "$root/tools/customize-plasma-chroot.sh" || fail "4K photo download is missing."
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:|productLogo:' "$root/branding/calamares/branding.desc" || fail "Legacy installer branding remains."
grep -q '^Name=SETH-OS$' "$root/branding/plymouth/seth-os.plymouth" || fail "Plymouth display name is not SETH-OS."
grep -q '^ModuleName=details$' "$root/branding/plymouth/seth-os.plymouth" || fail "Plymouth is not static details mode."
! grep -E -e 'seth-os-wallpaper(-aurora|-lagoon|-elephant|-elephant-night)?\.svg' -e '2560x1440\.svg' "$root/tools/customize-plasma-chroot.sh" "$root/tools/apply-branding-first-login.sh" "$root/branding/sddm/theme.conf.user" >/dev/null || fail "Old illustrated wallpaper is still referenced."
for f in "$root"/branding/seth-os-wallpaper*.svg "$root"/branding/aurorae/SETH-OS-MacGlass/*.svg "$root"/branding/plasma-theme/widgets/*.svg; do
  [[ ! -e "$f" ]] || fail "Hand-drawn SVG asset remains: $f"
done
grep -q 'org.kde.color' "$root/tools/apply-branding-first-login.sh" || fail "Solid-color background missing."
grep -q 'Installer SETH-OS' "$root/tools/apply-calamares-branding.sh" || fail "Installer menu label missing."
grep -q 'plasma-apply-colorscheme SETH-OS' "$root/tools/apply-window-appearance.sh" || fail "SETH-OS color scheme is not applied."
grep -q 'blurEnabled true' "$root/tools/apply-window-appearance.sh" || fail "Native KDE blur is not enabled."
! grep -E -e 'SETH-OS-MacGlass' -e 'desktoptheme/SETH-OS' -e 'branding/plasma-theme' "$root/tools/customize-plasma-chroot.sh" "$root/tools/apply-window-appearance.sh" "$root/tools/apply-branding-first-login.sh" >/dev/null || fail "Legacy custom SVG theme is still referenced."
echo "PASS: SETH-OS identity, no hand-drawn SVG UI assets, native Breeze/Papirus, static boot theme, installer labels."
