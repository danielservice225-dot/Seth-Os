#!/usr/bin/env bash
set -Eeuo pipefail

# Keep the upstream session IDs and Exec commands intact. Only brand the
# visible session names so SDDM continues launching the supported Plasma session.
for dir in /usr/share/xsessions /usr/share/wayland-sessions; do
  [[ -d "$dir" ]] || continue
  while IFS= read -r -d '' file; do
    if grep -Eqi '(^Exec=.*(startplasma|plasmashell)|^Name=.*(KDE|Plasma|Kubuntu|Ubuntu))' "$file"; then
      sed -i -E \
        -e '/^Name([[^]]+])?=/d' \
        -e '/^Comment([[^]]+])?=/d' \
        "$file"
      sed -i '/^\[Desktop Entry\]/a Name=SETH-OS\nName[fr]=SETH-OS\nComment=Session de bureau SETH-OS\nComment[fr]=Session de bureau SETH-OS' "$file"
    fi
  done < <(find "$dir" -maxdepth 1 -type f -name '*.desktop' -print0)
done

# Make the distribution identity consistently visible without changing ID=ubuntu.
for file in /usr/lib/os-release /etc/os-release; do
  [[ -f "$file" ]] || continue
  sed -i -E \
    -e 's|^NAME=.*|NAME="SETH-OS"|' \
    -e 's|^PRETTY_NAME=.*|PRETTY_NAME="SETH-OS 1.0"|' \
    -e 's|^HOME_URL=.*|HOME_URL="https://github.com/danielservice225-dot/Seth-Os"|' \
    -e 's|^SUPPORT_URL=.*|SUPPORT_URL="https://github.com/danielservice225-dot/Seth-Os/issues"|' \
    -e 's|^BUG_REPORT_URL=.*|BUG_REPORT_URL="https://github.com/danielservice225-dot/Seth-Os/issues"|' \
    "$file"
done

if [[ -f /etc/lsb-release ]]; then
  sed -i -E \
    -e 's/^DISTRIB_ID=.*/DISTRIB_ID=SETH-OS/' \
    -e 's/^DISTRIB_DESCRIPTION=.*/DISTRIB_DESCRIPTION="SETH-OS 1.0"/' \
    -e 's|^DISTRIB_URL=.*|DISTRIB_URL="https://github.com/danielservice225-dot/Seth-Os"|' \
    /etc/lsb-release
fi

# Keep package-management compatibility; this is intentionally not renamed.
grep -q '^ID=ubuntu$' /usr/lib/os-release || {
  echo "Warning: expected Ubuntu package identity was changed; review before building." >&2
  exit 1
}
