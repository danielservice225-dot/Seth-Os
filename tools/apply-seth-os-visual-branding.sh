#!/usr/bin/env bash
set -Eeuo pipefail
fail(){ printf 'SETH-OS visual branding: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "run as root in the Cubic chroot."
ROOT="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
ASSETS="$ROOT/branding/assets"
LOGO="$ASSETS/seth-os-logo.png"
SPLASH="$ASSETS/seth-os-splash.png"
[[ -s "$LOGO" ]] || fail "missing the supplied SETH-OS logo: branding/assets/seth-os-logo.png"
[[ -s "$SPLASH" ]] || fail "missing the supplied SETH-OS boot image: branding/assets/seth-os-splash.png"
command -v file >/dev/null 2>&1 || fail "file utility is required."
file "$LOGO" | grep -q "PNG image data" || fail "logo must be a valid PNG image."
file "$SPLASH" | grep -q "PNG image data" || fail "boot image must be a valid PNG image."

# Central, immutable copies used by every visible boot/login surface.
install -d -m 0755 /usr/share/seth-os/branding
install -m 0644 "$LOGO" /usr/share/seth-os/branding/logo.png
install -m 0644 "$SPLASH" /usr/share/seth-os/branding/boot-splash.png

# Replace the Kubuntu GRUB artwork without changing boot entries, kernel args,
# Secure Boot handling, or the Ubuntu package identity.
install -d -m 0755 /boot/grub
install -m 0644 "$SPLASH" /boot/grub/seth-os-background.png
if [[ -f /etc/default/grub ]]; then
  if grep -q '^GRUB_BACKGROUND=' /etc/default/grub; then
    sed -i 's|^GRUB_BACKGROUND=.*|GRUB_BACKGROUND="/boot/grub/seth-os-background.png"|' /etc/default/grub
  else
    printf '\nGRUB_BACKGROUND="/boot/grub/seth-os-background.png"\n' >> /etc/default/grub
  fi
  if command -v update-grub >/dev/null 2>&1; then update-grub; fi
fi

# Replace the visible SDDM Breeze logo/background; retain the native Breeze theme.
SDDM="/usr/share/sddm/themes/breeze"
if [[ -d "$SDDM" ]]; then
  install -m 0644 "$SPLASH" "$SDDM/seth-os-background.png"
  install -m 0644 "$LOGO" "$SDDM/seth-os-logo.png"
  if [[ -f "$SDDM/theme.conf.user" ]]; then
    sed -i -E 's|^background=.*|background=seth-os-background.png|' "$SDDM/theme.conf.user"
    if grep -q '^logo=' "$SDDM/theme.conf.user"; then
      sed -i -E 's|^logo=.*|logo=seth-os-logo.png|' "$SDDM/theme.conf.user"
    else
      printf '\nlogo=./seth-os-logo.png\n' >> "$SDDM/theme.conf.user"
    fi
  fi
fi

# Install the same logo for Calamares if its branding directory exists.
for dir in /usr/share/calamares/branding/seth-os /usr/share/calamares/branding/default; do
  [[ -d "$dir" ]] || continue
  install -m 0644 "$LOGO" "$dir/logo.png"
  install -m 0644 "$SPLASH" "$dir/seth-os-boot-splash.png"
done

# Remove only known Kubuntu-branded wallpaper choices from the active SETH-OS
# profile. Do not delete vendor assets or packages required by KDE/updates.
printf 'SETH-OS supplied logo and splash artwork installed. GRUB, SDDM and Calamares artwork updated where configured.\n'
