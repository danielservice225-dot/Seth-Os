# SETH-OS 4K wallpaper — provenance

- Usage : fond d’écran du bureau, arrière-plan SDDM et image d’accueil Calamares.
- Modèle : Google Nano Banana 3 via Creative Claw.
- Génération : 31 décembre 2026.
- Format demandé : 16:9, JPEG, résolution 4K.
- Asset ID Creative Claw : `5aeafa88-2cce-4a31-a7d9-c0a3b5920d21`.
- Job ID : `848f1b3a-73ed-4725-b7ce-bf5f2c2221d0`.
- URL permanente : https://cdn.creativeclaw.co/u/f262e0ab/images/291ec8af-9660-4647-9590-3e57b1694a5e.jpg

Le script `tools/customize-plasma-chroot.sh` télécharge cette image pendant la construction de l’ISO et vérifie le marqueur JPEG ainsi que les dimensions réelles. Il interrompt la personnalisation si l’image n’est pas disponible ou si sa résolution est inférieure à 3840×2160.

Cette ressource est une image photoréaliste générée par IA, pas une photographie documentaire.

## Vidéo de fond d’écran animé

- Fichier installé au build : `seth-os-savanna.mp4`.
- Génération : Creative Claw, Muse Video 2, le 31 décembre 2026, à partir du visuel SETH-OS 4K.
- URL source : https://cdn.creativeclaw.co/u/f262e0ab/videos/bb3d2cec-4fbe-40c1-9d1c-37f359dda6e5.mp4
- Le script de build télécharge le MP4, vérifie sa durée avec `ffprobe` et décode une image avec FFmpeg avant de l’inclure dans l’ISO.
- Lecture via le plugin open source Smart Video Wallpaper Reborn (GPL-2.0+), épinglé au commit `b066e7c9042e962f18ddbd8f1842db41f49d4667`.
- Le son du fond d’écran est coupé par défaut; la lecture se met en pause lorsqu’une fenêtre maximisée ou plein écran est affichée.
