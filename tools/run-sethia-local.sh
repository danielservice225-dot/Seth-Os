#!/usr/bin/env bash
set -Eeuo pipefail

MODEL="${HOME}/.local/share/sethia/models/Qwen3-1.7B-Q4_K_M.gguf"
PORT="${SETHIA_PORT:-9931}"

fail() { printf 'SETHIA: ERREUR: %s\n' "$*" >&2; exit 1; }

command -v llama-server >/dev/null 2>&1 || fail "llama-server est absent. Installez llama.cpp selon ai/README.md."
[[ -f "$MODEL" ]] || fail "modèle absent. Lancez d'abord bash tools/download-sethia-model.sh."
[[ "$PORT" =~ ^[0-9]+$ ]] && (( PORT >= 1024 && PORT <= 65535 )) || fail "port invalide."

printf 'Démarrage du moteur local SETHIA sur 127.0.0.1:%s\n' "$PORT"
printf 'Arrêtez le serveur avec Ctrl+C. Aucun accès réseau externe n'est ouvert.\n'
exec llama-server --model "$MODEL" --host 127.0.0.1 --port "$PORT" --ctx-size "${SETHIA_CONTEXT:-2048}"
