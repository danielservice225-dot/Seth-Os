#!/usr/bin/env bash
set -Eeuo pipefail

fail(){ printf 'ERROR: %s\n' "$1" >&2; exit 1; }
[[ -r /etc/os-release ]] || fail "Run inside the Kubuntu development VM."
# shellcheck disable=SC1091
. /etc/os-release
[[ "${ID:-}" == ubuntu ]] || fail "This builder setup currently requires Kubuntu/Ubuntu."
[[ "${VERSION_ID:-}" == 26.04 ]] || fail "Expected Kubuntu/Ubuntu 26.04 LTS; detected ${PRETTY_NAME:-unknown}. Do not add the Cubic PPA to an unverified release."
[[ "$(dpkg --print-architecture)" == amd64 ]] || fail "Only amd64 is configured for the first prototype."
dpkg-query -W -f='${Status}' plasma-desktop 2>/dev/null | grep -q 'install ok installed' || fail "This development VM does not appear to have KDE Plasma installed. Use Kubuntu Desktop."
command -v apt-get >/dev/null 2>&1 || fail "apt-get is required."
free_kb="$(df -Pk "$HOME" | awk 'NR==2 {print $4}')"
(( free_kb >= 45000000 )) || fail "At least 45 GB free in the home filesystem is recommended for ISO extraction and build workspace."

printf 'Installing Cubic in the Kubuntu guest only. No host Windows files are changed.\n'
sudo apt-get update
sudo apt-get install -y software-properties-common ca-certificates
sudo add-apt-repository -y universe
sudo add-apt-repository -y ppa:cubic-wizard/release
sudo apt-get update
sudo apt-get install -y --no-install-recommends cubic
cubic --version 2>/dev/null || dpkg-query -W -f='${Version}\n' cubic
printf '\nCubic is installed. Use the official Kubuntu 26.04 LTS amd64 ISO as the source for SETH-OS Plasma.\n'
