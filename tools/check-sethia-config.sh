#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG="$ROOT/ai/models.json"
DOWNLOADER="$ROOT/tools/download-sethia-model.sh"
DOC="$ROOT/docs/SETHIA.md"

fail() { printf 'SETHIA CHECK: FAIL: %s\n' "$*" >&2; exit 1; }
pass() { printf 'SETHIA CHECK: PASS: %s\n' "$*"; }

command -v python3 >/dev/null 2>&1 || fail "python3 is required"
python3 -m json.tool "$CONFIG" >/dev/null || fail "ai/models.json is not valid JSON"
pass "model profile JSON parses"

grep -q '"default_local_profile": "qwen3-1.7b-q4km"' "$CONFIG" || fail "unexpected default local model"
grep -q '"host": "127.0.0.1"' "$CONFIG" || fail "local server must bind to loopback"
grep -q 'EXPECTED_SHA256=' "$DOWNLOADER" || fail "downloader checksum missing"
grep -q 'sha256sum' "$DOWNLOADER" || fail "downloader does not verify SHA-256"
grep -q 'not-yet-validated' "$CONFIG" || fail "unverified optional models must remain marked"
grep -q 'aucun poids de modèle' "$DOC" || grep -qi 'poids de modèle' "$DOC" || fail "model distribution policy missing"
bash -n "$DOWNLOADER"
pass "download script syntax and safety markers verified"
pass "SETHIA configuration checks completed"
