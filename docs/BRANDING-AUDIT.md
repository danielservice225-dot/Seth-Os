# SETH-OS 1.0 — audit de marque et d’interface

Date : 31 décembre 2026  
Branche : `work/virtualbox-dev-environment`

## Remplacement global des visuels — passe du 2 janvier 2027

Un script unique `tools/apply-seth-os-visual-branding.sh` installe le logo et l'écran de démarrage fournis, puis les applique à Plymouth, GRUB, SDDM et Calamares lorsque les répertoires de marque existent. Le script ne touche pas aux entrées de démarrage, aux paramètres du noyau, à Secure Boot, aux identifiants APT ni aux composants de mise à jour.

**Assets obligatoires avant le build :**
- `branding/assets/seth-os-logo.png`
- `branding/assets/seth-os-splash.png`

Les deux images d'origine ont été retrouvées et inspectées dans les fichiers fournis : le visuel officiel SETH-OS et l'écran de démarrage SETH-OS. Elles doivent être ajoutées au dépôt sous les noms exacts ci-dessus. Le script refuse volontairement de fabriquer un logo de remplacement et arrête la personnalisation si ces assets sont absents. Le fond d'écran de bureau reste la collection de quatre images Recraft déjà déclarée dans le script principal.

## Corrections de cette passe

| Zone | Correction du dépôt | Contrôle |
|---|---|---|
| Fonds d’écran | Remplacement du fond unique par quatre créations Recraft V4.1; téléchargement, conversion en JPEG 4K et validation pendant le build. | Script mis à jour; téléchargement et rendu ISO encore à tester. |
| Diaporamas | Suppression du diaporama dans Calamares et absence de slideshow Plasma. | Contrôle des descripteurs et scripts. |
| Illustrations UI | Suppression des SVG de panneau et de boutons de fenêtres faits maison. Breeze natif remplace ces ressources; Papirus Dark fournit les icônes. | Contrôle des dépendances et fichiers dans GitHub Actions. |
| Fenêtres | Suppression de la décoration Aurorae personnalisée; les contrôles Breeze natifs sont conservés. Le flou KWin et la palette SETH-OS restent activés. | Contrôle statique; rendu visuel à valider. |
| Plymouth | Nouveau thème script SETH-OS utilisant l'écran de démarrage fourni. | Script écrit; rendu ISO à tester. |
| Calamares | Sélection de `seth-os`, nom SETH-OS 1.0, sans logo ni slideshow; suppression de la dépendance au dossier fournisseur Kubuntu. | Contrôle statique; démarrage live à valider. |
| Menu live | Renommage des entrées de lancement de l’installateur en « Installer SETH-OS ». | Contrôle à effectuer sur le menu réel avec l’inventaire live. |
| SDDM | Fond et logo SETH-OS installés dans Breeze; thème natif conservé. | Script écrit; rendu ISO à tester. |
| Identité | Page d’accueil et libellés de session utilisent SETH-OS. | Contrôles de configuration; test ISO requis. |

## Limites honnêtes

- La collection de quatre fonds 16:9 est générée avec Recraft V4.1. Le script de Cubic télécharge chaque source, la convertit en 3840×2160 JPEG et valide le fichier avant de poursuivre.
- Le premier fond Recraft est le repli statique pour SDDM et en cas d’échec du fond animé; la construction exige les quatre fichiers 4K.
- Le workflow a été corrigé : l'assertion Python mal formée est séparée en lignes valides et le contrôle exige désormais les deux PNG, non vides et reconnus comme PNG. Aucun run GitHub Actions n'est encore remonté pour le dernier commit; le succès CI n'est donc pas confirmé.
- Les contrôles CI vérifient les fichiers et scripts; ils ne prouvent pas le rendu de Calamares, Plymouth ou SDDM.
- L’ISO doit être reconstruite depuis cette branche et testée dans une VM neuve. Les anciennes ISO ne contiennent pas ces corrections.

## Audit à refaire à chaque passe

1. Contrôler GRUB, le menu live, Calamares, SDDM, le bureau et les applications.
2. Rechercher Kubuntu/Ubuntu dans les fichiers UI installés; conserver uniquement les identifiants et dépendances techniques nécessaires.
3. Vérifier que les quatre fonds Recraft sont présents, que le premier est utilisé en repli SDDM et qu’aucun fond Kubuntu par défaut n’est sélectionné.
4. Exécuter les contrôles shell et CI.
5. Vérifier visuellement le démarrage live, l’installateur, le premier démarrage installé et la connexion.
6. Distinguer les contrôles automatiques des essais réellement exécutés dans VirtualBox.


## État réel au 2 janvier 2027

- Le script de remplacement des visuels est présent dans la branche de travail et est appelé par le script Cubic principal.
- Les deux PNG sources ont été retrouvés et leur contenu visuel vérifié. Leur intégration binaire dans `branding/assets/` reste à finaliser : ils ne sont pas encore présents dans GitHub.
- Les quatre fonds Recraft sont déjà définis dans le script de personnalisation, mais leur téléchargement et leur rendu ne sont pas encore vérifiés dans une ISO reconstruite.
- Aucun test visuel de démarrage VirtualBox n'a été exécuté par cette modification.
