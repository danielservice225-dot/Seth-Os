# SETH-OS — identité visuelle

SETH-OS adopte une identité sobre : bleu nuit, accent cyan, typographie lisible et composants natifs KDE.

## Règles visuelles de la version 1.0

- Le bureau utilise une image photoréaliste panoramique 4K, téléchargée et contrôlée pendant la construction de l’ISO.
- Aucun fond d’écran illustré en SVG et aucun diaporama ne sont installés.
- Plymouth utilise le thème graphique SETH-OS et l’image officielle fournie, sans spinner tiers ajouté.
- Calamares affiche le nom SETH-OS et l’écran de démarrage officiel fourni, sans diaporama.
- Les contrôles de fenêtres et le panneau utilisent les composants natifs Breeze de KDE.
- Les icônes proviennent du thème amont Papirus Dark; aucun jeu d’icônes dessiné pour SETH-OS n’est installé.
- La palette et le profil Konsole SETH-OS restent des configurations textuelles, pas des images.

## Fond d’écran 4K

L’image panoramique SETH-OS a été générée avec l’outil spécialisé Creative Claw (Nano Banana 3), au format 16:9 et au niveau 4K. Le script de construction la télécharge depuis son URL permanente, vérifie le format JPEG et refuse une résolution inférieure à 3840×2160. Cette image reste réservée au bureau et au fond d’écran de session; les écrans de démarrage, de connexion et d’accueil installateur utilisent le visuel officiel SETH-OS dédié.

Le visuel est photoréaliste et généré par IA; il ne doit pas être présenté comme une photographie documentaire prise sur le terrain. Les détails de génération sont consignés dans `PHOTO-CREDITS.md`.

## Identité de session

Les libellés visibles du système et de la session utilisent SETH-OS. L’identifiant technique `ID=ubuntu` reste inchangé uniquement pour préserver la compatibilité APT et les dépendances de paquets.
