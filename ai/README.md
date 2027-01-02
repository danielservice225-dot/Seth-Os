# SETHIA — composants IA

SETHIA sépare l'assistant (produit SETH-OS) du modèle de langage (Qwen) et du moteur d'inférence (llama.cpp).

## Modèle local standard

- Famille : Qwen3
- Taille : 1.7B
- Quantification : GGUF Q4_K_M
- Dépôt : https://huggingface.co/ggml-org/Qwen3-1.7B-GGUF
- Fichier : `Qwen3-1.7B-Q4_K_M.gguf`
- Taille publiée : environ 1,28 Go
- Licence annoncée sur la fiche du dépôt : Apache-2.0

Le téléchargement est manuel et explicite. Le fichier modèle n'est pas versionné dans Git.

## Préparer le modèle

Depuis la racine du dépôt :

```bash
bash tools/download-sethia-model.sh
```

Le script vérifie l'architecture, l'espace disque, la présence de curl et le SHA-256 du fichier téléchargé. Il ne télécharge pas llama.cpp et n'installe aucun paquet système.

## Lancer le modèle

Installez llama.cpp depuis ses instructions officielles, puis lancez :

```bash
llama-server \
  --model "$HOME/.local/share/sethia/models/Qwen3-1.7B-Q4_K_M.gguf" \
  --host 127.0.0.1 \
  --port 9931 \
  --ctx-size 2048
```

Le serveur est local à la machine. Ne remplacez pas l'adresse d'écoute par `0.0.0.0`.

Dans un deuxième terminal, lancez le client de conversation SETHIA (Python standard, sans dépendance supplémentaire) :

```bash
python3 ai/sethia-chat.py
```

Le client garde l'historique uniquement en mémoire pendant la session. Il n'exécute aucune commande et ne lit aucun fichier local. Pour quitter, utilisez `/quit` ou Ctrl+C.

Vérifier le serveur :

```bash
curl --fail http://127.0.0.1:9931/health
```

L'API de conversation compatible OpenAI est exposée sous `/v1/chat/completions`. L'application SETHIA graphique et le client de conversation seront développés dans une étape suivante.

## Autres profils

- 0.6B : profil expérimental pour machines très limitées ; ne pas le présenter comme prêt tant que le dépôt GGUF, le fichier exact, la licence et le SHA-256 n'ont pas été validés.
- 4B : profil facultatif pour machines plus puissantes ; à activer seulement après validation du fichier, de sa licence et de mesures de RAM/vitesse.

Consulter [la spécification SETHIA](../docs/SETHIA.md).
