#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in packages/lite-26.04.txt branding/seth-os-wallpaper.svg branding/welcome.html tools/install-cubic-builder.sh tools/customize-lite-chroot.sh; do
  [[ -s "$root/$f" ]] || { echo "Missing or empty: $f" >&2; exit 1; }
done
bash -n "$root/tools/install-cubic-builder.sh" "$root/tools/customize-lite-chroot.sh"
grep -q '^xfce4-goodies$' "$root/packages/lite-26.04.txt"
grep -q 'VERSION_ID.*26.04' "$root/tools/install-cubic-builder.sh"
grep -q 'No base desktop packages were removed' "$root/tools/customize-lite-chroot.sh"
if grep -Eiq '(^|[[:space:]])(rm[[:space:]]+-rf[[:space:]]+/( |$)|mkfs\.|dd[[:space:]].*of=/dev/|parted[[:space:]])' "$root/tools/"*.sh; then
  echo "Potential destructive disk command found." >&2
  exit 1
fi
echo "SETH-OS Lite configuration checks passed."
