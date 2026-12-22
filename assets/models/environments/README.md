# Modular Environment Kit

This folder is reserved for reusable PS1 / PSX environment modules. The current playable Kajalvan scene still uses a few Godot primitives for its ground, path, tree trunks and gate frame.

## Generate the starter kit

From the repository root, run:

```bash
blender --background --python tools/asset-build/build_environment_kit.py
```

The script creates editable Blender sources in `source/` and Godot-ready GLB exports in `exports/`.

## Included starter modules

- Domestic wall panel
- Floor tile
- Civic corridor wall
- Arch module
- Column module
- Stair segment
- Bridge segment
- Cliff block
- Retaining wall
- Office counter
- Gate frame
- Crypt tomb

These are modular greybox-to-art-direction starter meshes. They establish consistent scale and snap-friendly geometry, but they are not finished chapter environments. Recolour, texture, break up and combine them per location.
