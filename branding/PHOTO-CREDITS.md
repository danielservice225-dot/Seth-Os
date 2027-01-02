# SETH-OS — collection de fonds d’écran

- Usage : fonds d’écran du bureau et image de secours SDDM.
- Générateur : Recraft V4.1.
- Collection : quatre créations 16:9, palette charbon, blanc, orange et vert inspirée de l’identité SETH-OS.
- Fichiers installés : `seth-os-1.jpg` à `seth-os-4.jpg`.
- Résolution installée : 3840×2160 (conversion et validation pendant la personnalisation Cubic).

Sources Recraft :
- https://img.recraft.ai/c0-wIBgSGrUDr3qQchVQO3GBsVi-DN5zc3uSSDgUFD4/raw:1/plain/abs://prod/images/408b5448-16e6-41b3-b535-36eea9dadb71
- https://img.recraft.ai/Kuy9BWAxeJ9lUmBzKwyD3xCCm-4i7JKuKe5CJ2_IumM/raw:1/plain/abs://prod/images/d03f90c8-39d8-46df-9e1f-7e5b71f37203
- https://img.recraft.ai/gHPbFA49Y3iNAPmYE0A1lmThfwe0OnCXWRDCyQjSsOY/raw:1/plain/abs://prod/images/5af70893-8de9-4a72-9c7f-f822cf169971
- https://img.recraft.ai/YipGt4U4serKamDpkaD18jKlT3ojKai3t5dd9ybuRc8/raw:1/plain/abs://prod/images/e399ba98-2bb4-47c9-b9ae-23d2bdef53c5

Le script `tools/customize-plasma-chroot.sh` télécharge les quatre créations, les convertit en JPEG 3840×2160 avec FFmpeg et vérifie chacune avant de poursuivre. Le premier fond sert de repli statique pour SDDM et en cas d’échec du fond animé.

Ces visuels sont des créations générées par IA, pas des photographies documentaires.

## Vidéo de fond d’écran animé

- Fichier installé au build : `seth-os-savanna.mp4`.
- Génération : Creative Claw, Muse Video 2, le 31 décembre 2026, à partir du visuel SETH-OS 4K.
- URL source : https://cdn.creativeclaw.co/u/f262e0ab/videos/bb3d2cec-4fbe-40c1-9d1c-37f359dda6e5.mp4
- Le script de build télécharge le MP4, vérifie sa durée avec `ffprobe` et décode une image avec FFmpeg avant de l’inclure dans l’ISO.
- Lecture via le plugin open source Smart Video Wallpaper Reborn (GPL-2.0+), épinglé au commit `b066e7c9042e962f18ddbd8f1842db41f49d4667`.
- Le son du fond d’écran est coupé par défaut; la lecture se met en pause lorsqu’une fenêtre maximisée ou plein écran est affichée.
