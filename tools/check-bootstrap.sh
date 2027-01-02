#!/usr/bin/env bash
set -Eeuo pipefail

readonly bootstrap="tools/bootstrap-dev.sh"
[[ -s "$bootstrap" ]] || { echo "Missing bootstrap script: $bootstrap" >&2; exit 1; }
bash -n "$bootstrap"

grep -Fq 'ID:-' "$bootstrap" || { echo 'Missing distribution identity guard.' >&2; exit 1; }
grep -Fq 'dpkg --print-architecture' "$bootstrap" || { echo 'Missing architecture check.' >&2; exit 1; }
grep -Fq -- '--dry-run' "$bootstrap" || { echo 'Missing dry-run option.' >&2; exit 1; }
grep -Fq 'apt-get update' "$bootstrap" || { echo 'Missing package index update.' >&2; exit 1; }
grep -Fq 'apt-get install -y --no-install-recommends' "$bootstrap" || { echo 'Missing minimal package installation.' >&2; exit 1; }

if grep -En '(^|[[:space:]])(mkfs\.|fdisk|parted|dd if=|wipefs|shred)([[:space:]]|$)' "$bootstrap"; then
  echo 'Potentially destructive disk command found.' >&2
  exit 1
fi

if grep -Eq '(^|[[:space:]])(cubic|add-apt-repository)([[:space:]]|$)' "$bootstrap"; then
  echo 'Unverified third-party ISO builder/repository must not be installed in this phase.' >&2
  exit 1
fi

echo 'Bootstrap static checks passed.'
