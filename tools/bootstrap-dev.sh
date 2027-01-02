#!/usr/bin/env bash
set -Eeuo pipefail

readonly SCRIPT_NAME="${0##*/}"
DRY_RUN=0

usage() {
  cat <<USAGE
Usage: bash ${SCRIPT_NAME} [--dry-run]

Prepare a Kubuntu/Ubuntu amd64 development VM for SETH-OS Plasma.
Run this script inside the Linux guest, not on the Windows host.

Options:
  --dry-run  Show the commands without installing packages.
  -h, --help Show this help.
USAGE
}

fail() {
  printf 'ERROR: %s\n' "$1" >&2
  exit 1
}

while (($#)); do
  case "$1" in
    --dry-run) DRY_RUN=1 ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; fail "Unknown argument: $1" ;;
  esac
  shift
done

[[ -r /etc/os-release ]] || fail "This does not look like a Linux guest with /etc/os-release. Run this script inside Kubuntu in VirtualBox."
# shellcheck disable=SC1091
. /etc/os-release
[[ "${ID:-}" == "ubuntu" || " ${ID_LIKE:-} " == *" ubuntu "* ]] || fail "Unsupported distribution '${ID:-unknown}'. Use a supported Ubuntu-family guest."

command -v dpkg >/dev/null 2>&1 || fail "dpkg is required."
[[ "$(dpkg --print-architecture)" == "amd64" ]] || fail "SETH-OS development currently targets amd64 only."
command -v apt-get >/dev/null 2>&1 || fail "apt-get is required on the Ubuntu-family guest."

packages=(
  git curl wget ca-certificates
  build-essential cmake ninja-build pkg-config
  python3 python3-venv python3-pip python3-dev
  shellcheck jq unzip rsync
  xorriso squashfs-tools genisoimage mtools dosfstools
  isolinux syslinux-utils
  qemu-system-x86 ovmf
)

printf 'SETH-OS development VM bootstrap\n'
printf 'Distribution: %s\n' "${PRETTY_NAME:-${ID}}"
printf 'Architecture: %s\n' "$(dpkg --print-architecture)"
printf 'Packages: %s\n' "${packages[*]}"

run_privileged() {
  if ((DRY_RUN)); then
    printf '[DRY RUN]'
    printf ' %q' "$@"
    printf '\n'
  elif ((EUID == 0)); then
    "$@"
  else
    command -v sudo >/dev/null 2>&1 || fail "sudo is required when not running as root."
    sudo "$@"
  fi
}

if ((DRY_RUN)); then
  printf '[DRY RUN] No packages will be installed and no system files will be changed.\n'
else
  printf 'This will install development utilities inside this VM only.\n'
  printf 'It will not build an ISO or change the Windows host.\n'
fi

run_privileged apt-get update
run_privileged apt-get install -y --no-install-recommends "${packages[@]}"

if ((DRY_RUN)); then
  printf 'Dry-run complete. No changes were made.\n'
else
  printf 'Bootstrap complete. Verify tool versions before proceeding.\n'
fi
