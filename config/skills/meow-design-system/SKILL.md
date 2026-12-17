---
name: meow-design-system
description: >-
  Official visual design system and UX guidelines for the MEOW audio plugin suite
  (MEOW EQ, MEOW COMP, MEOW SPECTRUM, and future plugins). Use this skill whenever
  creating a new MEOW plugin UI, modifying an existing plugin's interface, or
  updating MeowShared/MeowUi.h or MeowPresetManager.h.
---

# MEOW Suite Design System (`Pantone Gunpowder × Elektron 3D × FREQ-FX CRT`)

Toute la suite de plugins **MEOW** partage un langage visuel matériel studio cohérent, sobre, professionnel et immédiatement lisible.

## 1. Fichiers partagés (Source de vérité)
- **Bibliothèque UI** : `C:\Users\brazi\Documents\vstmoijuce\MeowShared\MeowUi.h`
- **Système de Presets** : `C:\Users\brazi\Documents\vstmoijuce\MeowShared\MeowPresetManager.h`
- **Règle d'or** : ne jamais dupliquer le LookAndFeel ou les widgets dans un plugin individuel. Toute amélioration matérielle générique doit être ajoutée dans `MeowShared/` pour bénéficier à toute la suite.

## 2. Palette Pantone Gunpowder
- **Châssis principal** : aluminium anodisé noir profond Gunpowder (`#191A1D` → `#131417` → `#0D0E10`) avec micro-grain subtil (`MeowDraw::generateGunpowderChassis`).
- **Panneaux CNC en retrait** : `#0A0B0D` (`MeowDraw::drawRecessedPanel`) avec ombre interne supérieure et filet lumineux bas.
- **Écran central CRT/OLED** : noir d'encre `#040406` (`MeowDraw::drawCrtFrame` + `MeowDraw::drawCrtOverlay`), scanlines très fines (`alpha 0.13`), vignettage léger.
- **Accents maîtrisés** (jamais criards ni fluos) :
  - Rouge studio LED : `#E82838` (`MeowTheme::crimson`) — état actif, courbes/GR principales, LEDs allumées.
  - Ambre chaud : `#F59A2E` (`MeowTheme::amber`) — mode Linear Phase, courbe de phase, seuil, repères secondaires.
  - Ivoire/Pêche CRT : `#F3ECE6` (`MeowTheme::peachWhite`) — tracé net principal et textes HUD actifs.
  - Sérigraphie mate : `#E6E8EE` (titres), `#9FA4B0` (labels), `#636773` (secondaire).

## 3. Règles strictes de mise en page (Zéro confusion)
1. **Pas de colonne gauche encombrée** : ne pas empiler de mini-scopes ou de matrices de boutons sur la gauche.
2. **Barre supérieure claire (`36–40 px`)** :
   - À gauche : **`MeowPresetBar`** (`< [ Preset ▾ ] > SAVE`) + bouton 3D **`ACTIVE`**.
   - À droite : boutons 3D de modes/vues aux **noms 100 % explicites** en anglais clair (ex. `LINEAR PHASE`, `PHASE CURVE`, `ANALYZER`, `SC FILTER`, `PEAK HOLD` — jamais d'abréviations cryptiques comme `LIN PH` ou `RTA`).
3. **Zone haute panoramique** : grand écran CRT interactif occupant ~80 % de la largeur + panneau dédié à droite (roue `HeroWheel` 3D principale + `MeowEdgeMeter` fin sur le bord droit).
4. **Zone basse modulaire** : sections encastrées CNC titrées en style Elektron (`MeowDraw::drawSectionHeader` → `── SECTION ──`), colonnes espacées généreusement, jamais de texte tronqué ou qui chevauche un potard.
5. **Barre de pied signature (`38 px`, `MeowDraw::drawCenteredFooter`)** :
   - Gauche : statut technique discret monospace (ex. `ZERO LATENCY · 0 SMP`).
   - **Centre bas** : **nom du plugin gravé au milieu** (`MEOW EQ`, `MEOW COMP`, `MEOW SPECTRUM`...).
   - Droite : les **3 voyants lumineux signature** (bleu glacé `#C6E2FF`, rose `#FFC5D0`, rouge `#E82838`).

## 4. Règles 3D & Composants obligatoires
- **Potards 3D (`MeowLookAndFeel::drawRotarySlider`)** :
  - Style `0` : potard Elektron 3D sculpté (jupe conique en perspective, ombre 5 couches, biseau spéculaire, face concave, micro-graduations gravées, marqueur blanc).
  - Style `1` (`HeroWheel`) : roue métallique principale moletée 36 crans (pour `OUTPUT`, `THRESHOLD`, `MIX` principal…).
  - Style `2` : trim-pot compact 3D (pour `Q`, `SC HPF`, paramètres secondaires).
  - **Valeurs numériques sans cadre** : surcharger `drawLabel(Graphics&, Label&)` dans `MeowLookAndFeel` pour ne dessiner aucun rectangle autour des valeurs sous les potards.
  - **Encodage MSVC** : utiliser des séparateurs purement ASCII (`|`, `-`) dans les chaînes C++ au lieu de `·` (évite tout artefact `Â·` sous MSVC sans `/utf-8`).
- **Boutons 3D (`MeowPushButton`)** :
  - Toujours avec tranche physique visible (~3,5 px) qui s'enfonce au clic + lentille LED 3D (`MeowDraw::drawLed3D`).
  - Utiliser `Style::PowerPill3D` pour chaque bouton ON/OFF individuel (bandes EQ, filtres Low/High Cut, modules activables).
- **Comportements par défaut propres** :
  - Filtres correctifs optionnels (`Low Cut`, `High Cut`, `SC Filter`) **désactivés (`false`) à l'ouverture** du plugin.
  - Double-clic sur tout potard = retour valeur par défaut ; molette supportée ; points interactifs sur écran avec clic droit contextuel.
- **Presets obligatoires** : tout plugin traitant l'audio doit intégrer `MeowPresetManager` + `MeowPresetBar` + `MeowPresetBrowserOverlay` avec des presets `FACTORY` musicaux et sauvegarde `.xml` réelle dans `Documents\MEOW Audio\Presets\<NomPlugin>\`.

## 5. Variante validée : Overlay Haute Lisibilité « Arturia FX Clarity » (opt-in)
Validée sur **MEOW COMP v4** (`2026-12-17`) et archivée dans `vstmoijuce/_Sauvegardes/Meow_ArturiaFX_Overlay_2026-12-17/` (prête à être déployée sur demande via `MeowShared/MeowUi.h`) :
- Activer `meowLaf.setArturiaStyle (true)` sur le `MeowLookAndFeel` du plugin : pilules de valeurs encastrées (`readoutBg`), labels `11–12 px` bold (`drawArturiaKnobLabel`), arcs de course `3.2–3.8 px`, graduations et corps de potards haute visibilité.
- Utiliser `MeowDraw::drawArturiaChassis`, `MeowDraw::drawTopBarBackdrop`, `MeowDraw::drawModuleCard (g, bounds, title, subtitle, accentRole)`, `MeowSegmentedSwitch` et `MeowCharacterTileGrid`.

## 6. Checklist avant livraison
- [ ] Fond Pantone Gunpowder profond (pas de gris clair délavé).
- [ ] Aucun texte tronqué, aucun chevauchement de labels, alignement symétrique.
- [ ] Tous les boutons ont des noms immédiatement compréhensibles.
- [ ] Nom du plugin centré en bas au milieu.
- [ ] Presets Factory + sauvegarde User fonctionnels.
- [ ] Vérification visuelle effectuée via le skill `meow-visual-qa` si un Standalone est compilé.
