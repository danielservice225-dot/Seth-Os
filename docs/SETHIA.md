# SETHIA — Assistant IA de SETH-OS

## Objectif

SETHIA est l'assistant utilisateur de SETH-OS. SETHIA est le produit (interface, réglages, permissions et intégration au bureau) ; Qwen est un modèle tiers utilisé comme moteur local. Le nom, l'identité visuelle et les fonctions SETHIA ne changent ni le nom ni la licence du modèle sous-jacent.

## Décisions de la première version

- Première cible : x86_64 / AMD64, KDE Plasma.
- Architecture hybride : moteur local facultatif et fournisseur distant facultatif, sélectionnés explicitement.
- Modèle local standard proposé : Qwen3-1.7B-Instruct au format GGUF Q4_K_M.
- Fichier de référence : `ggml-org/Qwen3-1.7B-GGUF`, `Qwen3-1.7B-Q4_K_M.gguf`.
- Taille publiée du fichier : environ 1,28 Go ; téléchargement à la demande, jamais incorporé dans l'ISO.
- Runtime local : llama.cpp / llama-server, interface HTTP compatible OpenAI sur loopback.
- SETHIA reste désactivable et le système doit rester pleinement utilisable sans modèle ni connexion réseau.

## Profils matériels indicatifs

Ces profils sont des recommandations initiales, pas des garanties de performances. Ils devront être mesurés sur de vrais PC et sur plusieurs profils de VM.

| Mémoire vive | Profil proposé | Politique |
|---|---|---|
| 4 Go | Modèle très compact 0.6B, si son paquet GGUF validé est disponible | Mode expérimental, contexte réduit ; sinon IA distante |
| 8 Go | Qwen3-1.7B Q4_K_M | Modèle local standard, contexte limité |
| 16 Go | Qwen3-1.7B par défaut ; 4B en option après benchmark | Ne pas lancer plusieurs modèles en même temps |
| 32 Go et plus | Modèles supérieurs après tests | Téléchargement volontaire |

Le bureau KDE Plasma, le navigateur et les autres applications utilisent également de la mémoire. SETHIA ne doit pas supposer que toute la RAM est disponible. Une détection automatique ne doit jamais lancer un gros modèle sans consentement.

## Installation et stockage

- Aucun poids de modèle dans le dépôt Git ni dans l'image ISO.
- Le runtime et le modèle sont des composants optionnels.
- Le modèle est stocké dans `$HOME/.local/share/sethia/models/`.
- Vérifier l'espace libre avant téléchargement.
- Télécharger depuis le dépôt amont indiqué, vérifier le SHA-256 publié et conserver la licence/fiche du modèle.
- Ne pas télécharger ou exécuter automatiquement un modèle au premier démarrage.
- L'utilisateur peut supprimer le modèle depuis les paramètres SETHIA sans affecter SETH-OS.

## Sécurité et confidentialité

- Le serveur local doit écouter uniquement sur `127.0.0.1`, jamais sur toutes les interfaces.
- Aucun document, fichier, presse-papiers ou diagnostic n'est transmis sans action explicite.
- Aucun secret d'API dans le dépôt, les scripts, les journaux ou l'ISO.
- Les actions système sont limitées à des opérations explicitement autorisées et expliquées.
- Pas d'exécution libre de commandes shell générées par le modèle.
- Toute action sensible/destructive nécessite une prévisualisation et une confirmation.
- Pas de `sudo` libre depuis une réponse de modèle.

## Étapes de réalisation

1. Définition des profils, sources, licences et règles de sécurité (présent document).
2. Téléchargement volontaire et vérifié du modèle Q4_K_M ; contrôle des prérequis.
3. Intégration du runtime llama.cpp et test local de santé / réponse.
4. Application KDE/Qt SETHIA avec statut local/distant et historique local contrôlé.
5. Fournisseur distant optionnel et gestion sécurisée des clés.
6. Benchmarks sur 4, 8 et 16 Go ; ajustement des profils avant toute promesse matérielle.

## État

Cette étape ajoute la spécification et les outils de préparation. Elle ne constitue pas encore une application graphique terminée, un modèle installé, ni une validation de performances. Le test du runtime et du modèle doit être réalisé dans la VM Kubuntu et sur des PC représentatifs.
