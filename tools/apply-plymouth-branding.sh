#!/usr/bin/env bash
set -Eeuo pipefail
fail(){ printf 'SETH-OS Plymouth branding: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "must run as root in the Cubic chroot."
source_dir="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
theme_dir="/usr/share/plymouth/themes/seth-os"
descriptor="$theme_dir/seth-os.plymouth"
for f in branding/plymouth/seth-os.plymouth branding/plymouth/seth-os.script branding/assets/seth-os-splash.png; do
  [[ -s "$source_dir/$f" ]] || fail "missing $f"
done
command -v update-alternatives >/dev/null 2>&1 || fail "update-alternatives is unavailable."
command -v update-initramfs >/dev/null 2>&1 || fail "update-initramfs is unavailable."
install -d -m 0755 "$theme_dir"
install -m 0644 "$source_dir/branding/plymouth/seth-os.plymouth" "$descriptor"
install -m 0644 "$source_dir/branding/plymouth/seth-os.script" "$theme_dir/seth-os.script"
install -m 0644 "$source_dir/branding/assets/seth-os-splash.png" "$theme_dir/seth-os-splash.png"
update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth "$descriptor" 200
update-alternatives --set default.plymouth "$descriptor"
update-initramfs -u -k all
grep -q '^Name=SETH-OS$' "$descriptor" || fail "theme name was not installed."
grep -q '^ModuleName=script$' "$descriptor" || fail "image script renderer was not selected."
[[ -s "$theme_dir/seth-os.script" && -s "$theme_dir/seth-os-splash.png" ]] || fail "Plymouth image theme is incomplete."
printf 'SETH-OS Plymouth image theme selected and initramfs refreshed.\n'
