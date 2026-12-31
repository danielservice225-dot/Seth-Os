#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in packages/plasma-26.04.txt branding/seth-os-wallpaper.svg branding/seth-os-wallpaper-aurora.svg branding/seth-os-wallpaper-lagoon.svg branding/seth-os-wallpaper-elephant.svg branding/seth-os-wallpaper-elephant-night.svg tools/inspect-live-branding.sh branding/welcome.html tools/install-cubic-builder.sh tools/customize-plasma-chroot.sh tools/apply-branding-first-login.sh tools/verify-iso.sh tools/apply-konsole-branding.sh tools/apply-panel-layout.sh tools/brand-session-and-system-identity.sh tools/apply-window-appearance.sh tools/apply-calamares-branding.sh tools/apply-plymouth-branding.sh branding/calamares/branding.desc; do
  [[ -s "$root/$f" ]] || { echo "Missing or empty: $f" >&2; exit 1; }
done
bash -n "$root/tools/apply-plymouth-branding.sh" "$root/tools/apply-calamares-branding.sh" "$root/tools/install-cubic-builder.sh" "$root/tools/customize-plasma-chroot.sh" "$root/tools/inspect-live-branding.sh" "$root/tools/apply-konsole-branding.sh" "$root/tools/apply-panel-layout.sh" "$root/tools/brand-session-and-system-identity.sh" "$root/tools/apply-window-appearance.sh" "$root/tools/apply-branding-first-login.sh" "$root/tools/verify-iso.sh"
grep -q '^ca-certificates$' "$root/packages/plasma-26.04.txt"
! grep -Eiq '^(xfce4|xubuntu-desktop)' "$root/packages/plasma-26.04.txt"
grep -q 'Kubuntu Desktop ISO' "$root/tools/customize-plasma-chroot.sh"
grep -q 'preserve ID=ubuntu' "$root/tools/customize-plasma-chroot.sh"
grep -q 'plasma-apply-wallpaperimage' "$root/tools/apply-branding-first-login.sh"
grep -q 'desktoptheme/SETH-OS' "$root/tools/customize-plasma-chroot.sh"
grep -q 'wallpaper-v1' "$root/tools/apply-branding-first-login.sh"
grep -q 'will be retried next login' "$root/tools/apply-branding-first-login.sh"
grep -q 'plasma-apply-desktoptheme SETH-OS' "$root/tools/apply-branding-first-login.sh"
grep -q 'plasma/desktoptheme/SETH-OS' "$root/tools/customize-plasma-chroot.sh"
grep -q 'SETH-OS-MacGlass' "$root/tools/customize-plasma-chroot.sh"
grep -q 'ButtonsOnLeft XIA' "$root/tools/apply-window-appearance.sh"
grep -q 'blurEnabled true' "$root/tools/apply-window-appearance.sh"
grep -q 'plasmarc' "$root/tools/customize-plasma-chroot.sh"
grep -q 'seth-os-dock' "$root/tools/customize-plasma-chroot.sh"
grep -q 'lengthMode = "fit"' "$root/branding/plasma-layout-template/seth-os-dock/contents/layout.js"
grep -q 'alignment = "center"' "$root/branding/plasma-layout-template/seth-os-dock/contents/layout.js"
grep -q 'start-here-kde' "$root/branding/plasma-layout-template/seth-os-dock/contents/layout.js"
grep -q 'papirus-icon-theme' "$root/packages/plasma-26.04.txt"
grep -q 'iconTheme=Papirus-Dark' "$root/branding/sddm/theme.conf.user"
grep -q 'componentName: seth-os' "$root/branding/calamares/branding.desc"
grep -q 'branding: seth-os' "$root/tools/apply-calamares-branding.sh"
grep -q '^plymouth-theme-spinner
grep -q 'Kubuntu 26.04 LTS amd64 ISO' "$root/tools/install-cubic-builder.sh"
if grep -Eiq '(^|[[:space:]])(rm[[:space:]]+-rf[[:space:]]+/( |$)|mkfs\.|dd[[:space:]].*of=/dev/|parted[[:space:]])' "$root/tools/"*.sh; then
  echo "Potential destructive disk command found." >&2
  exit 1
fi
echo "SETH-OS Plasma configuration checks passed."
 "$root/packages/plasma-26.04.txt"
grep -q 'plymouth-set-default-theme seth-os' "$root/tools/apply-plymouth-branding.sh"
grep -q 'Kubuntu 26.04 LTS amd64 ISO' "$root/tools/install-cubic-builder.sh"
if grep -Eiq '(^|[[:space:]])(rm[[:space:]]+-rf[[:space:]]+/( |$)|mkfs\.|dd[[:space:]].*of=/dev/|parted[[:space:]])' "$root/tools/"*.sh; then
  echo "Potential destructive disk command found." >&2
  exit 1
fi
echo "SETH-OS Plasma configuration checks passed."
