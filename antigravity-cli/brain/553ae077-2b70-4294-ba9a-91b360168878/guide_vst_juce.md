# 🎛️ Créer un VST avec JUCE + Visual Studio (parcours débutant)

## Ton environnement (détecté automatiquement)

| Élément                            | Emplacement                                             | Statut                                         |
| ---------------------------------- | ------------------------------------------------------- | ---------------------------------------------- |
| Visual Studio 2026 Community (v18) | `C:\Program Files\Microsoft Visual Studio\18\Community` | ✅ Charge de travail C++ desktop installée      |
| JUCE **9.0.7** (le plus récent)    | `C:\Users\brazi\Documents\JUCE 2\JUCE`                  | ✅ À utiliser                                   |
| JUCE 9.0.6 (ancien)                | `C:\Users\brazi\Documents\juce-9.0.6-windows\JUCE`      | ⚠️ Doublon, à ignorer (ou supprimer plus tard) |

---

## 🗺️ Feuille de route

```mermaid
flowchart LR
    A["1. Relier Projucer et VS"] --> B["2. Compiler le plugin vide"]
    B --> C["3. Comprendre les 4 fichiers"]
    C --> D["4. Premier bouton : Gain"]
    D --> E["5. Paramètres automatisables"]
    E --> F["6. Ton vrai plugin"]
    F --> G["7. Test dans ton DAW + Release"]
```

> [!NOTE]
> **Le lien entre JUCE et Visual Studio, c'est le Projucer.** Tu ne crées jamais le projet directement dans Visual Studio : le Projucer génère une « solution » Visual Studio (`.sln`/`.slnx`) toute prête, que tu ouvres ensuite pour écrire le code et compiler.

---

## Étape 1 — Configurer le Projucer (une seule fois)

1. Lance **`C:\Users\brazi\Documents\JUCE 2\JUCE\Projucer.exe`** (bien celui de « JUCE 2 », version 9.0.7).
2. Menu **File → Global Paths…** et règle :
   - **Path to JUCE** : `C:\Users\brazi\Documents\JUCE 2\JUCE`
   - **JUCE Modules** : `C:\Users\brazi\Documents\JUCE 2\JUCE\modules`
3. Ferme la fenêtre (c'est enregistré automatiquement).

## Étape 2 — Créer ton premier projet de plugin

1. **File → New Project…** → colonne de gauche **Plug-In** → **Basic**.
2. Remplis :
   - **Project Name** : `MonPremierPlugin` *(sans espaces ni accents)*
   - **Modules** : laisse par défaut (« Global JUCE modules path »)
   - **Exporters** : coche **Visual Studio 2026**
3. Clique **Create…** et choisis le dossier **`C:\Users\brazi\VST`** (crée-le s'il n'existe pas — évite les chemins avec espaces).
4. Clique sur l'**icône engrenage** (Project Settings) en haut à gauche et vérifie :
   - **Plugin Formats** : coche **VST3** et **Standalone**
   - **Plugin Manufacturer** : ton nom / pseudo
   - **Plugin Manufacturer Code** : 4 lettres, **la 1ʳᵉ en majuscule**, ex. `Kauh`
   - **Plugin Code** : 4 caractères uniques, ex. `Mpp1`
5. **Ctrl+S** pour sauvegarder, puis clique sur le **bouton Visual Studio** en haut à droite (« Save and Open in IDE »).

## Étape 3 — Compiler dans Visual Studio

1. Dans l'**Explorateur de solutions** (à droite), tu vois 3 projets :
   - `MonPremierPlugin_SharedCode` → ton code commun
   - `MonPremierPlugin_VST3` → le fichier `.vst3`
   - `MonPremierPlugin_StandalonePlugin` → une appli `.exe` pour tester sans DAW
2. En haut, vérifie la configuration **Debug** et la plateforme **x64**.
3. Clic droit sur **`MonPremierPlugin_StandalonePlugin`** → **Définir comme projet de démarrage**.
4. Appuie sur **F5** (la 1ʳᵉ compilation prend quelques minutes, c'est normal).
5. ✅ **Objectif** : une fenêtre s'ouvre avec écrit **« Hello World! »**. C'est ton plugin qui tourne !

Le fichier VST3 se trouve ensuite dans :
`C:\Users\brazi\VST\MonPremierPlugin\Builds\VisualStudio2026\x64\Debug\VST3\MonPremierPlugin.vst3`

> [!TIP]
> Si la compilation échoue, copie-colle simplement le message de la fenêtre **Liste d'erreurs** (ou **Sortie**) ici : je le corrige avec toi.

---

✅ **Étapes 1 à 3 validées** (2026-12-07). Le vrai projet s'appelle **`cettefoiscestlabonne`** (nom du plugin : **MEOW**) :
`C:\Users\brazi\Documents\vstmoijuce\cettefoiscestlabonne\`

---

## Étape 4 — Le plugin MEOW : Gain + Coupe-bas + Coupe-haut

### Ce que fait le plugin

| Réglage | Type | Plage | Défaut |
|---|---|---|---|
| **Gain** | bouton rotatif | -24 à +24 dB | 0 dB |
| **Coupe-bas** (passe-haut) – fréquence | bouton rotatif | 20 Hz – 20 kHz | 20 Hz |
| **Coupe-bas** – pente | menu | 12 / 24 / 36 / 48 dB/oct | 12 |
| **Coupe-haut** (passe-bas) – fréquence | bouton rotatif | 20 Hz – 20 kHz | 20 kHz |
| **Coupe-haut** – pente | menu | 12 / 24 / 36 / 48 dB/oct | 12 |

Tous les réglages sont **automatisables dans FL Studio** et **sauvegardés avec le projet `.flp`**.

### Ce qui a été modifié
1. Ajout du module **`juce_dsp`** (les outils de traitement du son : filtres, gain…) dans le `.jucer`, puis régénération du projet Visual Studio.
2. Réécriture des 4 fichiers de `Source\` (tous commentés en français). Les fichiers d'origine sont sauvegardés dans `_sauvegarde_original\`.

### Comment le plugin est organisé

```mermaid
flowchart LR
    UI["PluginEditor : boutons et menus"] -- "Attachments" --> P["apvts : les 5 paramètres"]
    FL["FL Studio : automation et sauvegarde"] <--> P
    P --> PR["PluginProcessor.processBlock"]
    IN["Son entrant"] --> PR
    PR --> LC["Coupe-bas : 1 à 4 étages"] --> HC["Coupe-haut : 1 à 4 étages"] --> G["Gain lissé"] --> OUT["Son sortant"]
```

- **`PluginProcessor`** = le **cerveau audio**. `processBlock()` reçoit le son par petits paquets et fait passer chaque échantillon dans les filtres, puis applique le gain.
- **`PluginEditor`** = la **façade**. Elle ne touche jamais au son ; elle bouge seulement les paramètres.
- **`apvts`** (AudioProcessorValueTreeState) = le **tableau de bord partagé** entre les deux, et avec FL Studio.
- **Une pente de 12 dB/oct = 1 « étage » de filtre.** Pour 48 dB/oct, on enchaîne 4 étages identiques.

### À faire de ton côté
1. Dans Visual Studio, accepte le message **« Recharger tout »** (le projet a été modifié de l'extérieur).
2. Lance le **Standalone** avec **F5** et teste les boutons (le Standalone peut lire ton micro / entrée audio : réglages via le bouton *Options* en haut).

## Étape 5 — Tester dans FL Studio

> [!IMPORTANT]
> **Spécificité FL Studio** : les chemins personnalisés (*Plugin search paths*) ne scannent que les anciens **VST2 (`.dll`)**. Pour les **VST3**, FL Studio regarde uniquement dans le dossier officiel de Windows : **`C:\Program Files\Common Files\VST3\`**.

1. ✅ La version **Release** est déjà compilée (plus rapide que Debug, idéale dans FL). Pour la recompiler plus tard : dans Visual Studio, choisis **Release** au lieu de Debug → **Générer → Générer la solution** (Ctrl+Maj+B).
2. Copie le dossier **`cettefoiscestlabonne.vst3`** depuis :
   `C:\Users\brazi\Documents\vstmoijuce\cettefoiscestlabonne\Builds\VisualStudio2026\x64\Release\VST3\`
   et colle-le dans :
   **`C:\Program Files\Common Files\VST3\`** *(clique sur « Continuer » si Windows demande les droits administrateur)*.
3. Dans FL Studio : **Options → Manage plugins** → clique **Find installed plugins** (avec *Verify plugins* coché), puis coche l'étoile ⭐ à côté de **MEOW**.
4. Sur une piste du **Mixer** → un slot vide → **MEOW**.

### Astuce : ne plus jamais copier-coller le `.vst3` (lien de dossier)
Ferme FL Studio, ouvre **PowerShell en tant qu'administrateur** et exécute ces 2 lignes une seule fois :
```powershell
Remove-Item "C:\Program Files\Common Files\VST3\cettefoiscestlabonne.vst3" -Recurse -Force
New-Item -ItemType Junction -Path "C:\Program Files\Common Files\VST3\cettefoiscestlabonne.vst3" -Target "C:\Users\brazi\Documents\vstmoijuce\cettefoiscestlabonne\Builds\VisualStudio2026\x64\Release\VST3\cettefoiscestlabonne.vst3"
```
Dès que tu recompiles en **Release**, FL Studio a automatiquement la nouvelle version.

### Où voir ton code dans Visual Studio
Dans l'**Explorateur de solutions** (à droite, ou menu *Affichage → Explorateur de solutions* / `Ctrl+Alt+L`) :
`cettefoiscestlabonne_SharedCode` → `cettefoiscestlabonne` → `Source` → double-clique sur l'un des 4 fichiers (`PluginProcessor.h/.cpp` et `PluginEditor.h/.cpp`).

> [!WARNING]
> **Avant de recompiler, ferme FL Studio** (ou retire le plugin du projet) : Windows bloque le fichier `.vst3` tant qu'il est chargé, et la compilation échouerait avec une erreur du type *« impossible d'ouvrir le fichier… en écriture »* (LNK1104).

---

## Étape 6 — MEOW CHANNEL (v2 façon console SSL) ✅

### Ce qui a été ajouté (2026-12-08)
- **Design hardware SSL** (`Source/SslUi.h`) : façade en métal brossé anthracite, bandeaux blancs SSL, potards colorés SSL avec jupe métallique et graduations (Indigo, Bleu SSL 12, Violet, Prune, Rose SSL + Gris métal pour les filtres), vis de rack.
- **5 bandes d'EQ** (chacune avec **Fréquence** + **Gain de -12 à +12 dB**) :
  - **LOW** *(Low Shelf)* : `30 – 350 Hz` (Indigo)
  - **LO-MID** *(Bell)* : `120 – 1200 Hz` (Bleu acier)
  - **MID** *(Bell)* : `300 – 3000 Hz` (Violet)
  - **HI-MID** *(Bell)* : `1k – 8k Hz` (Prune)
  - **HIGH** *(High Shelf)* : `3k – 18k Hz` (Rose SSL)
- **Filtres conservés** : Coupe-bas (HPF) et Coupe-haut (LPF) avec pente `12 / 24 / 36 / 48 dB/oct`.
- **Fader Master vertical SSL** : `-60 dB (-∞)` à `+12 dB` avec `0 dB` placé aux 3/4 comme sur une vraie console, accompagné d'un **VU-mètre LED stéréo** (vert / jaune / rouge + pic maintenu).
- **Bouton lumineux `EQ IN`** : bypass doux (fondu 15 ms sans clic) façon Violet EQ.
- **Écran de courbe de réponse EQ** en haut du plugin : affiche en temps réel la courbe exacte combinant les coupes et les 5 bandes, avec les 5 pastilles colorées.

> [!TIP]
> **Double-clique** sur n'importe quel potard (ou sur le fader Master) pour le remettre instantanément à sa valeur par défaut (`0.0 dB` pour les gains et le Master).

### Prochaines pistes possibles
- Rendre les pastilles de la courbe **déplaçables à la souris** (drag & drop sur l'écran EQ).
- Ajouter une **saturation analogique / drive** façon préampli SSL.

---

## Étape 7 — MEOW CHANNEL v3 (Q + Compresseur) & Nouveau plugin MEOW SPECTRUM ✅

### 1. Nouveautés dans MEOW CHANNEL v3
- **Réglage `Q`** (`0.30` à `10.0`) ajouté sur les **5 points d'EQ** (reflet immédiat sur la courbe en haut).
- **Compresseur VCA stéréo-lié post-EQ** (avant le fader Master) :
  - `THRESHOLD` (-60 à 0 dB), `RATIO` (`1:1` jusqu'à `∞:1` limiteur), `ATTACK` (0,1 à 100 ms), `RELEASE` (10 à 1200 ms), `MAKEUP` (0 à +24 dB).
  - **VU-mètre Gain Reduction (GR)** à 14 LEDs + affichage numérique `-X.X dB`.
  - Bouton lumineux **`COMP IN`** en haut à droite (bypass doux 15 ms sans clic).
- Déjà compilé en Release et mis à jour automatiquement dans FL Studio via la jonction.

### 2. Nouveau plugin : **MEOW SPECTRUM** (`C:\Users\brazi\Documents\vstmoijuce\MeowSpectrum\`)
- Analyseur de spectre **FFT 4096 points** 100 % transparent (à placer juste après MEOW CHANNEL sur le Mixer).
- Modes `Stereo (L+R)`, `Left / Right`, `Mid / Side` · Pente `0 / +3 / +4.5 dB/oct` · Vitesse `Fast / Medium / Slow` · `PEAK` (hold), `FREEZE`, `CLEAR`.
- Survol à la souris : affiche la **fréquence exacte**, la **note musicale** (ex. `A4`) et le **niveau en dB**. Fenêtre redimensionnable.
- **Installation dans FL Studio** : clic droit sur `MeowSpectrum\installer_lien_vst3.bat` → *Exécuter en tant qu'administrateur*, puis dans FL Studio **Options → Manage plugins → Find installed plugins**.

---

## Étape 8 — MEOW CHANNEL v4 (Switch Linear Phase & Refonte UI) ✅

- **Switch mécanique `ZERO LAT ↔ LIN PHASE`** (en haut à droite) :
  - **`ZERO LAT`** *(LED Cyan)* : filtres IIR à phase minimale (0 ms de latence, zéro pré-écho).
  - **`LIN PHASE`** *(LED Violette)* : filtre FIR symétrique 4096 taps par convolution FFT (**0° de déphasage partout** ! Latence exacte de 2048 échantillons compensée automatiquement par FL Studio).
  - Animation à ressort mécanique + micro-enfoncement au clic pour un vrai feeling de switch matériel.
- **Courbe de phase temps réel** superposée en pointillés sur l'écran OLED (activable/masquable via le bouton `PHASE` dans l'écran) : elle s'aplatit instantanément à 0° quand tu bascules en `LIN PHASE`.
- **Refonte complète du design (`1180×660`)** : potards SSL 6 couches avec anneau lumineux, hiérarchie visuelle (`GAIN` grand bipolaire, `FREQ` moyen, `Q` en trim-pot titane compact), valeurs numériques épurées sans cadres, fader Master 3D et verre OLED avec reflet discret.

---

## Étape 9 — MEOW CHANNEL v5 (EQ Interactif, Formes par point, Compresseur Multi-Styles) ✅

1. **Fader Master fluide et calibré au pixel près** : plus aucun décalage entre le curseur et la souris (`getSliderThumbRadius` = 22 + `minSliderPos`/`maxSliderPos` + glissement relatif sans saut au clic).
2. **Points d'EQ interactifs directement sur l'écran OLED** :
   - **Glisser** = Fréquence + Gain · **Molette** = Q · **Double-clic** = retour à 0 dB · **Clic droit** = changer la forme du filtre.
3. **6 formes de filtre sur chaque bande** : `Bell`, `Low Shelf`, `High Shelf`, `Low Cut`, `High Cut`, `Notch` (compatibles Zero Latency et Linear Phase).
4. **Fréquences 100 % libres** (`20 Hz – 20 kHz`) sur les 5 points `BAND 1` à `BAND 5`.
5. **Boutons poussoirs mécaniques `HardwarePushButton`** pour `EQ IN` et `COMP IN` : enfoncement physique, rebond à ressort et flash lumineux au clic.
6. **6 caractères Compresseur façon FabFilter Pro-C** (`STYLE`) : `Clean`, `Classic`, `Opto`, `Punch`, `Mastering`, `Pumping`.
