# SETH-OS 1.0 — audit de marque et d’interface

Date : 31 décembre 2026  
Branche : `work/virtualbox-dev-environment`

## Corrections de cette passe

| Zone | Correction du dépôt | Contrôle |
|---|---|---|
| Fonds d’écran | Remplacement du fond unique par quatre créations Recraft V4.1; téléchargement, conversion en JPEG 4K et validation pendant le build. | Script mis à jour; téléchargement et rendu ISO encore à tester. |
| Diaporamas | Suppression du diaporama dans Calamares et absence de slideshow Plasma. | Contrôle des descripteurs et scripts. |
| Illustrations UI | Suppression des SVG de panneau et de boutons de fenêtres faits maison. Breeze natif remplace ces ressources; Papirus Dark fournit les icônes. | Contrôle des dépendances et fichiers dans GitHub Actions. |
| Fenêtres | Suppression de la décoration Aurorae personnalisée; les contrôles Breeze natifs sont conservés. Le flou KWin et la palette SETH-OS restent activés. | Contrôle statique; rendu visuel à valider. |
| Plymouth | Remplacement du spinner ajouté précédemment par le thème texte statique `details`. | Contrôle du descripteur et script. |
| Calamares | Sélection de `seth-os`, nom SETH-OS 1.0, sans logo ni slideshow; suppression de la dépendance au dossier fournisseur Kubuntu. | Contrôle statique; démarrage live à valider. |
| Menu live | Renommage des entrées de lancement de l’installateur en « Installer SETH-OS ». | Contrôle à effectuer sur le menu réel avec l’inventaire live. |
| SDDM | Utilisation du visuel photoréaliste 4K; Breeze natif et Papirus Dark conservés. | Contrôle statique; rendu visuel à valider. |
| Identité | Page d’accueil et libellés de session utilisent SETH-OS. | Contrôles de configuration; test ISO requis. |

## Limites honnêtes

- Le visuel photoréaliste 4K a été généré avec Creative Claw / Nano Banana 3. Le script de Cubic le télécharge depuis son URL permanente et vérifie réellement les dimensions JPEG avant de poursuivre.
- Le fond bleu nuit reste uniquement un repli si le fichier photo n’est pas présent; la construction normale exige l’image 4K.
- Les contrôles CI vérifient les fichiers et scripts; ils ne prouvent pas le rendu de Calamares, Plymouth ou SDDM.
- L’ISO doit être reconstruite depuis cette branche et testée dans une VM neuve. Les anciennes ISO ne contiennent pas ces corrections.

## Audit à refaire à chaque passe

1. Contrôler GRUB, le menu live, Calamares, SDDM, le bureau et les applications.
2. Rechercher Kubuntu/Ubuntu dans les fichiers UI installés; conserver uniquement les identifiants et dépendances techniques nécessaires.
3. Vérifier que la photo 4K est bien présente sur le bureau, SDDM et Calamares, et qu’aucun fond SVG illustré, jeu d’icônes fait maison ou diaporama n’est installé.
4. Exécuter les contrôles shell et CI.
5. Vérifier visuellement le démarrage live, l’installateur, le premier démarrage installé et la connexion.
6. Distinguer les contrôles automatiques des essais réellement exécutés dans VirtualBox.
