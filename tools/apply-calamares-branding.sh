#!/usr/bin/env bash
set -Eeuo pipefail
fail(){ printf 'SETH-OS Calamares branding: %s\n' "$1" >&2; exit 1; }
[[ "$EUID" -eq 0 ]] || fail "must run as root in the Cubic chroot."
source_dir="${SETHOS_SOURCE_DIR:-/tmp/seth-os}"
settings="/etc/calamares/settings.conf"
target="/etc/calamares/branding/seth-os"
[[ -s "$source_dir/branding/calamares/branding.desc" ]] || fail "missing SETH-OS branding descriptor."
[[ -f "$settings" ]] || { echo "Calamares settings.conf not installed; skipping installer branding."; exit 0; }
[[ -s /usr/share/seth-os/branding/boot-splash.png ]] || fail "missing converted official splash: run apply-seth-os-visual-branding.sh first"
[[ -s /usr/share/seth-os/branding/logo.png ]] || fail "official SVG logo has not been rendered by apply-seth-os-visual-branding.sh"
install -d -m 0755 "$target"
install -m 0644 "$source_dir/branding/calamares/branding.desc" "$target/branding.desc"
install -m 0644 /usr/share/seth-os/branding/boot-splash.png "$target/seth-os-boot-splash.png"
install -m 0644 /usr/share/seth-os/branding/logo.png "$target/logo.png"
if grep -Eq '^[[:space:]]*branding:' "$settings"; then
  sed -i -E 's/^[[:space:]]*branding:.*/branding: seth-os/' "$settings"
else
  printf '\nbranding: seth-os\n' >> "$settings"
fi
grep -Eq '^[[:space:]]*branding:[[:space:]]*seth-os[[:space:]]*$' "$settings" || fail "settings.conf did not select SETH-OS branding."
grep -q '^  productName: SETH-OS
grep -q '^productWelcome: seth-os-boot-splash.png$' "$target/branding.desc" || fail "official splash is not configured."
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:' "$target/branding.desc" || fail "legacy branding or slideshow remains."
shopt -s nullglob
for desktop_file in /usr/share/applications/*.desktop; do
  if grep -Eq '^Exec=.*(calamares|ubiquity)' "$desktop_file" || grep -Eiq '^(Name|GenericName|Comment).*Kubuntu.*(Install|Installer)|^(Name|GenericName|Comment).*Install Kubuntu' "$desktop_file"; then
    tmp="$(mktemp)"
    awk '
      /^\[Desktop Entry\]$/ {
        print
        print "Name=Installer SETH-OS"
        print "Name[fr]=Installer SETH-OS"
        print "GenericName=Installateur SETH-OS"
        print "GenericName[fr]=Installateur SETH-OS"
        print "Comment=Installer SETH-OS sur cet ordinateur"
        print "Comment[fr]=Installer SETH-OS sur cet ordinateur"
        in_entry=1
        next
      }
      in_entry && /^(Name|GenericName|Comment)(\[[^]]+\])?=/ { next }
      { print }
    ' "$desktop_file" > "$tmp"
    cat "$tmp" > "$desktop_file"
    rm -f "$tmp"
  fi
done
printf 'SETH-OS Calamares branding selected; official SVG-derived logo and separate splash installed.\n'
 "$target/branding.desc" || fail "SETH-OS product name missing."
grep -q '^productWelcome: seth-os-boot-splash.png$' "$target/branding.desc" || fail "official splash is not configured."
! grep -Eiq 'Kubuntu|Ubuntu|slideshow:' "$target/branding.desc" || fail "legacy branding or slideshow remains."
shopt -s nullglob
for desktop_file in /usr/share/applications/*.desktop; do
  if grep -Eq '^Exec=.*(calamares|ubiquity)' "$desktop_file" || grep -Eiq '^(Name|GenericName|Comment).*Kubuntu.*(Install|Installer)|^(Name|GenericName|Comment).*Install Kubuntu' "$desktop_file"; then
    tmp="$(mktemp)"
    awk '
      /^\[Desktop Entry\]$/ {
        print
        print "Name=Installer SETH-OS"
        print "Name[fr]=Installer SETH-OS"
        print "GenericName=Installateur SETH-OS"
        print "GenericName[fr]=Installateur SETH-OS"
        print "Comment=Installer SETH-OS sur cet ordinateur"
        print "Comment[fr]=Installer SETH-OS sur cet ordinateur"
        in_entry=1
        next
      }
      in_entry && /^(Name|GenericName|Comment)(\[[^]]+\])?=/ { next }
      { print }
    ' "$desktop_file" > "$tmp"
    cat "$tmp" > "$desktop_file"
    rm -f "$tmp"
  fi
done
printf 'SETH-OS Calamares branding selected; official SVG-derived logo and separate splash installed.\n'
