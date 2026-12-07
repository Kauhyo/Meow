# 🎛️ Créer un VST avec JUCE + Visual Studio (parcours débutant)

## Ton environnement (détecté automatiquement)

| Élément | Emplacement | Statut |
|---|---|---|
| Visual Studio 2026 Community (v18) | `C:\Program Files\Microsoft Visual Studio\18\Community` | ✅ Charge de travail C++ desktop installée |
| JUCE **9.0.7** (le plus récent) | `C:\Users\brazi\Documents\JUCE 2\JUCE` | ✅ À utiliser |
| JUCE 9.0.6 (ancien) | `C:\Users\brazi\Documents\juce-9.0.6-windows\JUCE` | ⚠️ Doublon, à ignorer (ou supprimer plus tard) |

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

## Étapes suivantes (après validation de l'étape 3)

- **Étape 4** : visite guidée des 4 fichiers générés (`PluginProcessor.h/.cpp` = le son, `PluginEditor.h/.cpp` = l'interface) + les bases de C++ dont tu as besoin, ni plus ni moins.
- **Étape 5** : ajouter un bouton rotatif de **volume (gain)** — ton premier vrai code audio.
- **Étape 6** : rendre les paramètres automatisables dans le DAW (`AudioProcessorValueTreeState`).
- **Étape 7** : construire **ton** plugin (effet ou synthé), le tester dans ton DAW, compiler en **Release**.
