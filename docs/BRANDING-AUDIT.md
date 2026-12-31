# SETH-OS 1.0 — audit de marque et d’interface

Date : 31 décembre 2026  
Branche : `work/virtualbox-dev-environment`

## Corrections de cette passe

| Zone | Correction du dépôt | Contrôle |
|---|---|---|
| Fonds d’écran | Suppression des cinq fonds SVG illustrés et de leur installation. Fond uni bleu nuit temporaire. | Contrôle statique et CI. |
| Diaporamas | Suppression du diaporama dans Calamares et absence de slideshow Plasma. | Contrôle des descripteurs et scripts. |
| Illustrations UI | Suppression des SVG de panneau et de boutons de fenêtres faits maison. Breeze natif remplace ces ressources; Papirus Dark fournit les icônes. | Contrôle des dépendances et fichiers dans GitHub Actions. |
| Fenêtres | Suppression de la décoration Aurorae personnalisée; les contrôles Breeze natifs sont conservés. Le flou KWin et la palette SETH-OS restent activés. | Contrôle statique; rendu visuel à valider. |
| Plymouth | Remplacement du spinner ajouté précédemment par le thème texte statique `details`. | Contrôle du descripteur et script. |
| Calamares | Sélection de `seth-os`, nom SETH-OS 1.0, sans logo ni slideshow; suppression de la dépendance au dossier fournisseur Kubuntu. | Contrôle statique; démarrage live à valider. |
| Menu live | Renommage des entrées de lancement de l’installateur en « Installer SETH-OS ». | Contrôle à effectuer sur le menu réel avec l’inventaire live. |
| SDDM | Suppression de l’image SVG de fond; Breeze natif et Papirus Dark conservés. | Contrôle statique; rendu visuel à valider. |
| Identité | Page d’accueil et libellés de session utilisent SETH-OS. | Contrôles de configuration; test ISO requis. |

## Limites honnêtes

- La photographie HD/4K finale n’est pas encore intégrée. La génération Canva a échoué car le quota de crédits est épuisé et le téléchargement direct de l’image source sous licence n’est pas accessible depuis cet environnement. Aucun faux fichier photo ni image basse résolution n’est substitué.
- Le fond bleu nuit est un état transitoire propre, pas la livraison de la photographie finale.
- Les contrôles CI vérifient les fichiers et scripts; ils ne prouvent pas le rendu de Calamares, Plymouth ou SDDM.
- L’ISO doit être reconstruite depuis cette branche et testée dans une VM neuve. Les anciennes ISO ne contiennent pas ces corrections.

## Audit à refaire à chaque passe

1. Contrôler GRUB, le menu live, Calamares, SDDM, le bureau et les applications.
2. Rechercher Kubuntu/Ubuntu dans les fichiers UI installés; conserver uniquement les identifiants et dépendances techniques nécessaires.
3. Vérifier qu’aucun fond SVG illustré, jeu d’icônes fait maison ou diaporama n’est installé.
4. Exécuter les contrôles shell et CI.
5. Vérifier visuellement le démarrage live, l’installateur, le premier démarrage installé et la connexion.
6. Distinguer les contrôles automatiques des essais réellement exécutés dans VirtualBox.
