#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="/usr/share/seth-os"
APP="$ROOT/sethia-desktop.py"
MODEL="${HOME}/.local/share/sethia/models/Qwen3-1.7B-Q4_K_M.gguf"
SERVER="${HOME}/.local/bin/llama-server"

if [[ ! -x "$SERVER" ]]; then
  SERVER="$(command -v llama-server || true)"
fi
if [[ -z "$SERVER" || ! -x "$SERVER" ]]; then
  zenity --error --title="SETHIA" --text="Le moteur llama-server n'est pas installé. Consultez le guide SETHIA dans /usr/share/doc/seth-os/." 2>/dev/null || true
  exit 1
fi
if [[ ! -s "$MODEL" ]]; then
  zenity --error --title="SETHIA" --text="Le modèle local n'est pas installé. Exécutez le téléchargement depuis le guide SETHIA." 2>/dev/null || true
  exit 1
fi
if ! curl --silent --fail http://127.0.0.1:9931/health >/dev/null 2>&1; then
  CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}"
  mkdir -p "$CACHE_DIR"
  "$SERVER" --model "$MODEL" --host 127.0.0.1 --port 9931 --ctx-size 2048 \
    >"$CACHE_DIR/sethia-server.log" 2>&1 &
  for _ in $(seq 1 60); do
    curl --silent --fail http://127.0.0.1:9931/health >/dev/null 2>&1 && break
    sleep 1
  done
fi
curl --silent --fail http://127.0.0.1:9931/health >/dev/null 2>&1 || {
  zenity --error --title="SETHIA" --text="Le moteur local n'a pas démarré. Consultez le journal dans votre dossier de cache, sethia-server.log." 2>/dev/null || true
  exit 1
}
exec /usr/bin/python3 "$APP"
