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
  - DAW de test : **FL Studio** (ne scanne les VST3 que dans `C:\Program Files\Common Files\VST3\`, pas dans les chemins personnalisés qui sont réservés au VST2).
  - Recompiler en ligne de commande : `Projucer.exe --resave <fichier.jucer>` puis MSBuild sur le `.sln` (Debug/Release x64).
- **Avancement** :
  - ✅ Étapes 1-3 : Projucer configuré, projet créé, 1ʳᵉ compilation OK.
  - ✅ Étape 4 (2026-12-07) : v1 Gain + Coupe-bas + Coupe-haut (Butterworth 12/24/36/48 dB/oct), testé OK dans FL Studio + jonction automatique créée dans `C:\Program Files\Common Files\VST3\` (`installer_lien_vst3.bat`).
  - ✅ Étape 5 (2026-12-08) : **MEOW CHANNEL (v2 façon console SSL)** :
    - Design hardware SSL inspiré du moodboard de l'utilisateur (métal brossé anthracite, potards SSL colorés Indigo/Bleu SSL12/Violet/Prune/Rose + gris métal pour filtres, bandeaux blancs SSL, vis de rack).
    - **5 bandes EQ** : LOW (Shelf 30–350 Hz), LO-MID (Bell 120–1200 Hz), MID (Bell 300–3000 Hz), HI-MID (Bell 1k–8k Hz), HIGH (Shelf 3k–18k Hz), chacune réglable en Fréquence + Gain (-12/+12 dB).
    - **Coupe-bas / Coupe-haut** conservés (fréquence + pente 12/24/36/48 dB/oct).
    - **Fader Master vertical SSL** (-60 dB / -∞ à +12 dB) + **VU-mètre LED stéréo** (vert/jaune/rouge + pic maintenu).
    - **Bouton lumineux `EQ IN`** (bypass doux 15 ms sans clic) + **écran de courbe de réponse EQ temps réel** (calcul mathématique exact).
    - Nouveau fichier dédié au style/widgets : `Source/SslUi.h` (enregistré dans `.jucer`). Compilé en Release x64 (automatiquement à jour dans FL Studio via la jonction).
  - ⏭️ Ensuite : test de MEOW CHANNEL dans FL Studio, ajustements visuels/audio selon ressenti, ou nouvelles fonctionnalités (Q réglable, compresseur SSL, analyseur de spectre, etc.).
- **Préférence de travail** : l'agent écrit le code directement dans le projet (très commenté en français) puis l'explique ligne par ligne.
