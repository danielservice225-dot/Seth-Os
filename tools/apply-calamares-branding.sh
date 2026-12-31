#!/usr/bin/env bash
set -Eeuo pipefail

fail(){ printf 'SETH-OS Calamares branding: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "must run as root in the Cubic chroot."
source_dir="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
branding_source="$source_dir/branding/calamares"
background="$source_dir/branding/seth-os-wallpaper-elephant.svg"
settings="/etc/calamares/settings.conf"
kubuntu_branding="/etc/calamares/branding/kubuntu"
target="/etc/calamares/branding/seth-os"

[[ -s "$branding_source/branding.desc" ]] || fail "missing branding.desc in repository."
[[ -s "$background" ]] || fail "missing SETH-OS installer background."
[[ -f "$settings" ]] || { echo "Calamares settings.conf not installed; skipping live installer branding."; exit 0; }
[[ -d "$kubuntu_branding" ]] || fail "expected Kubuntu Calamares branding directory not found."

install -d -m 0755 "$target"
install -m 0644 "$branding_source/branding.desc" "$target/branding.desc"
install -m 0644 "$background" "$target/seth-os-background.svg"

if grep -Eq '^[[:space:]]*branding:' "$settings"; then
  sed -i -E 's/^[[:space:]]*branding:.*/branding: seth-os/' "$settings"
else
  printf '\nbranding: seth-os\n' >> "$settings"
fi

grep -Eq '^[[:space:]]*branding:[[:space:]]*seth-os[[:space:]]*$' "$settings" || fail "settings.conf did not select SETH-OS branding."
printf 'SETH-OS Calamares branding installed; Kubuntu slideshow assets are no longer selected.\n'
