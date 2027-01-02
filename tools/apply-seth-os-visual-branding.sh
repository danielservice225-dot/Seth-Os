#!/usr/bin/env bash
set -Eeuo pipefail
fail(){ printf 'SETH-OS visual branding: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "run as root in the Cubic chroot."
ROOT="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
ASSETS="$ROOT/branding/assets"
LOGO_SOURCE="$ASSETS/seth-os-logo.svg"
SPLASH_SOURCE="$ASSETS/seth-os-splash.webp"
[[ -s "$LOGO_SOURCE" ]] || fail "missing the user's official vector logo: branding/assets/seth-os-logo.svg"
[[ -s "$SPLASH_SOURCE" ]] || fail "missing the official SETH-OS boot image: branding/assets/seth-os-splash.webp"
command -v file >/dev/null 2>&1 || fail "file utility is required."
command -v rsvg-convert >/dev/null 2>&1 || fail "librsvg2-bin (rsvg-convert) is required."
file "$LOGO_SOURCE" | grep -qi 'SVG Scalable Vector Graphics image' || fail "official logo source is not a valid SVG."
file "$SPLASH_SOURCE" | grep -qi "Web/P image" || fail "boot image must be a valid WebP image."

# Render a high-resolution PNG from the exact SVG source; never crop or redraw it.
tmp_logo="$(mktemp --suffix=.png)"
tmp_splash="$(mktemp --suffix=.png)"
trap 'rm -f "$tmp_logo" "$tmp_splash"' EXIT
rsvg-convert --width 2048 --height 2048 --keep-aspect-ratio --output "$tmp_logo" "$LOGO_SOURCE"
file "$tmp_logo" | grep -q "PNG image data" || fail "SVG-to-PNG export failed."
[[ -s "$tmp_logo" ]] || fail "rendered logo is empty."

# Convert the Recraft WebP master to PNG for boot components.
if ! command -v dwebp >/dev/null 2>&1; then
  command -v apt-get >/dev/null 2>&1 || fail "install the Ubuntu package webp before branding."
  apt-get install -y webp || fail "could not install WebP conversion tools."
fi
dwebp "$SPLASH_SOURCE" -o "$tmp_splash" >/dev/null
file "$tmp_splash" | grep -q "PNG image data" || fail "WebP-to-PNG conversion failed."
[[ -s "$tmp_splash" ]] || fail "converted splash is empty."

install -d -m 0755 /usr/share/seth-os/branding
install -m 0644 "$LOGO_SOURCE" /usr/share/seth-os/branding/logo.svg
install -m 0644 "$tmp_logo" /usr/share/seth-os/branding/logo.png
install -m 0644 "$tmp_splash" /usr/share/seth-os/branding/boot-splash.png

# Keep the supplied splash for GRUB and Plymouth; do not substitute the logo.
install -d -m 0755 /boot/grub
install -m 0644 "$tmp_splash" /boot/grub/seth-os-background.png
if [[ -f /etc/default/grub ]]; then
  if grep -q '^GRUB_BACKGROUND=' /etc/default/grub; then
    sed -i 's|^GRUB_BACKGROUND=.*|GRUB_BACKGROUND="/boot/grub/seth-os-background.png"|' /etc/default/grub
  else
    printf '\nGRUB_BACKGROUND="/boot/grub/seth-os-background.png"\n' >> /etc/default/grub
  fi
  if grep -q '^GRUB_DISTRIBUTOR=' /etc/default/grub; then
    sed -i 's|^GRUB_DISTRIBUTOR=.*|GRUB_DISTRIBUTOR="SETH-OS"|' /etc/default/grub
  else
    printf '\nGRUB_DISTRIBUTOR="SETH-OS"\n' >> /etc/default/grub
  fi
  # Cubic builds an image inside a chroot where grub-probe may not resolve
  # the host block device. Keep the installed-system GRUB settings, but do
  # not abort the whole branding stage if update-grub cannot run here.
  if command -v update-grub >/dev/null 2>&1; then
    if ! update-grub; then
      printf 'WARNING: update-grub could not run in this Cubic chroot; GRUB settings are saved for image installation.\n' >&2
    fi
  fi
fi

# Retain native Breeze SDDM while using the exact SVG as the logo source.
SDDM="/usr/share/sddm/themes/breeze"
if [[ -d "$SDDM" ]]; then
  install -m 0644 "$tmp_splash" "$SDDM/seth-os-background.png"
  install -m 0644 "$tmp_logo" "$SDDM/seth-os-logo.png"
  if [[ -f "$SDDM/theme.conf.user" ]]; then
    sed -i -E 's|^background=.*|background=seth-os-background.png|' "$SDDM/theme.conf.user"
    if grep -q '^logo=' "$SDDM/theme.conf.user"; then
      sed -i -E 's|^logo=.*|logo=seth-os-logo.png|' "$SDDM/theme.conf.user"
    else
      printf '\nlogo=./seth-os-logo.png\n' >> "$SDDM/theme.conf.user"
    fi
  fi
fi

for dir in /usr/share/calamares/branding/seth-os /usr/share/calamares/branding/default; do
  [[ -d "$dir" ]] || continue
  install -m 0644 "$tmp_logo" "$dir/logo.png"
  install -m 0644 "$tmp_splash" "$dir/seth-os-boot-splash.png"
done
printf 'Official SETH-OS SVG logo rendered faithfully; separate splash installed.\n'
