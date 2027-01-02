# Assets visuels SETH-OS

Les fichiers attendus dans ce dossier sont :

- `seth-os-logo.svg` : **logo officiel fourni par l'utilisateur**, source vectorielle à conserver sans modification.
- `seth-os-splash.webp` : master WebP de l’écran de démarrage officiel SETH-OS, généré avec Recraft V4.1 Pro.

Le script `tools/apply-seth-os-visual-branding.sh` exporte le SVG en PNG haute résolution à l'aide de `rsvg-convert` pour les composants qui exigent une image bitmap. Le SVG reste la source de vérité ; ne pas le remplacer par un recadrage d'un autre visuel.

Placez ces deux fichiers dans ce dossier avant de lancer `tools/customize-plasma-chroot.sh`.

## Règles impératives

- Ne pas redessiner, recolorer, rogner, étirer ou reconstruire le logo.
- Ne pas utiliser le logo recadré depuis l'ancien écran de démarrage.
- Garder les proportions originales du SVG.
- Le splash reste un fichier distinct du logo.


Le master WebP est converti en PNG pendant l’intégration au système avec `dwebp` (paquet Ubuntu `webp`). Le logo SVG officiel reste séparé et inchangé.
