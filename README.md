# The Weight of Heaven

A third-person narrative adventure inspired by Dante's *Divine Comedy*, set in the fictional country of Avarta. The production target is a compact, approximately five-hour journey through Inferno, Purgatorio and Paradiso, with a PS1 / PSX-inspired 3D art direction.

## Current project status

This repository contains the narrative and production documentation, a Godot 4.8 prototype project, source Blender assets, GLB exports and the first playable Kajalvan interaction prototype.

The main scene is `scenes/KajalvanPrototype.tscn`. `scenes/Boot.tscn` remains available as an optional wrapper scene.

This is an early playable prototype, not a complete game build. The main chapter environments, dialogue implementation, full animation coverage, audio, save/load playtesting and remaining 61-scene sequence implementation are still in production.

## Open the project

1. Install Godot 4.8.
2. Clone this repository.
3. Open the repository folder in Godot using the project manager.
4. Let Godot import the GLB assets, then run the project.

The project uses the GL Compatibility renderer for the current retro-oriented prototype. The target desktop platforms are Windows, macOS and Linux.

## Prototype controls

| Control | Action |
|---|---|
| W / A / S / D or arrow keys | Move |
| Mouse | Rotate camera |
| Shift | Sprint |
| Space | Jump |
| Ctrl | Crouch |
| E | Interact / inspect / operate |
| Esc | Release or recapture mouse |
| Q | Drop carried object |
| Z / X | Rotate carried object |

The Kajalvan tutorial currently asks the player to meet Virgil, inspect the moving banner, then operate the gate latch. The banner is animated by a simple wind sway. This records the observation and unlocks the latch interaction. The dialogue panel pauses exploration while a conversation is open and advances with E or Enter.

## Assets

- [Asset library](assets/README.md)
- [Procurement plan](assets/procurement.md)
- [Asset integration audit](assets/ASSET_AUDIT.md)

Editable models are stored under `assets/models/**/source`; runtime GLB exports are under `assets/models/**/exports`.

### Repairing the character exports

The currently committed character GLBs were found to contain skeleton and animation data without visible mesh geometry. The editable Blender source files are present. With Blender installed, run this from the repository root:

```bash
blender --background --python tools/asset-build/reexport_characters.py
```

Then reopen Godot and let it reimport the corrected GLBs. See the asset audit for the exact issue and acceptance checks.

### Generating the environment starter kit

The modular environment kit is generated separately:

```bash
blender --background --python tools/asset-build/build_environment_kit.py
```

This creates 12 editable source modules and GLB exports under `assets/models/environments/`. These are starter modules, not completed chapter environments.

### Rebuilding the model library

These commands overwrite matching asset IDs. Run them only when you intentionally want to regenerate those assets:

```bash
blender --background --python-exit-code 1 --python tools/asset-build/build_ps1_assets.py
blender --background --python-exit-code 1 --python tools/asset-build/build_chars_batch2.py
blender --background --python-exit-code 1 --python tools/asset-build/build_objs_batch1.py
blender --background --python-exit-code 1 --python tools/asset-build/build_objs_batch2.py
blender --background --python-exit-code 1 --python tools/asset-build/build_shared_props.py
```

The builders resolve paths relative to the repository and write editable sources and runtime exports into the matching `assets/models/` folders. The character re-export command above repairs the current skeleton-only GLBs; it does not redesign the models.

## Documentation

- [Software Requirements Specification](docs/01-SRS.md)
- [Design Bible](docs/02-DESIGN-BIBLE.md)
- [Narrative Bible](docs/03-NARRATIVE.md)
- [Level Design](docs/04-LEVEL-DESIGN.md)
- [Character Sketches](docs/05-CHARACTER-SKETCHES.md)
- [Screenplay](docs/06-SCREENPLAY.md)
- [Historical Reference Register](docs/07-HISTORICAL-REFERENCE-REGISTER.md)

## Validation note

The repository has been statically inspected, including the GLB container metadata and scene/script wiring. A Godot runtime/editor and Blender executable were not available in the development environment used for the latest changes, so the project has not yet been launched or playtested there. Please run the Godot editor import after pulling these changes and report any parser/import errors.
