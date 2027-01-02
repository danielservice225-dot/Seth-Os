#!/usr/bin/env bash
set -Eeuo pipefail
echo "=== SETH-OS live branding inventory ==="
echo "--- OS / packages ---"
cat /etc/os-release || true
for p in calamares calamares-settings-kubuntu kubuntu-welcome plymouth plymouth-theme-kubuntu-logo plymouth-theme-spinner sddm; do
  dpkg-query -W -f='${Package} ${Version} ${Status}\n' "$p" 2>/dev/null || true
done
echo "--- Active Calamares branding ---"
grep -E '^[[:space:]]*branding:' /etc/calamares/settings.conf 2>/dev/null || true
if [[ -f /etc/calamares/branding/seth-os/branding.desc ]]; then
  grep -E 'componentName:|productName:|shortProductName:|versionedName:' /etc/calamares/branding/seth-os/branding.desc || true
fi
echo "--- Installer menu entries ---"
for f in /usr/share/applications/*.desktop; do
  if grep -Eq '^Exec=.*(calamares|ubiquity)' "$f" || grep -Eiq '^(Name|GenericName|Comment).*Kubuntu.*(Install|Installer)|^(Name|GenericName|Comment).*Install Kubuntu' "$f"; then
    echo "### $f"
    grep -E '^(Name|GenericName|Comment)' "$f" || true
  fi
done
echo "--- Plymouth active/default theme ---"
for f in /etc/alternatives/default.plymouth /usr/share/plymouth/themes/default.plymouth /etc/issue /etc/issue.net; do
  if [[ -e "$f" || -L "$f" ]]; then
    echo "### $f"
    ls -l "$f" 2>/dev/null || true
    if [[ -f "$f" && "$f" != /etc/alternatives/default.plymouth ]]; then sed -n '1,100p' "$f" 2>/dev/null || true; fi
  fi
done
echo "--- installed Plymouth theme descriptors ---"
find /usr/share/plymouth/themes -maxdepth 3 -type f -name '*.plymouth' -print 2>/dev/null | sort || true
echo "--- SETH-OS wallpaper and SDDM background ---"
ls -lh /usr/share/wallpapers/SETH-OS/contents/images/3840x2160.jpg /usr/share/sddm/themes/breeze/seth-os-background.jpg 2>/dev/null || true
grep -E "^(background|type|iconTheme)=" /usr/share/sddm/themes/breeze/theme.conf.user 2>/dev/null || true
echo "--- live welcome processes ---"
ps -eo pid,comm,args | grep -Ei 'welcome|calamares|plymouth|sddm' | grep -v grep || true
echo "--- candidate branding paths ---"
for d in /etc/calamares /usr/share/calamares /usr/share/kubuntu-welcome /usr/share/plymouth/themes /etc/plymouth; do
  if [[ -d "$d" ]]; then
    echo "### $d"
    find "$d" -maxdepth 3 -type f \( -iname '*kubuntu*' -o -iname '*brand*' -o -iname '*.conf' -o -iname '*.desktop' -o -iname '*.qml' -o -iname '*.plymouth' \) -print 2>/dev/null | head -100
  fi
done
echo "--- Remaining Kubuntu strings in live UI assets (review manually) ---"
grep -RIl --binary-files=without-match -m1 'Kubuntu' /etc/calamares /usr/share/calamares /usr/share/kubuntu-welcome /usr/share/applications 2>/dev/null | head -80 || true
echo "=== End inventory ==="
