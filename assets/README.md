
# The Weight of Heaven — Asset Library

This directory contains the project's 3D asset procurement plan and the organised home for acquired, created and exported game assets.

Start here:

1. [Asset Integration Audit](ASSET_AUDIT.md) — which models have visible geometry, what is wired into the prototype, and what remains unverified.

1. [Procurement Plan](procurement.md) — the full model, environment, prop and interaction shopping list.
2. Use the stable asset IDs in that document when naming files and recording sources.
3. Do not mark an item as acquired until it has been imported and tested in Godot.

## Planned directory structure

```text
assets/
├── README.md
├── procurement.md
├── models/
│   ├── characters/
│   │   ├── source/
│   │   └── exports/
│   ├── environments/
│   │   ├── source/
│   │   └── exports/
│   ├── props/
│   │   ├── source/
│   │   └── exports/
│   └── mechanisms/
│       ├── source/
│       └── exports/
├── animations/
│   ├── source/
│   └── exports/
├── materials/
├── textures/
├── references/
└── licenses/
```

The directory layout is a production convention. Create folders as the first assets are added; empty folders do not need to be committed in advance.

## Naming convention

Every production asset should use its procurement ID first, followed by a short descriptive name and optional variant:

- `CH-001_Dev.blend`
- `CH-001_Dev.glb`
- `ENV-01_DomesticRoom_Wall_A.blend`
- `ENV-01_DomesticRoom_Wall_A.glb`
- `INT-003_GateLatch_Handle_A.blend`
- `INT-003_GateLatch_Handle_A.glb`
- `PRP-001_RepairedCup.blend`

Keep the procurement ID stable even if the displayed name or implementation changes. Never use vague names such as final_model_2 or new_asset_latest.

## Source and export rules

- Keep editable Blender source files in the relevant source directory.
- Put tested runtime exports in the matching exports directory.
- Prefer GLB / glTF 2.0 for Godot imports.
- Keep textures editable and clearly linked to their material.
- Avoid embedding duplicate copies of the same texture in several unrelated model folders.
- Keep a record of the original creator, source URL, purchase date and licence in the procurement tracker.
- Store licence files and receipts in licenses when redistribution terms permit.
- Use Git LFS for large binary source models, textures and audio where appropriate.

## Asset acceptance

An asset is production-ready only when:

- It matches the PS1 / PSX-inspired visual baseline.
- Scale, pivot, UVs and materials have been checked.
- The exported model imports correctly into the current Godot project.
- Rigging and animation have been checked for characters.
- Collision and interaction points work where needed.
- The licence permits the intended use.
- Its procurement ID and file path are recorded in procurement.md.

A downloaded file sitting in a folder is not yet an integrated game asset.

## Visual consistency

Do not mix unrelated marketplace styles. Before acquiring a large pack, test one representative model beside the current Dev model, a character base, one architecture module and one prop. If their proportions, texture treatment and silhouette language do not work together, do not buy the entire pack.

The procurement plan is the source of truth for what the game needs. This README defines where assets go and how they are named.
