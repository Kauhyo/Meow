---
name: juce-meow-build
description: >-
  Build, configure, and package JUCE audio plugins in the MEOW suite on Windows
  (Projucer + Visual Studio 2026 MSBuild + FL Studio VST3 + Pro Tools AAX prep).
  Use this skill whenever creating a new MEOW plugin project, editing .jucer files,
  compiling VST3/Standalone targets, or updating the Windows VST3 installer script.
---

# MEOW Suite JUCE Build & Packaging Runbook

## 1. Chemins d'environnement (PC principal Windows)
- **JUCE 9.0.7 (à utiliser)** : `C:\Users\brazi\Documents\JUCE 2\JUCE\` (ignorer l'ancien dossier 9.0.6)
- **Projucer** : `C:\Users\brazi\Documents\JUCE 2\JUCE\Projucer.exe`
- **MSBuild (VS 2026 Community v18)** : `C:\Program Files\Microsoft Visual Studio\18\Community\MSBuild\Current\Bin\amd64\MSBuild.exe`
- **Racine de la suite** : `C:\Users\brazi\Documents\vstmoijuce\`
- **Bibliothèque partagée** : `C:\Users\brazi\Documents\vstmoijuce\MeowShared\`
- **Dossier VST3 scanné par FL Studio** : `C:\Program Files\Common Files\VST3\` (obligatoire : FL Studio ignore les chemins personnalisés pour le VST3)
- **Installateur 1-clic de la suite** : `C:\Users\brazi\Documents\vstmoijuce\installer_suite_meow_vst3.bat`

## 2. Registre des Plugins & `pluginCode` uniques (4 caractères)
Toujours utiliser `pluginManufacturer="MEOW"` et `pluginManufacturerCode="Meow"` pour être prêt pour VST3 et Pro Tools AAX.

| Dossier | `pluginName` | `pluginCode` | Statut |
| :--- | :--- | :--- | :--- |
| `MeowEq` | `MEOW EQ` | `Meq1` | Actif |
| `MeowComp` | `MEOW COMP` | `Mcp1` | Actif |
| `MeowSpectrum` | `MEOW SPECTRUM` | `Mspc` | Actif |
| `MeowLimiter` | `MEOW LIMITER` | `Mlm1` | Actif |
| `MeowClipper` | `MEOW CLIPPER` | `Mcl1` | Actif |
| `MeowDeEsser` | `MEOW DE-ESSER` | `Mds1` | Actif |
| `MeowGate` | `MEOW GATE` | `Mgt1` | Actif |
| `MeowLoudness` | `MEOW LOUDNESS METER` | `Mld1` | Actif |
| `MeowOtt` | `MEOW OTT` | `Mot1` | Test (2-knob OTT) |
| *(Futurs plugins)* | `MEOW REVERB`, `MEOW DELAY`, `MEOW DRIVE`, `MEOW TRANSIENT`, `MEOW WIDTH`… | `Mrv1`, `Mdl1`, `Mdr1`, `Mtr1`, `Mwd1`… | Réservés |

*(Ne jamais réutiliser un `pluginCode` existant, sinon FL Studio / Pro Tools écrasera l'autre plugin dans son registre.)*

## 3. Règles `.jucer` obligatoires
1. **Ne jamais mettre `headerPath` dans la balise `<JUCERPROJECT>`** : uniquement dans `<CONFIGURATION>` :
   ```xml
   headerPath="../../MeowShared&#10;../../../MeowShared"
   ```
2. Référencer les fichiers partagés dans `<GROUP name="Source">` :
   - `../MeowShared/MeowUi.h`
   - `../MeowShared/MeowPresetManager.h`
3. Pour préparer **Pro Tools (AAX)** :
   - Toujours supporter Mono et Stéréo dans `isBusesLayoutSupported` (`mono` + `stereo`, entrée == sortie).
   - Dès que le Avid AAX SDK sera installé, ajouter `buildAAX` à `pluginFormats` dans le `.jucer`.

## 4. Procédure de compilation (TOUJOURS séquentielle, VST3 uniquement par défaut)
Par défaut, on se concentre **uniquement sur les VST3** (ne pas passer `-IncludeStandalone` ni compiler d'AU sauf demande explicite). Utiliser le script dédié [build-meow.ps1](./scripts/build-meow.ps1) :

```powershell
# Compiler un seul plugin (VST3 Release x64)
powershell -ExecutionPolicy Bypass -File "C:\Users\brazi\.gemini\config\skills\juce-meow-build\scripts\build-meow.ps1" -Plugins MeowEq

# Resaver avec Projucer + compiler toute la suite (VST3)
powershell -ExecutionPolicy Bypass -File "C:\Users\brazi\.gemini\config\skills\juce-meow-build\scripts\build-meow.ps1" -Plugins MeowEq,MeowComp,MeowSpectrum -Resave

# Compiler aussi le Standalone .exe (ex. pour capture visuelle QA)
powershell -ExecutionPolicy Bypass -File "C:\Users\brazi\.gemini\config\skills\juce-meow-build\scripts\build-meow.ps1" -Plugins MeowEq -IncludeStandalone

# Compiler uniquement les AAX (Pro Tools 64-bit, SDK AAX inclus dans JUCE 9)
powershell -ExecutionPolicy Bypass -File "C:\Users\brazi\.gemini\config\skills\juce-meow-build\scripts\build-meow.ps1" -Plugins MeowEq,MeowComp -IncludeAAX -SkipVST3
```

### Pourquoi ces règles strictes ?
- **Toujours lancer `Projucer.exe --resave` avec `Start-Process -Wait`** : c'est une app GUI Windows qui se détache immédiatement sans `-Wait`.
- **Ne JAMAIS lancer plusieurs `MSBuild.exe` en parallèle** : cela provoque `error C1090` (saturation du serveur `mspdbsrv.exe`) et multiplie les linkers LTCG en RAM.
- **Compiler `<Nom>_SharedCode.vcxproj` puis `<Nom>_VST3.vcxproj` avec `/m:4`** : rapide et 100 % fiable.

## 5. Règles critiques pour les scripts `.bat` Windows
Si tu crées ou modifies `installer_suite_meow_vst3.bat` :
- **TOUJOURS écrire en fins de ligne Windows `CRLF` (`\r\n`) et encodage ASCII** (via `[System.IO.File]::WriteAllText(..., [System.Text.Encoding]::ASCII)`).
- **NE JAMAIS utiliser `call :label` / `goto :eof`** dans un `.bat` généré (très fragile avec l'encodage/fins de ligne sous `cmd.exe`). Mettre les blocs `mklink /J` directement en ligne + une vérification finale `[OK]` / `[ERREUR]` de chaque `.vst3` dans `C:\Program Files\Common Files\VST3\`.

## 6. Validation après build
Vérifier pour chaque plugin compilé :
1. `<Dossier>\Builds\VisualStudio2026\x64\Release\VST3\<Nom>.vst3\Contents\x86_64-win\<Nom>.vst3` existe et est récent.
2. `<Dossier>\Builds\VisualStudio2026\x64\Release\VST3\<Nom>.vst3\Contents\Resources\moduleinfo.json` existe et contient le bon `Name` et `Vendor: MEOW`.
3. La jonction existe dans `C:\Program Files\Common Files\VST3\<Nom>.vst3`.
