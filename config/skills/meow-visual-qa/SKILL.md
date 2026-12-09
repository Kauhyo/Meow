---
name: meow-visual-qa
description: >-
  Launch a MEOW plugin's Standalone executable on Windows, capture a pixel-accurate
  PNG screenshot of its UI, close it cleanly, and visually inspect the screenshot
  for layout, contrast, 3D depth, typography, and alignment defects before delivery.
  Use this skill after major UI refactors or when building a new MEOW plugin UI.
---

# MEOW Visual QA (Capture & Inspection visuelle automatique)

Ce skill permet à l'agent de **voir réellement le rendu final de ses interfaces JUCE** avant de livrer un plugin à l'utilisateur, afin d'éliminer les chevauchements de textes, les mauvais contrastes, les boutons trop plats ou les défauts d'alignement.

## 1. Prérequis
Le plugin doit avoir son exécutable Standalone compilé en Release x64 :
- `C:\Users\brazi\Documents\vstmoijuce\<Plugin>\Builds\VisualStudio2026\x64\Release\Standalone Plugin\<Plugin>.exe`

S'il n'est pas à jour, compiler le Standalone via le skill `juce-meow-build` :
```powershell
powershell -ExecutionPolicy Bypass -File "C:\Users\brazi\.gemini\config\skills\juce-meow-build\scripts\build-meow.ps1" -Plugins MeowEq -IncludeStandalone
```

## 2. Capturer la fenêtre du plugin
Exécuter le script dédié [capture-plugin.ps1](./scripts/capture-plugin.ps1) (en écrivant la capture dans le dossier `scratch/` de la conversation courante) :

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Users\brazi\.gemini\config\skills\meow-visual-qa\scripts\capture-plugin.ps1" `
  -ExePath "C:\Users\brazi\Documents\vstmoijuce\MeowEq\Builds\VisualStudio2026\x64\Release\Standalone Plugin\MeowEq.exe" `
  -OutputPath "<artifactDir>\scratch\meow_eq_qa.png"
```

Le script :
1. Lance le `.exe` Standalone.
2. Attend que la fenêtre JUCE soit complètement affichée (+ 700 ms pour le premier rendu des courbes et écrans CRT).
3. Capture la fenêtre exacte en PNG via `PrintWindow (PW_RENDERFULLCONTENT)`.
4. Referme proprement le plugin.

## 3. Inspecter visuellement la capture
Ouvrir immédiatement la capture générée avec l'outil `read_file` et vérifier rigoureusement cette grille :

1. **Palette & Contraste** : le fond est bien Pantone Gunpowder profond (pas gris délavé), les panneaux CNC en retrait se détachent proprement, et l'écran CRT reste noir d'encre lisible.
2. **Relief 3D** : les potards ont une vraie profondeur (ombres portées douces, reflets spéculaires nets) et les boutons poussoirs montrent clairement leur tranche 3D + lentilles LED.
3. **Lisibilité & Alignement** :
   - Aucun texte tronqué (`...`) ni superposé à un potard ou une bordure.
   - Tous les labels de potards sont parfaitement centrés et alignés horizontalement/verticalement.
   - Les boutons ont des noms clairs et compréhensibles.
4. **Identité de la suite** :
   - Barre supérieure épurée (Presets + Active à gauche, options claires à droite).
   - Nom du plugin centré en bas au milieu + 3 voyants signature à droite.
   - État initial cohérent (ex. Low Cut / High Cut OFF à l'ouverture sur MEOW EQ).

## 4. Corriger & re-vérifier
Si un défaut visuel est détecté : corriger le C++, recompiler, recapturer et relire l'image jusqu'à obtenir un rendu irréprochable de qualité commerciale.
