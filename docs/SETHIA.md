# SETHIA — Assistant IA de SETH-OS

## Objectif et identité

SETHIA est l'assistant utilisateur de SETH-OS : interface, réglages, permissions et intégration au bureau. Qwen est un modèle tiers utilisé comme moteur local ; SETHIA ne renomme pas le modèle et respecte sa licence et son attribution.

## Première version

- Cible : AMD64/x86_64 et KDE Plasma.
- Interface de bureau : application Qt/PySide6, accessible depuis le menu des applications.
- Moteur local : llama.cpp / llama-server, API compatible OpenAI, écoute uniquement sur 127.0.0.1:9931.
- Modèle standard proposé : Qwen3-1.7B GGUF Q4_K_M, téléchargé à la demande (environ 1,28 Go).
- Aucun poids de modèle ni runtime n'est inclus dans l'ISO : ils restent facultatifs et sont installés à la demande.
- L'interface n'exécute pas de commandes et ne lit pas les fichiers de l'utilisateur.
- SETHIA est facultative ; SETH-OS reste utilisable sans IA et sans Internet.

## Installation du moteur dans Kubuntu

Installez les outils de compilation avec le gestionnaire de paquets : `sudo apt install git cmake build-essential`.

Depuis la racine du dépôt, exécutez :

```bash
bash tools/install-sethia-runtime.sh
bash tools/download-sethia-model.sh
```

Le runtime est construit dans `~/.local/src/llama.cpp` et le binaire est placé dans `~/.local/bin/`. Le modèle est stocké dans `~/.local/share/sethia/models/`. La compilation utilise deux tâches CPU par défaut pour limiter la charge.

Après intégration dans l'image SETH-OS, ouvrez SETHIA depuis le menu KDE. Pour tester l'interface depuis le dépôt Kubuntu, installez `python3-pyside6.qtwidgets` puis lancez `python3 gui/sethia-desktop.py`.

## Profils matériels indicatifs

Ces profils ne sont pas des garanties ; les performances doivent être mesurées sur de vrais PC et plusieurs profils de VM.

| RAM | Profil proposé | Politique |
|---|---|---|
| 4 Go | 0.6B compact si un fichier et son checksum sont validés | Expérimental ; sinon IA distante |
| 8 Go | Qwen3-1.7B Q4_K_M | Profil local standard, contexte limité |
| 16 Go | 1.7B par défaut ; 4B en option après benchmark | Un seul modèle à la fois |
| 32 Go et plus | Modèles supérieurs après validation | Téléchargement volontaire |

## Confidentialité et sécurité

- Serveur local sur loopback uniquement.
- Aucun document, fichier, presse-papiers ou diagnostic transmis automatiquement.
- Aucun secret d'API dans le dépôt, les scripts ou l'ISO.
- Pas d'exécution libre de commandes shell générées par le modèle.
- Les actions système futures devront être limitées, expliquées et confirmées explicitement.
- Pas de privilège sudo accordé au modèle.

## État actuel

Le dépôt contient une première interface graphique Qt, un lanceur de bureau et un script de construction du runtime llama.cpp. Les contrôles GitHub vérifient la présence des fichiers et leur syntaxe, mais ne prouvent pas que PySide6 fonctionne dans Kubuntu, que le modèle répond correctement, ni que les performances sont acceptables. Ces validations restent à faire dans la VM.
