#!/usr/bin/env bash
set -Eeuo pipefail

MODEL_DIR="${HOME}/.local/share/sethia/models"
MODEL_FILE="Qwen3-1.7B-Q4_K_M.gguf"
MODEL_URL="https://huggingface.co/ggml-org/Qwen3-1.7B-GGUF/resolve/main/${MODEL_FILE}"
EXPECTED_SHA256="d2387ca2dbfee2ffabce7120d3770dadca0b293052bc2f0e138fdc940d9bc7b5"
EXPECTED_BYTES=1280000000
MIN_FREE_BYTES=1800000000

fail() { printf 'SETHIA: ERREUR: %s\n' "$*" >&2; exit 1; }
info() { printf 'SETHIA: %s\n' "$*"; }

[[ "$(uname -m)" == "x86_64" ]] || fail "ce profil est prévu pour AMD64/x86_64."
command -v curl >/dev/null 2>&1 || fail "curl est requis. Installez-le avec le gestionnaire de paquets."
command -v sha256sum >/dev/null 2>&1 || fail "sha256sum est requis."

mkdir -p "$MODEL_DIR"
available_kb="$(df -Pk "$MODEL_DIR" | awk 'NR==2 {print $4}')"
[[ "$available_kb" =~ ^[0-9]+$ ]] || fail "impossible de mesurer l'espace disque disponible."
available_bytes=$((available_kb * 1024))
(( available_bytes >= MIN_FREE_BYTES )) || fail "au moins 1,8 Go libres sont requis dans $MODEL_DIR."

target="$MODEL_DIR/$MODEL_FILE"
partial="$target.part"

if [[ -f "$target" ]]; then
  actual="$(sha256sum "$target" | awk '{print $1}')"
  [[ "$actual" == "$EXPECTED_SHA256" ]] && { info "modèle déjà présent et SHA-256 valide."; exit 0; }
  fail "un fichier modèle existe déjà mais son SHA-256 est incorrect. Déplacez-le avant de recommencer."
fi

trap 'rm -f "$partial"' EXIT
info "Téléchargement volontaire de Qwen3 1.7B Q4_K_M (environ 1,28 Go)."
info "Source: https://huggingface.co/ggml-org/Qwen3-1.7B-GGUF"
curl --fail --location --retry 3 --output "$partial" "$MODEL_URL"

actual_bytes="$(stat -c '%s' "$partial")"
(( actual_bytes > 1000000000 )) || fail "fichier téléchargé anormalement petit."
actual_sha="$(sha256sum "$partial" | awk '{print $1}')"
[[ "$actual_sha" == "$EXPECTED_SHA256" ]] || fail "SHA-256 invalide : le modèle n'a pas été installé."

mv "$partial" "$target"
trap - EXIT
info "Modèle installé et vérifié : $target"
info "Licence annoncée par le dépôt : Apache-2.0. Consultez la fiche amont avant redistribution."
info "Le runtime llama.cpp n'est pas installé par ce script."
