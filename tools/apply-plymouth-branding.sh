#!/usr/bin/env bash
set -Eeuo pipefail
fail(){ printf 'SETH-OS Plymouth branding: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "must run as root in the Cubic chroot."
source_dir="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
theme_dir="/usr/share/plymouth/themes/seth-os"
descriptor="$theme_dir/seth-os.plymouth"
[[ -s "$source_dir/branding/plymouth/seth-os.plymouth" ]] || fail "missing SETH-OS Plymouth descriptor."
command -v update-alternatives >/dev/null 2>&1 || fail "update-alternatives is unavailable."
command -v update-initramfs >/dev/null 2>&1 || fail "update-initramfs is unavailable."
rm -rf "$theme_dir"
install -d -m 0755 "$theme_dir"
install -m 0644 "$source_dir/branding/plymouth/seth-os.plymouth" "$descriptor"
update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth "$descriptor" 200
update-alternatives --set default.plymouth "$descriptor"
update-initramfs -u -k all
grep -q '^Name=SETH-OS$' "$descriptor" || fail "theme name was not installed."
grep -q '^ModuleName=details$' "$descriptor" || fail "static details renderer was not selected."
printf 'SETH-OS static Plymouth details theme selected; no added spinner animation.\n'
