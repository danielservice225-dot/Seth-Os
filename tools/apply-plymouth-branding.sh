#!/usr/bin/env bash
set -Eeuo pipefail

fail(){ printf 'SETH-OS Plymouth branding: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "must run as root in the Cubic chroot."
source_theme="/usr/share/plymouth/themes/spinner"
theme_dir="/usr/share/plymouth/themes/seth-os"
source_descriptor="$source_theme/spinner.plymouth"

[[ -s "$source_descriptor" ]] || fail "upstream Plymouth spinner theme is missing."
command -v plymouth-set-default-theme >/dev/null 2>&1 || fail "plymouth-set-default-theme is unavailable."

install -d -m 0755 "$theme_dir"
cp -a "$source_theme/." "$theme_dir/"
rm -f "$theme_dir/spinner.plymouth"
sed \
  -e 's/^Name=.*/Name=SETH-OS/' \
  -e 's/^Description=.*/Description=SETH-OS branded dark spinner theme/' \
  -e "s#^ImageDir=.*#ImageDir=$theme_dir#" \
  -e 's/^BackgroundStartColor=.*/BackgroundStartColor=0x06152d/' \
  -e 's/^BackgroundEndColor=.*/BackgroundEndColor=0x102b38/' \
  -e 's/^ProgressBarBackgroundColor=.*/ProgressBarBackgroundColor=0x29485a/' \
  -e 's/^ProgressBarForegroundColor=.*/ProgressBarForegroundColor=0x19b7c9/' \
  "$source_descriptor" > "$theme_dir/seth-os.plymouth"

plymouth-set-default-theme seth-os
update-initramfs -u -k all
printf 'SETH-OS Plymouth theme selected and initramfs refreshed using the upstream spinner engine.\n'
