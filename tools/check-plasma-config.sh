#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in packages/plasma-26.04.txt branding/seth-os-wallpaper.svg branding/welcome.html tools/install-cubic-builder.sh tools/customize-plasma-chroot.sh tools/verify-iso.sh; do
  [[ -s "$root/$f" ]] || { echo "Missing or empty: $f" >&2; exit 1; }
done
bash -n "$root/tools/install-cubic-builder.sh" "$root/tools/customize-plasma-chroot.sh" "$root/tools/verify-iso.sh"
grep -q '^ca-certificates$' "$root/packages/plasma-26.04.txt"
! grep -Eiq '^(xfce4|xubuntu-desktop)' "$root/packages/plasma-26.04.txt"
grep -q 'Kubuntu Desktop ISO' "$root/tools/customize-plasma-chroot.sh"
grep -q 'Kubuntu 26.04 LTS amd64 ISO' "$root/tools/install-cubic-builder.sh"
if grep -Eiq '(^|[[:space:]])(rm[[:space:]]+-rf[[:space:]]+/( |$)|mkfs\.|dd[[:space:]].*of=/dev/|parted[[:space:]])' "$root/tools/"*.sh; then
  echo "Potential destructive disk command found." >&2
  exit 1
fi
echo "SETH-OS Plasma configuration checks passed."
