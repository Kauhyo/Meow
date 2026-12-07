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

1. ✅ La version **Release** est déjà compilée (plus rapide que Debug, idéale dans FL). Pour la recompiler plus tard : dans Visual Studio, choisis **Release** au lieu de Debug → **Générer → Générer la solution** (Ctrl+Maj+B).
2. Dans FL Studio : **Options → Manage plugins** → **Plugin search paths** → ajoute le dossier :
   `C:\Users\brazi\Documents\vstmoijuce\cettefoiscestlabonne\Builds\VisualStudio2026\x64\Release\VST3`
3. Clique **Find installed plugins** (scan), puis coche **MEOW** dans la liste (étoile ⭐ = favori).
4. Sur une piste du **Mixer** → un slot vide → **MEOW**.

> [!WARNING]
> **Avant de recompiler, ferme FL Studio** (ou retire le plugin du projet) : Windows bloque le fichier `.vst3` tant qu'il est chargé, et la compilation échouerait avec une erreur du type *« impossible d'ouvrir le fichier… en écriture »* (LNK1104).

---

## Étapes suivantes possibles
- **Étape 6** : interface plus jolie (LookAndFeel personnalisé, boutons dessinés à la main).
- **Étape 7** : afficher la **courbe de réponse** du filtre dans l'interface.
- **Étape 8** : ajouter des bandes d'EQ « en cloche » (peak) → un vrai égaliseur.
