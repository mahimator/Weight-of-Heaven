# NEMOTRON ASSET GUIDE: THE WEIGHT OF HEAVEN (2D ISOMETRIC)

Target branch: `2d-try`  
Engine target: Godot 4.x  
View: 2D isometric, 2:1 diamond grid  
Art direction: PS1-era low-poly forms translated into pixel-art-like hand-authored 2D sprites.

## Project status and scope

This branch is an asset-library foundation, not a completed playable game. The inspected repository currently contains production documents and asset procurement documentation, not an existing Godot project. Do not overwrite or assume a project.godot exists. Build the playable 2D project as a separate Godot project or add a clearly isolated `game-2d/` directory.

The 3D procurement plan remains the canonical inventory. This pack translates its reusable asset families into isometric 2D resources. It is a starter production pack: the included vector sheets are original editable artwork and placeholders, not final bespoke portraits for every named character or all 61 screenplay scenes.

## Importing the sheets

All sheets are SVG source images with transparent backgrounds, uniform cell dimensions and no inter-cell padding. Godot 4 imports SVG as textures. Set texture filtering to Nearest for the PSX-inspired look. Do not resize individual frames independently.

| File | Canvas | Grid | Cell size | Use |
|---|---:|---:|---:|---|
| `sprites/characters/CH-001-004_principals.svg` | 384x512 | 4x4 | 96x128 | Character animation/pose placeholders |
| `sprites/characters/CH-005-016_supporting-cast.svg` | 384x512 | 4x4 | 96x128 | Shared cast silhouette variants |
| `sprites/props/PRP-001-016_shared-props.svg` | 512x512 | 4x4 | 128x128 | Books, cup, papers, mechanisms, furniture, evidence props |
| `sprites/effects/VFX-001-016_atmosphere.svg` | 512x512 | 4x4 | 128x128 | Rings, rays, frost, embers and ambient particles |
| `tilesets/ENV-01_domestic-civic.svg` | 640x640 | 4x4 | 160x160 | Prologue, library, corridors and civic interiors |
| `tilesets/ENV-02_forest-ruin.svg` | 640x640 | 4x4 | 160x160 | Kajalvan, Kantar Van and ruin transitions |
| `tilesets/ENV-03_market-industrial.svg` | 640x640 | 4x4 | 160x160 | Rangmahal, Chulha Bazaar and Lohar Maidan |
| `tilesets/ENV-04_fortress-canal.svg` | 640x640 | 4x4 | 160x160 | Rakhkot, Kansar Nala and Bhitar Kot |
| `tilesets/ENV-05_coast-mountain.svg` | 640x640 | 4x4 | 160x160 | Khar Pat and Savan Dungar |
| `tilesets/ENV-06_celestial-ice.svg` | 640x640 | 4x4 | 160x160 | Neel Sar, Taraval and Sukhavan |
| `backgrounds/BG-01_inferno-parallax.svg` | 1600x900 | n/a | n/a | Inferno distant background |
| `backgrounds/BG-02_purgatorio-parallax.svg` | 1600x900 | n/a | n/a | Purgatorio distant background |
| `backgrounds/BG-03_paradiso-parallax.svg` | 1600x900 | n/a | n/a | Paradiso distant background |

## Grid convention

Use 2:1 isometric diamonds. A ground tile's logical footprint is 160x80 pixels, centred in its 160x160 atlas cell; vertical faces extend below the diamond. Recommended world tile size: 160x80. Keep character feet at the bottom-centre anchor. Sort actors and props by their ground-contact Y coordinate using Y-sort.

## Procurement mapping

- CH-001 to CH-004: principal cast silhouettes. Rebuild each principal as a unique authored design before final production.
- CH-005 to CH-016: supporting cast placeholders, to be differentiated using the Character Sketches.
- ENV-01 through ENV-06: reusable environment families covering domestic/civic, forest/ruin, market/industrial, fortress/canal, coast/mountain and celestial/ice.
- PRP sheet: shared paper, books, cup, furniture, banners, weights, containers, evidence and mechanism props.
- VFX sheet: ambient effects and celestial/elemental effects. These are source motifs, not finished particle systems.
- INT-001 through INT-034: implement interaction logic separately. Use the shared prop sheet as visual placeholders; create dedicated state variants for each puzzle as its scene is built.

## Godot setup

1. Copy `assets/2d/` into the new Godot project's `res://assets/2d/` directory.
2. In Project Settings, set default CanvasItem texture filtering to Nearest.
3. Use TileSetAtlasSource for the six environment sheets. Define atlas regions per 160x160 cell and set the terrain/physics metadata in Godot.
4. For character sheets, use Sprite2D with `hframes = 4` and `vframes = 4` for quick inspection. For production animation, slice each frame into named SpriteFrames animations after replacing placeholder poses with actual sequences.
5. Set Y-sort on the world root and place actor pivots at foot contact.
6. Keep UI at native viewport resolution and separate from world pixel scaling.

## Critical agent instructions

- Read `assets/procurement.md`, `docs/02-DESIGN-BIBLE.md`, `docs/04-LEVEL-DESIGN.md`, `docs/05-CHARACTER-SKETCHES.md` and `docs/06-SCREENPLAY.md` before authoring final scene assets.
- Never invent new canonical characters, locations, political insignia, quotations or historical claims.
- Preserve Avarta as a fictional civilisation, not a one-to-one Gujarat map.
- Do not turn the 2002 memory spaces into playable violence. Represent them through fictionalised evidence, petitions, records, absence and aftermath.
- Use original artwork only. Do not embed marketplace assets, copyrighted game art, real party logos or unlicensed photographs.
- Do not claim assets are final or procurement-complete until each checklist item has a reviewed file and licence record.
- Keep the 3D production pipeline untouched. All 2D work belongs under `assets/2d/` or `game-2d/`.
