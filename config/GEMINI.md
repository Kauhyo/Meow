# Mémoire Globale & Instructions Antigravity

## Préférences Générales
- **Langue par défaut** : Français.
- **Synchronisation multi-PC** : Ce dossier (`~/.gemini`) est synchronisé via le dépôt Git `https://github.com/Kauhyo/Meow.git`. **Ne synchroniser/push sur GitHub QUE lorsque l'utilisateur le demande explicitement** (jamais automatiquement à la fin d'une réponse).
- **Cible de build MEOW** : pour l'instant, se concentrer **uniquement sur les VST3** (ne pas compiler Standalone ni AU sauf demande explicite).
- **Redimensionnement** : toutes les fenêtres des plugins MEOW doivent être redimensionnables par les coins (`setResizable(true, true)`).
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
  - ✅ Étape 9 (2026-12-09) : **SUITE MEOW — Séparation EQ / Comp + Refonte DA complète (Elektron Analog Heat +FX × FREQ-FX)** :
    - **Objectif global** : suite complète de plugins **MEOW** à déployer sur **FL Studio (VST3)** et **Pro Tools (AAX)**.
    - **Nouvelle Direction Artistique partagée** (`C:\Users\brazi\Documents\vstmoijuce\MeowShared\MeowUi.h`) : châssis aluminium noir anodisé mat micro-texturé 3D, potards cylindriques noirs mats Elektron avec ombre portée profonde et point blanc net, roue principale métallique FREQ-FX (`HeroWheel`), gros sélecteur rotatif cranté 3D entouré de LEDs rondes rouges (`MeowCharacterDial`), touches poussoirs mécaniques 3D (`ElektronDark`, `ElektronActive` gris-perle à LED rouge, `FreqFxTile`), grand écran central CRT/OLED encastré (scanlines subtiles, vignettage, visuels rouge incandescent / ambre / blanc-pêche en mouvement temps réel + bandeau HUD intégré), mini-oscilloscope live (`MeowMiniScope`), mètre LED vertical fin (`MeowEdgeMeter`), rainures d'aération et barre de pied signature avec les 3 voyants lumineux (bleu glacé / rose / rouge).
    - **3 plugins indépendants compilés en Release x64 VST3 (zéro erreur)** :
      1. **MEOW EQ** (`C:\Users\brazi\Documents\vstmoijuce\MeowEq\`, pluginCode `Meq1`, `1080×650`) : EQ pur séparé du compresseur (Low/High Cut Butterworth 12–48 dB/oct, 5 bandes libres 20 Hz–20 kHz × 6 formes, Zero Latency ↔ Linear Phase FIR 4096 taps, Output Gain) + **spectre RTA vivant incandescent derrière la courbe EQ** + points interactifs + mini-scope.
      2. **MEOW COMP** (`C:\Users\brazi\Documents\vstmoijuce\MeowComp\`, pluginCode `Mcp1`, `980×620`) : compresseur dédié avec gros sélecteur cranté 3D `CHARACTER` (6 styles Pro-C : Clean, Classic, Opto, Punch, Mastering, Pumping), roue `THRESHOLD`, `RATIO`, `ATTACK`, `RELEASE`, `MAKEUP`, **compression parallèle `MIX`**, **filtre sidechain `SC HPF`**, `OUTPUT` + écran CRT vivant (mode `SPLIT` / `SCROLL` ruban GR incandescent / `CURVE` transfert avec bille lumineuse temps réel + seuil glissable à la souris).
      3. **MEOW SPECTRUM** (`C:\Users\brazi\Documents\vstmoijuce\MeowSpectrum\`, pluginCode `Mspc`, redimensionnable `960×560`) : refonte complète Elektron × FREQ-FX (pavés `STEREO` / `L-R` / `M-S`, touches `PEAK` / `FREEZE` / `CLEAR`, potards 3D `SLOPE` / `SMOOTH` / `FLOOR`, détection fréquence dominante + note musicale en temps réel, mini-scope, mètre LED fin).
    - **Installateur VST3 1-clic de la suite** : `C:\Users\brazi\Documents\vstmoijuce\installer_suite_meow_vst3.bat` (à exécuter en Admin pour créer les 3 jonctions VST3 dans `C:\Program Files\Common Files\VST3\`). L'ancien tout-en-un reste archivé dans `cettefoiscestlabonne\`.
  - ✅ Étape 10 (2026-12-09) : **Refonte PRO Pantone Gunpowder + 3D poussé + Vrai Preset Browser + Refonte MEOW EQ** :
    - **`MeowShared/MeowUi.h` v2** : noir profond **Pantone Gunpowder** (`#191A1D` → `#0D0E10`), panneaux CNC en retrait (`#0A0B0D`), potards 3D photoréalistes multi-couches (ombre 5 passes, fût conique en perspective, biseau spéculaire, face concave, micro-graduations gravées), boutons poussoirs 3D épais à tranche physique de 4 px qui s'enfonce au clic + lentilles LED 3D, et barre de pied sobre avec le **nom du plugin centré en bas au milieu**.
    - **`MeowShared/MeowPresetManager.h`** : vraie fenêtre modale **Preset Browser** intégrée (onglets `ALL` / `FACTORY` / `USER`, sauvegarde réelle en `.xml` dans `Documents\MEOW Audio\Presets\<Plugin>\`, suppression, `INIT`, navigation `< >`), avec 8 presets Factory sur MEOW EQ et 7 presets Factory sur MEOW COMP.
    - **MEOW EQ v2** (`1080×660`, layout épuré sans colonne gauche) : barre supérieure claire (`Presets`, `ACTIVE`, `LINEAR PHASE`, `PHASE CURVE`, `ANALYZER`), **boutons 3D ON/OFF individuels** pour chacune des 5 bandes + `LOW CUT` + `HIGH CUT` (**Low Cut et High Cut désactivés par défaut à l'ouverture**), nom `MEOW EQ` centré en bas.
    - **MEOW COMP v2** (`980×640`) & **MEOW SPECTRUM v2** (`960×560`) alignés sur la même charte Gunpowder pro + barre supérieure épurée + noms centrés en bas. Tous les 3 compilés en Release x64 VST3.
  - ✅ Étape 11 (2026-12-09) : **SUITE MEOW v3 — Thèmes dynamiques, Presets par dossiers, Tutoriel interactif guidé, Logo Chat lumineux & Finitions studio** :
    - **Thèmes de couleurs sur fond noir Gunpowder** (`MeowUi.h` v3) : 7 thèmes (*Crimson & Orange*, *Deep Violet & Lilac*, *Violet & Acid Lime*, *Mint & Sky Blue*, *Cyber Pink & Cyan*, *Solar Gold & Rose*, *Cobalt & Ice*), bouton compact spectre arrondi (`MeowThemeButton`) sur les 3 plugins, sauvegardé dans `Documents\MEOW Audio\theme.cfg`.
    - **Écran moderne profondément encastré** (`drawCrtFrame` / `drawCrtOverlay`) + **potards 3D 100 % concentriques** (gap uniforme sur toute la course rétroéclairée) + **petit chat lumineux cliquable** (`MeowCatButton`) en bas à droite à la place des 3 points.
    - **Tutoriel interactif guidé** (`MeowShared/MeowTutorial.h`) : ouverture automatique au 1er lancement de chaque plugin (`tutorial_seen_<Plugin>.cfg`) + relance au clic sur le chat ; spotlight + boîtes concises (**COMMENT / POURQUOI / QUAND**) sur chaque contrôle audio important.
    - **Presets par dossiers** (`MeowPresetManager.h` v3) : navigateur 2 colonnes (`FOLDERS` | `PRESETS`), 30 presets dans MEOW EQ et 25 presets dans MEOW COMP (`Init`, `Vocals`, `Drums`, `Bass`, `Guitar`, `Keys & Synth`, `Mix Bus`, `Mastering`, `FX`, `User`).
    - **MEOW EQ v3** : option **6 dB/oct** (Butterworth 1er ordre) sur Low Cut / High Cut, cache de courbe pour resize fluide, boutons `BYPASS` / `PHASE CORRECTION` / `PHASE VIEW` / `ANALYZER`.
    - **MEOW COMP v3** : **SC HPF jusqu'à 20 kHz** (mapping log), petit bouton 3D **`ON`** à LED placé en bas à droite du potard `SC HPF`, nouveau potard **Gain Studio cannelé 12 lobes** (`knobStyle = 3`) sur `MAKEUP` & `OUTPUT`, roue `CHARACTER` corrigée (ordre horaire + clic direct), balistique VU DSP continue (40 ms / 140 ms) sur le point lumineux de la courbe.
    - **MEOW SPECTRUM v3** : couleurs `LEFT/RIGHT` & `MID/SIDE` très contrastées + légende intégrée dans l'écran, châssis Gunpowder par tuile 128×128 pour un redimensionnement instantané.
    - Les 3 VST3 Release x64 sont compilés, déployés et vérifiés dans `C:\Program Files\Common Files\VST3\`.
  - ✅ Étape 12 (2026-12-10) : **Optimisation Suite MEOW + 4 nouveaux plugins (Total : 7 VST3 compilés Release x64)** :
    - **Optimisations & UX (`MeowShared`, EQ, Comp, Spectrum)** : aide interactive légère façon FabFilter (carte de bienvenue + bouton `MEOW` au 1er lancement + infobulles au survol, dont presets), passerelle **barre Espace** (`MeowSpacebarBridge`) vers FL Studio, menus Popup relookés Gunpowder et ancrés au clic, `MeowOversamplingBadge`, `MeowScaledEditorBase`, `MeowDsp` rapide, 0 % CPU graphique à l'arrêt, châssis par tuile (40× moins de RAM).
    - **MEOW EQ** : Oversampling `OFF / 2x` en Zero Latency, filtres zéro-allocation, analyzer recalibré Pro-Q 4 (60 FPS continus, 4096 pts, +4.5 dB/oct, table LUT 320 pts, pic max par colonne), **mini-pilule au survol des points 1–5** (**Power ON/OFF** + **Casque Solo post-EQ** au clic ou maintien/glisser).
    - **MEOW COMP** : `LOOKAHEAD` (5 ms), Oversampling `OFF / 2x / 4x`, vraies courbes log sur `RATIO/ATTACK/RELEASE`, changement d'échelle dB (`12/18/30/60 dB`, défaut 3 en 3 dB).
    - **MEOW SPECTRUM** : `SMOOTH` boosté + zéro allocation par frame.
    - **MEOW LIMITER** (`MeowLimiter/`, `Mlm1`, `1040×650`) : True Peak Brickwall (`OFF/2x/4x/8x`, défaut 4x), 4 styles (*Transparent, Punchy, Dynamic, Modern Loud*), `DRIVE` `0–18 dB`, `CEILING` `-6..0 dBTP` glissable, `LOOKAHEAD ON/OFF` (`0.1–5 ms`), `AUTO REL` (grise `RELEASE`), `STEREO LINK`, `1:1 MONITOR`, Dither TPDF (`OFF/16/24-bit`), compteur **LUFS BS.1770-4** (*M/S/I*) + True Peak dBTP.
    - **MEOW CLIPPER** (`MeowClipper/`, `Mcl1`, `920×560`, façon T-RackS Classic Clipper+) : courbe continue `SLOPE` (`0% HARD` ↔ `100% SOFT` C1-continue), Oversampling `OFF/2x/4x/8x` (défaut 4x), `GAIN` `0–18 dB`, `CEILING` `-12..0 dBFS` glissable, `MIX` parallèle aligné en phase, `OUTPUT`, `1:1 MONITOR`, `DELTA`, écran unifié forme d'onde + courbe de transfert temps réel.
    - **MEOW DE-ESSER** (`MeowDeEsser/`, `Mds1`, `820×520`, façon Waves DeEsser) : grande **barre verticale Sidechain/Threshold** (seuil glissable + éclairage vif au-dessus du seuil) + barres verticales `ATTEN` (GR) et `OUT`, écran filtre dynamique `1–20 kHz` (spectre FFT 4096 pts + courbe qui plonge en temps réel selon la GR + poignée `FREQ` glissable + molette `WIDTH`), modes `SPLIT` (LR4 24 dB/oct plat en `HIGH-PASS` / Peak dynamique en `BAND-PASS`) vs `WIDE`, `AUDITION`, `LOOKAHEAD` (2 ms ON/OFF).
    - **MEOW GATE** (`MeowGate/`, `Mgt1`, `780×520`, façon kHs Gate) : grande **barre verticale de niveau** à gauche (éclairée au thème quand OPEN, ardoise quand CLOSED) avec poignée `THRESHOLD` et zone `TOLERANCE` hachurée haute visibilité dessinée au premier plan + barres `GR` et `OUT`, 6 potards (`THRESHOLD`, `TOLERANCE`, `RANGE`, `ATTACK`, `HOLD`, `RELEASE`), `FLIP`, `LOOKAHEAD` (2 ms), `EXT SC`.
    - **Scripts à jour** : `installer_suite_meow_vst3.bat` (7 VST3 en CRLF ASCII), `build-meow.ps1` (inclut `VST3ManifestHelper` auto), `build-meow-locked.ps1` (verrou Mutex).
  - ✅ Étape 13 (2026-12-11) : **AAX Pro Tools (EQ/Comp) + Refonte Pro-Q 4 sur MEOW EQ + Calibration Mastering BS.1770-4 sur MEOW LIMITER + MAJ MEOW SPECTRUM** :
    - **Pro Tools AAX** : ajout `buildAAX` dans `MeowEq.jucer` (`com.meow.MeowEq`, cat 1) et `MeowComp.jucer` (`com.meow.MeowComp`, cat 2), ajout `-IncludeAAX` / `-SkipVST3` dans `build-meow.ps1`, création de `installer_suite_meow_aax.bat` (jonctions `C:\Program Files\Common Files\Avid\Audio\Plug-Ins` pour Pro Tools Developer, non signés PACE). *(Attention : l'AAX de MEOW EQ du matin 09h14 est antérieur aux ajouts Pro-Q 4 de 11h00 ; seul le VST3 a été recompilé à 11h07.)*
    - **MEOW EQ** (VST3 recompilé) : refonte complète **Low Cut / High Cut façon FabFilter Pro-Q 4** en biquads **64-bit (`MeowBiquad64`)** avec **10 pentes** (`6, 12, 18, 24, 30, 36, 48, 72, 96 dB/oct` + `Brickwall` ordre 24 / 144 dB/oct), **Q résonant** (`lowCutQ` / `highCutQ`, actif de 12 à 96 dB/oct, grisé en 6 dB et Brickwall), **poignées interactives `LC` / `HC`** sur l'écran (glisser depuis le bord OFF active le filtre, vertical/molette = Q, Ctrl+molette / badge pilule = pente, double-clic sur les bords = activer Cut, info-bulle live au drag), **Solo pré-EQ** sur `LC` / `HC` (via `soloPreBuffer`), et indices de pentes des 30 presets mis à jour.
    - **MEOW LIMITER** (VST3 recompilé) : oversampling **FIR phase linéaire equiripple** (`2x/4x/8x`, zéro overshoot au downsampling + marge `-0.04 dB` en True Peak), vrai détecteur **True Peak 4x ITU-R BS.1770-4 Annexe 2** (FIR polyphase 48 taps) sur la sortie finale post-Dither / pré-`1:1 Monitor`, **K-weighting 64-bit (`Biquad64`) analytique exact** (Brecht De Man 2018, toutes fréquences d'échantillonnage), Integrated LUFS par **histogramme 1600 bins (0.05 LU)** à énergie linéaire exacte, fenêtres M (400 ms) et S (3.0 s) stables + gestion Smart Disable (`hostSuspended`) et `hudHash` 0.1 dB.
    - **MEOW SPECTRUM** (VST3 recompilé) : plage `FLOOR` passée à `-120 .. -60 dB` (`-100 dB` par défaut).
    - **Pass qualité & 7 correctifs compilés (6 VST3 recompilés en Release x64)** :
      1. Bug `drawKnobLabel` corrigé (`true` au lieu de `.isEnabled()`) dans `MeowEq`, `MeowLimiter` et `MeowDeEsser` (les labels ne sautent plus sous le potard quand grisés).
      2. Rafraîchissement immédiat des labels au changement ON/OFF dans `MeowEq` (`bandsPanelArea`) et `MeowComp` (`dynamicsPanelArea` pour `SC HPF`).
      3. `MeowSpectrum` : courbe qui redescend proprement à `-140 dB` (0 % CPU) à l'arrêt de la lecture / Smart Disable au lieu de boucler la FFT sur le dernier tampon figé.
      4. `MeowClipper` : `requestResetMeters()` remet immédiatement les atomiques à zéro (clic HUD fonctionnel même sur Pause).
      5. `MeowEq`, `MeowComp`, `MeowLimiter` : découpage en sous-blocs `<= preparedBlockSize` avant oversampling (anti-crash FL Studio en blocs variables).
      6. `MeowEq` : glisser-Solo sur `LC` / `HC` depuis l'état OFF active automatiquement le filtre et suit la souris.
      7. `SafePointer` ajouté sur tous les `PopupMenu::showMenuAsync` (`MeowUi.h`, `MeowEq`, `MeowComp`, `MeowLimiter`, `MeowClipper`).
    - **Exports multi-plateformes (Windows portable + macOS Universal Binary)** :
      - Fix portabilité macOS CoreGraphics dans `MeowShared/MeowUi.h` (`#include <algorithm>` + `img.setPixelAt()` dans `getAnodizedNoiseTile()`).
      - **Export Windows portable** (`C:\Users\brazi\Desktop\SUITE_MEOW_VST3\`) : les 7 `.vst3` Release x64 + `INSTALLER_MEOW_VST3.bat` + `LISEZ-MOI.txt`.
      - **Export macOS + Compilation Cloud GitHub Actions** (`C:\Users\brazi\Desktop\SUITE_MEOW_MAC\` → dépôt GitHub dédié `https://github.com/Kauhyo/mac-vst`) : `CMakeLists.txt` JUCE 9.0.7 Universal Binary (`arm64;x86_64`, macOS 11.0+, formats `VST3` + `AU`) + workflow `.github/workflows/build-macos.yml` (`runs-on: macos-latest`), compilation cloud réussie ✅ générant l'artefact **`SUITE_MEOW_MAC_VST3_AU`** (`.zip` contenant les 7 `.vst3` + 7 `.component` AU signés ad-hoc + script `INSTALLER_SUR_MAC.command`).
  - ⏭️ Ensuite : tester la suite sur PC (FL Studio / Pro Tools via wrapper) et sur Mac (`SUITE_MEOW_MAC_VST3_AU.zip`), puis attaquer de nouveaux plugins.
- **Préférence de travail** : l'agent écrit le code directement dans le projet (très commenté en français) puis l'explique ligne par ligne.
