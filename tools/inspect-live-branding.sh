#!/usr/bin/env bash
set -Eeuo pipefail
echo "=== SETH-OS live branding inventory ==="
echo "--- OS / packages ---"
cat /etc/os-release || true
for p in calamares calamares-settings-kubuntu kubuntu-welcome plymouth plymouth-theme-kubuntu-logo plymouth-theme-spinner sddm; do
  dpkg-query -W -f='${Package} ${Version} ${Status}\n' "$p" 2>/dev/null || true
done
echo "--- live welcome processes ---"
ps -eo pid,comm,args | grep -Ei 'welcome|calamares|plymouth|sddm' | grep -v grep || true
echo "--- candidate branding paths ---"
for d in /etc/calamares /usr/share/calamares /usr/share/kubuntu-welcome /usr/share/plymouth/themes /etc/plymouth; do
  if [[ -d "$d" ]]; then
    echo "### $d"
    find "$d" -maxdepth 3 -type f \( -iname '*kubuntu*' -o -iname '*brand*' -o -iname '*.conf' -o -iname '*.desktop' -o -iname '*.qml' -o -iname '*.plymouth' \) -print 2>/dev/null | head -100
  fi
done
echo "--- Kubuntu strings in likely live UI assets ---"
grep -RIl --binary-files=without-match -m1 'Kubuntu' /etc/calamares /usr/share/calamares /usr/share/kubuntu-welcome /usr/share/applications 2>/dev/null | head -80 || true
echo "=== End inventory ==="
