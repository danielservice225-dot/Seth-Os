#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fail(){ printf 'Branding audit failed: %s\n' "$1" >&2; exit 1; }
[[ -s "$root/branding/calamares/branding.desc" ]] || fail "Calamares descriptor missing."
[[ -s "$root/branding/plymouth/seth-os.plymouth" ]] || fail "Plymouth descriptor missing."
grep -q '^componentName: seth-os$' "$root/branding/calamares/branding.desc" || fail "Calamares component is not seth-os."
grep -q 'productName: SETH-OS' "$root/branding/calamares/branding.desc" || fail "Installer name is not SETH-OS."
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:|productLogo:|productWelcome:' "$root/branding/calamares/branding.desc" || fail "Legacy installer branding remains."
grep -q '^Name=SETH-OS$' "$root/branding/plymouth/seth-os.plymouth" || fail "Plymouth display name is not SETH-OS."
grep -q '^ModuleName=details$' "$root/branding/plymouth/seth-os.plymouth" || fail "Plymouth is not static details mode."
! grep -E -e 'seth-os-wallpaper(-aurora|-lagoon|-elephant|-elephant-night)?\.svg' -e '2560x1440\.svg' "$root/tools/customize-plasma-chroot.sh" "$root/tools/apply-branding-first-login.sh" "$root/branding/sddm/theme.conf.user" >/dev/null || fail "Old illustrated wallpaper is still referenced."
for f in "$root"/branding/seth-os-wallpaper*.svg; do [[ ! -e "$f" ]] || fail "Legacy illustrated wallpaper remains: $f"; done
grep -q 'org.kde.color' "$root/tools/apply-branding-first-login.sh" || fail "Solid-color fallback missing."
grep -q 'Installer SETH-OS' "$root/tools/apply-calamares-branding.sh" || fail "Installer menu label missing."
echo "PASS: SETH-OS identity, no illustrated wallpaper/slideshow, static boot theme, installer labels."
