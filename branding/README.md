# SETH-OS — identité visuelle

SETH-OS adopte une identité sobre : bleu nuit, accent cyan, typographie lisible et composants natifs KDE.

## Règles visuelles de la version 1.0

- Le bureau utilise une image photoréaliste panoramique 4K, téléchargée et contrôlée pendant la construction de l’ISO.
- Aucun fond d’écran illustré en SVG et aucun diaporama ne sont installés.
- Plymouth utilise le rendu texte statique `details`, sans spinner ajouté.
- Calamares affiche le nom SETH-OS et la photographie 4K, sans logo bricolé ni diaporama.
- Les contrôles de fenêtres et le panneau utilisent les composants natifs Breeze de KDE.
- Les icônes proviennent du thème amont Papirus Dark; aucun jeu d’icônes dessiné pour SETH-OS n’est installé.
- La palette et le profil Konsole SETH-OS restent des configurations textuelles, pas des images.

## Fond d’écran 4K

L’image panoramique SETH-OS a été générée avec l’outil spécialisé Creative Claw (Nano Banana 3), au format 16:9 et au niveau 4K. Le script de construction la télécharge depuis son URL permanente, vérifie le format JPEG et refuse une résolution inférieure à 3840×2160. La même image est utilisée sur le bureau, l’écran de connexion SDDM et l’écran d’accueil de Calamares.

Le visuel est photoréaliste et généré par IA; il ne doit pas être présenté comme une photographie documentaire prise sur le terrain. Les détails de génération sont consignés dans `PHOTO-CREDITS.md`.

## Identité de session

Les libellés visibles du système et de la session utilisent SETH-OS. L’identifiant technique `ID=ubuntu` reste inchangé uniquement pour préserver la compatibilité APT et les dépendances de paquets.
