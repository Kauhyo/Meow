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
    - Nouveau fichier dédié au style/widgets : `Source/SslUi.h` (enregistré dans `.jucer`).
  - ✅ Étape 6 (2026-12-08) : **MEOW CHANNEL v3 + nouveau plugin MEOW SPECTRUM** :
    - **MEOW CHANNEL v3** (`1120x650`, compilé en Release x64, automatiquement à jour dans FL via la jonction) :
      - Ajout du réglage **Q** (`0.30 – 10.0`) sur les 5 bandes EQ (mis à jour en direct sur la courbe EQ).
      - Ajout d'un **Compresseur VCA stéréo-lié post-EQ** : `THRESHOLD` (-60 à 0 dB), `RATIO` (1:1 jusqu'à `∞:1` limiteur), `ATTACK` (0.1–100 ms), `RELEASE` (10–1200 ms), `MAKEUP` (0 à +24 dB), bouton lumineux vert `COMP IN` (bypass doux 15 ms) et **VU-mètre LED Gain Reduction (GR)** (0 à -20 dB + valeur numérique).
    - **MEOW SPECTRUM** (nouveau projet indépendant : `C:\Users\brazi\Documents\vstmoijuce\MeowSpectrum\`, pluginName `MEOW SPECTRUM`, pluginCode `Mspc`, compilé en Release x64 VST3) :
      - Analyseur de spectre FFT 4096 points (fenêtre de Hann, FIFO sans verrou `AbstractFifo`, passage audio 100 % transparent).
      - Modes `Stereo (L+R)`, `Left / Right`, `Mid / Side` ; pente `0 / +3 / +4.5 dB/oct` ; vitesse `Fast / Medium / Slow` ; `PEAK` (hold), `FREEZE`, `CLEAR` ; curseur interactif affichant Fréquence + Note musicale + dB ; fenêtre redimensionnable.
      - Script 1-clic `installer_lien_vst3.bat` créé dans le dossier `MeowSpectrum\` pour la jonction VST3.
  - ✅ Étape 7 (2026-12-08) : **MEOW CHANNEL v4 (Switch Linear Phase + Refonte UI haut de gamme)** :
    - **Switch matériel tactile `ZERO LAT ↔ LIN PHASE`** (`PhaseModeSwitch`) avec animation à ressort mécanique, micro-enfoncement au clic et 2 LEDs (Cyan / Violet).
    - **Moteur FIR Phase Linéaire 4096 taps** (IFFT symétrique + fenêtre de Hann + `juce::dsp::Convolution` + ligne à retard 2048 éch. pour bypass `EQ IN` aligné + `setLatencySamples` automatique pour PDC FL Studio).
    - **Courbe de phase en direct** superposée en pointillés sur l'écran OLED (avec bouton `PHASE` cliquable dans le coin) qui se remet à plat à 0° dès qu'on passe en `LIN PHASE`.
    - **Refonte esthétique** (`1180x660`) : potards SSL 6 couches (anneau lumineux bipolaire/unipolaire, double ombre, jupe usinée 24 crans, chanfrein alu, capuchon bombé, encoche blanche gravée), hiérarchie visuelle (Gain grand, Freq moyen, Q en mini trim-pot titane), valeurs sans cadres rectangulaires, fader Master 3D plus sculpté. Compilé en Release x64 VST3.
  - ✅ Étape 8 (2026-12-08) : **MEOW CHANNEL v5 (Grosse MAJ interactive + Pro-C Styles)** :
    1. **Fader Master corrigé et ultra-fluide** : `getSliderThumbRadius` = 22 px + `minSliderPos`/`maxSliderPos` synchronisés au pixel près avec l'échelle dB + `setSliderSnapsToMousePosition(false)` (aucun saut en cliquant).
    2. **Points d'EQ déplaçables sur l'écran OLED** (`EqCurveDisplay`, `1180x690`) : glisser = Fréquence + Gain, molette = Q, double-clic = reset 0 dB, clic droit = menu de forme + infobulle flottante.
    3. **6 formes de filtre par bande** (`Bell`, `Low Shelf`, `High Shelf`, `Low Cut`, `High Cut`, `Notch`), choisies dans chaque colonne ou par clic droit sur le point (Gain automatiquement grisé pour Cut/Notch, compatible Zero Latency et Linear Phase).
    4. **Fréquences 100 % libres (20 Hz – 20 kHz)** sur les 5 bandes (`BAND 1` .. `BAND 5`).
    5. **Nouveau `HardwarePushButton`** pour `EQ IN` et `COMP IN` : enfoncement physique au clic + rebond à ressort + flash LED + barre LED gravée.
    6. **6 caractères Compresseur façon FabFilter Pro-C** (`Clean`, `Classic`, `Opto`, `Punch`, `Mastering`, `Pumping`) modifiant coude, détecteur Peak/RMS, double release dépendant du programme, HPF sidechain interne et chaleur analogique. Compilé en Release x64 VST3.
  - ⏭️ Ensuite : test de MEOW CHANNEL v5 dans FL Studio.
- **Préférence de travail** : l'agent écrit le code directement dans le projet (très commenté en français) puis l'explique ligne par ligne.
