#!/usr/bin/env python3
"""Minimal SETHIA terminal client for a local llama.cpp OpenAI-compatible server.

This client sends only the messages typed in this terminal to 127.0.0.1.
It does not execute shell commands, read local files, or persist chat history.
"""
from __future__ import annotations

import json
import os
import sys
import urllib.error
import urllib.request

BASE_URL = os.environ.get("SETHIA_BASE_URL", "http://127.0.0.1:9931/v1").rstrip("/")
MODEL = os.environ.get("SETHIA_MODEL", "qwen3-1.7b")
SYSTEM_PROMPT = (
    "Tu es SETHIA, l'assistant de SETH-OS. Réponds clairement en français "
    "sauf si l'utilisateur demande une autre langue. Tu aides à comprendre "
    "Linux, apprendre et développer. Tu n'exécutes aucune commande et ne "
    "prétends jamais avoir modifié le système. Explique les commandes et "
    "leurs risques avant de proposer de les lancer."
)


def ask(messages: list[dict[str, str]]) -> str:
    payload = json.dumps({
        "model": MODEL,
        "messages": messages,
        "temperature": 0.6,
        "max_tokens": 512,
        "stream": False,
    }).encode("utf-8")
    request = urllib.request.Request(
        f"{BASE_URL}/chat/completions",
        data=payload,
        headers={"Content-Type": "application/json"},
        method="POST",
    )
    with urllib.request.urlopen(request, timeout=180) as response:
        data = json.loads(response.read().decode("utf-8"))
    return data["choices"][0]["message"]["content"].strip()


def main() -> int:
    print("SETHIA — assistant local (Ctrl+C pour quitter)")
    print(f"Serveur : {BASE_URL}")
    print("Confidentialité : seuls les messages saisis ici sont envoyés au serveur local.\n")
    messages: list[dict[str, str]] = [{"role": "system", "content": SYSTEM_PROMPT}]
    try:
        while True:
            try:
                prompt = input("Vous > ").strip()
            except EOFError:
                print()
                break
            if not prompt:
                continue
            if prompt.lower() in {"/quit", "/exit"}:
                break
            messages.append({"role": "user", "content": prompt})
            try:
                answer = ask(messages)
            except urllib.error.URLError as exc:
                messages.pop()
                print(f"SETHIA : serveur local inaccessible ({exc}). Vérifiez llama-server.\n")
                continue
            except (KeyError, IndexError, json.JSONDecodeError) as exc:
                messages.pop()
                print(f"SETHIA : réponse du serveur non reconnue ({exc}).\n")
                continue
            messages.append({"role": "assistant", "content": answer})
            print(f"SETHIA > {answer}\n")
    except KeyboardInterrupt:
        print("\nSETHIA : à bientôt.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
