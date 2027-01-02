#!/usr/bin/env bash
set -Eeuo pipefail

fail(){ printf 'SETH-OS SDDM branding: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "run as root inside the target system or Cubic chroot."

THEME_DIR="/usr/share/sddm/themes/seth-os"
CONFIG_DIR="/etc/sddm.conf.d"
[[ -s "$THEME_DIR/metadata.desktop" ]] || fail "the SETH-OS SDDM theme is not installed."
[[ -s "$THEME_DIR/Main.qml" ]] || fail "the SETH-OS SDDM theme is incomplete."

install -d -m 0755 "$CONFIG_DIR"

# SDDM reads drop-ins in lexical order. Kubuntu's 20-kubuntu.conf
# otherwise overrides an earlier seth-os.conf, so use a final override.
cat > "$CONFIG_DIR/99-seth-os.conf" <<'CONFIG'
[Theme]
Current=seth-os
CONFIG
chmod 0644 "$CONFIG_DIR/99-seth-os.conf"

# Keep the existing Kubuntu configuration intact; the final SETH-OS
# drop-in intentionally overrides only the selected greeter theme.
selected="$(awk -F= '/^[[:space:]]*Current[[:space:]]*=/ {gsub(/[[:space:]]/, "", $2); value=$2} END {print value}' \
  "$CONFIG_DIR"/*.conf 2>/dev/null || true)"
[[ "$selected" == "seth-os" ]] || fail "the final SDDM theme selection is not seth-os (got: ${selected:-none})."

printf 'SETH-OS SDDM theme selected with final override: %s\n' "$CONFIG_DIR/99-seth-os.conf"
