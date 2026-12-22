# Asset integration audit

**Document:** WH-AS-AUDIT-001  
**Updated:** 2026-12-22  
**Purpose:** Record what is actually in the repository, what is integrated into the playable prototype, and what still needs work.

## Current inventory

| Area | Present in repository | Current state |
|---|---:|---|
| Named character sources | 16 Blender files | Editable source files exist |
| Named character exports | 16 GLB files | Existing GLBs contain armatures/animation data but no mesh primitives |
| Shared NPC source bases | 4 Blender files | Editable source files exist |
| Shared NPC exports | 4 GLB files | Verify/re-export with the same mesh+armature pipeline |
| Interactive/mechanism sources | 34 Blender files | Source assets present |
| Interactive/mechanism exports | 34 GLB files | Sampled GLBs contain visible mesh primitives |
| Shared prop sources | 55 Blender files | Source assets present |
| Shared prop exports | 55 GLB files | Sampled GLBs contain visible mesh primitives |
| Environment model kit | 12-module starter environment kit generator committed; generated exports appear after running Blender | Kajalvan prototype currently combines Godot primitives and selected prop GLBs |

The exact inventory should be refreshed from the repository tree when new assets are added.

## Important character export defect

The current `CH-001` through `CH-016` character GLBs were inspected at the glTF JSON level. Each of the 16 contains 18 nodes, one skin and one animation, but **zero mesh primitives**. They therefore cannot render a visible character in Godot.

The cause was identified in the original Blender batch scripts: the GLB exporter selected the armature object only. The corresponding editable `.blend` source files are present.

### Repair

From the repository root, with Blender installed, run:

```bash
blender --background --python tools/asset-build/reexport_characters.py
```

This re-exports every `assets/models/characters/source/*.blend` file while selecting the mesh and its armature together. The two original character builder scripts were also updated to refuse skeleton-only character exports.

After export, inspect a character GLB in Godot or Blender and confirm that:
- it contains at least one mesh primitive;
- it contains a skin bound to the expected armature;
- the idle/walk animation tracks import;
- the model is visible at the expected 1.6–1.8 metre scale.

The player scene currently uses a simple procedural fallback body if the imported Dev GLB still has no visible mesh. That fallback is only for controller testing, not final character art.

## Environment kit generation

A Blender generator now exists at `tools/asset-build/build_environment_kit.py`. It creates 12 modular environment assets (walls, floor, arch, column, stairs, bridge, cliff, retaining wall, counter, gate frame and tomb) in the environment source/export folders. The generator has been committed but was not executed in the current environment because Blender is unavailable.

## Current playable integration

`scenes/Boot.tscn` now starts `scenes/KajalvanPrototype.tscn`.

The Kajalvan prototype uses:
- the RockCluster, DeadBranches, Roots and SmallDebris prop exports;
- the MovingBanner and GateLatch mechanism exports;
- a wind-swaying banner that can be inspected;
- a gate latch that unlocks after the banner observation is recorded;
- a sliding gate driven by the puzzle-completion signal;
- Virgil as an interactable NPC with the opening INF-01-S01 dialogue excerpt;
- a pausable dialogue panel, Player scene, follow camera and contextual interaction prompt.

The terrain, ground, path, tree trunks and gate frame are currently built from simple Godot primitives. This is an intentional greybox/prototype stage, not a finished environment art pass.

## Validation status

Repository inspection and GLB structure checks were performed. The Godot editor/runtime and Blender executable were not available in the working environment during this audit. Therefore no claim is made that the project has been opened, imported or playtested in Godot, nor that the Blender repair script has been executed here.

Before calling this a validated build:
1. Run the character re-export command above.
2. Open the project in the target Godot 4.8 editor.
3. Fix any import/parser warnings.
4. Test Virgil dialogue, banner observation, latch activation, gate opening and save/reload.
5. Check camera collision, movement, mouse capture and input remapping.
