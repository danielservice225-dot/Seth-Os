#!/usr/bin/env bash
set -Eeuo pipefail

fail(){ printf 'SETHIA: ERROR: %s\n' "$*" >&2; exit 1; }
[[ "$(uname -m)" == x86_64 ]] || fail "This first runtime profile supports AMD64/x86_64 only."
command -v apt-get >/dev/null 2>&1 || fail "apt-get is required."
command -v git >/dev/null 2>&1 || fail "Install git first."
command -v cmake >/dev/null 2>&1 || fail "Install cmake first."
command -v c++ >/dev/null 2>&1 || fail "Install a C++ compiler first."

ROOT="${HOME}/.local/src/llama.cpp"
PREFIX="${HOME}/.local"
JOBS="${SETHIA_BUILD_JOBS:-2}"
[[ "$JOBS" =~ ^[1-8]$ ]] || fail "SETHIA_BUILD_JOBS must be between 1 and 8."

if [[ ! -d "$ROOT/.git" ]]; then
  mkdir -p "$(dirname "$ROOT")"
  git clone --depth 1 https://github.com/ggml-org/llama.cpp.git "$ROOT"
else
  git -C "$ROOT" pull --ff-only
fi

cmake -S "$ROOT" -B "$ROOT/build" -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$PREFIX" -DGGML_NATIVE=OFF -DGGML_OPENMP=ON
cmake --build "$ROOT/build" --config Release --target llama-server -j"$JOBS"
install -d "$PREFIX/bin"
install -m 0755 "$ROOT/build/bin/llama-server" "$PREFIX/bin/llama-server"
printf 'SETHIA runtime installed at %s/bin/llama-server\n' "$PREFIX"
printf 'Add %s/bin to PATH if needed.\n' "$PREFIX"
