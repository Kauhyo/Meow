# Mémoire Globale & Instructions Antigravity

## Préférences Générales
- **Langue par défaut** : Français.
- **Synchronisation multi-PC** : Ce dossier (`~/.gemini`) est synchronisé via le dépôt Git `https://github.com/Kauhyo/Meow.git`.
- **Historique des conversations** : Les transcriptions et artéfacts des sessions passées sont conservés dans `~/.gemini/antigravity-cli/brain/`. Si l'utilisateur fait référence à un travail effectué sur son autre PC, consulter les dossiers présents dans `brain/`.

## Organisation de la Mémoire
- **Mémoire permanente globale** : Ajouter les informations importantes à retenir d'une session à l'autre directement dans ce fichier (`~/.gemini/config/GEMINI.md`).
- **Règles spécifiques** : Placer les règles thématiques dans `~/.gemini/config/rules/`.
- **Compétences (Skills)** : Placer les procédures réutilisables dans `~/.gemini/config/skills/<nom-du-skill>/SKILL.md`.

## Projets en cours

### 🎛️ Création d'un VST avec JUCE + Visual Studio (démarré le 2026-12-07)
- **Profil** : l'utilisateur n'a **aucune base en C++** → expliquer pas à pas, simplement, avec pédagogie.
- **Conversation de référence** : `brain/553ae077-2b70-4294-ba9a-91b360168878/` (guide : `guide_vst_juce.md`).
- **Environnement (PC principal)** :
  - Visual Studio 2026 Community (v18), charge de travail C++ desktop installée.
  - JUCE 9.0.7 : `C:\Users\brazi\Documents\JUCE 2\JUCE` (à utiliser) ; doublon 9.0.6 dans `Documents\juce-9.0.6-windows` (ignorer).
  - Méthode choisie : **Projucer** → exporter Visual Studio 2026, formats VST3 + Standalone.
  - **Projet réel** : `C:\Users\brazi\Documents\vstmoijuce\cettefoiscestlabonne\` (nom du plugin : **MEOW**). Les autres .jucer dans `Documents\plug maison meow\` sont d'anciens essais.
  - DAW de test : **FL Studio** (ajouter le dossier `Builds\VisualStudio2026\x64\Release\VST3` dans les chemins de recherche des plugins).
  - Recompiler en ligne de commande : `Projucer.exe --resave <fichier.jucer>` puis MSBuild sur le `.sln` (Debug/Release x64).
- **Avancement** :
  - ✅ Étapes 1-3 : Projucer configuré, projet créé, 1ʳᵉ compilation OK.
  - ✅ Étape 4 (2026-12-07) : plugin Gain (-24/+24 dB) + Coupe-bas + Coupe-haut (Butterworth, fréquence + pente 12/24/36/48 dB/oct, choix de l'utilisateur), module `juce_dsp` ajouté, code commenté en français, compile en Debug et Release (sauvegarde des fichiers d'origine dans `_sauvegarde_original\`).
  - ⏭️ Ensuite : test dans FL Studio, puis idées : LookAndFeel personnalisé, courbe de réponse, bandes « peak ».
- **Préférence de travail** : l'agent écrit le code directement dans le projet (très commenté en français) puis l'explique ligne par ligne.
