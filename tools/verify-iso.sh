#!/usr/bin/env bash
set -Eeuo pipefail
usage(){ echo "Usage: bash tools/verify-iso.sh /path/to/seth-os-plasma.iso"; }
[[ $# -eq 1 ]] || { usage >&2; exit 2; }
iso="$1"
[[ -f "$iso" && -s "$iso" ]] || { echo "ISO file not found or empty: $iso" >&2; exit 1; }
command -v file >/dev/null 2>&1 || { echo "Install the 'file' package first." >&2; exit 1; }
command -v xorriso >/dev/null 2>&1 || { echo "Install xorriso first (included in the development bootstrap)." >&2; exit 1; }
printf '%s\n' "SETH-OS Plasma ISO file:"
file "$iso"
printf '\nSHA-256:\n'
sha256sum "$iso"
printf '\nEl Torito boot entries (if present):\n'
xorriso -indev "$iso" -report_el_torito plain 2>&1
printf '\nISO directory listing (root):\n'
xorriso -indev "$iso" -ls / 2>&1
printf '\nThis is a structural inspection only. Boot and install the ISO in a disposable VM before accepting it.\n'
