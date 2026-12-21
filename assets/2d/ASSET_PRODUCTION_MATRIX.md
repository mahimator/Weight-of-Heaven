# Isometric 2D production matrix

This is the conversion map from the canonical 3D procurement plan to the 2D asset pipeline. It deliberately retains every production family rather than implying that a single tileset replaces all bespoke art.

## Character families

| Procurement IDs | 2D deliverable | Current state |
|---|---|---|
| CH-001 Dev | Unique 8-direction or 4-direction sprite, idle/walk/talk/inspect/carry/push/pull/embrace | Silhouette placeholder only |
| CH-002 Gayatri | Unique sprite, domestic gestures, speaking/listening, final embrace | Silhouette placeholder only |
| CH-003 Virgil | Unique guide sprite, walk/talk/listen/gesture; portrait customisation UI separate | Silhouette placeholder only |
| CH-004 Beatrice | Unique guide sprite, walk/talk/listen/gesture | Silhouette placeholder only |
| CH-005–016 | 12 distinct named supporting character designs | Shared silhouettes only |
| NPC-001–007 | Reusable adult body archetypes, clothing, hair/headwear and crowd silhouettes | Shared silhouette sheet starter |
| Supporting roles in procurement §5.3 | Named variants assembled from the shared bases | Not individually illustrated yet |

## Environment conversion

| Procurement family | Locations covered | 2D treatment |
|---|---|---|
| ENV-01 Domestic interior | Dharaval prologue, Anant Aangan | Interior wall/floor/door/window/furniture atlas plus bespoke room composition |
| ENV-02 Dead wood / forest / ruin | Kajalvan, Kantar Van, transitions | Ground atlas, dead trees, roots, signs, cables and layered silhouettes |
| ENV-03 Civic architecture / corridor | Saankri Pol, Aakhri Deorhi, Nirvar Aangan, Bhitar Kot | Modular walls, arches, doors, stairs, floor diamonds and bespoke office layouts |
| ENV-04 Market / public gathering | Rangmahal, Chulha Bazaar, Khar Pat | Stall, awning, screen, queue, speaker and crowd prop atlases |
| ENV-05 Ration / domestic market | Chulha Bazaar | Bags, vessels, distribution table, food and spill variants |
| ENV-06 Industrial / port / freight | Lohar Maidan, Kansar Nala | Container facades, gantry, chains, pulleys, locks, furnace and counterweights |
| ENV-07 Canal / bridge / waterway | Kansar Nala | Canal-edge tiles, bridges, sluices, platforms and animated water layers |
| ENV-08 Fortress / crypt / tomb | Rakhkot, Rakhkot ke Garbh | Stone wall/floor atlas, gate, tombs, grates, vents and inscription plaques |
| ENV-09 Valley / river / ash / fire | Lohit Ghat, Kantar Van, Rakhpaat | Terrain chunks, river strips, ash ground, embers and safe crossing pieces |
| Remaining environment kits in procurement §6 | Neel Sar, Khar Pat, Savan Dungar, Vasantara, Taraval, Sukhavan, Anant Aangan | Use coast/mountain and celestial/ice starter atlases, then author distinct location kits |

## Interactive asset conversion

The 34 INT entries in procurement §7 become reusable 2D stateful prop families. Each needs visual states (idle, highlighted, active, completed, disabled where applicable), collision/interaction footprint, pivot/origin, and an interaction ID. The art sheet is not a substitute for state variants.

| IDs | Family | 2D implementation |
|---|---|---|
| INT-001–007 | Gate, banner, crossing, inspectables, wind shelter, ration | Sprite states and simple layered animation |
| INT-008–014 | Freight locks, counterweights, furnace/slip feed, sluice, pressure objects, record return, evidence | Modular prop atlases and state overlays |
| INT-015–020 | Archive routing, stamps, incinerator, memory pedestals, letters, ice page | UI-readable prop sprites with close-up inspect panels |
| INT-021–027 | Stones, resting place, weights, orchard route, labels, stream choices, classroom records | Placeable objects and clear top-surface interaction markers |
| INT-028–034 | Water repair, garlands, loom, balance, glass ladder, threshold, nine rings | Dedicated animated sprites and multi-layer scene compositions |

## Location-specific 2D dressing checklist

The location list in procurement §8 remains binding. Each location should receive its own scene dressing sheet and background composition. Shared modules may be reused, but do not reuse a complete room layout with only a palette swap.

- Prologue: fan, book, bookmark, repaired cup, table/chair, window, doorway.
- Kajalvan / Saankri Pol / Aakhri Deorhi / Nirvar Aangan: dead branches, cables, notices, silhouettes, tiled lobby, banner, brass flies, gate, river crossing, library shelves and erased-title book.
- Rangmahal / Chulha Bazaar: posters, screens, speaker rigs, wind shelters, market queues, ration bags, vessels and spill states.
- Lohar Maidan / Kansar Nala: opposing commercial structures, freight locks, counterweights, furnace, slips, canal, rusted bridge, sluice and ledger.
- Rakhkot ke Garbh / Tridhar Ghati: fortress/crypt, tomb inscriptions, evidence fragments, boiling river, balconies, thorn records and ash plain.
- Bhitar Kot: ten visually distinct office trenches, each with its own landmark, palette and readable archive props; plus the western province evidence chamber.
- Neel Sar / Madh Kothar: ice lake, cracked edges, mirror-statue, three brass wings, three reflective faces and missing page.
- Khar Pat: salt flats, tide pools, landing, waiting group, letters, poet space, seven memory stands and coastal horizon.
- Savan Dungar: seven distinct terrace landmarks, shared cliff/path/ledge modules, rest area and sparse vegetation.
- Vasantara: garden, two stream beds, separate interaction points and Gayatri memory staging.
- Taraval: translucent platforms, classroom, schoolyard, repair site, pipework and Venus courtyard.
- Sukhavan: two garlands, loom, constellation, Ancestor staging, balance, glass ladder and three quiet lights.
- Antar Pol / Primum Mobile / Anant Aangan: final threshold, central light, nine independent rings and intimate reunion room.

## Effects, UI and audio

Procurement §10 must be translated into reusable animated 2D layers: wind, dust, brass flies, rain, soot, embers, boiling water, smoke, tar, frost, salt haze, streams, translucent celestial glow and ring emissions. UI includes dialogue portraits, readable evidence inspection, inventory, interaction prompts, accessibility controls and optional CRT treatment. Audio is a separate licensed/original asset stream and is not included in the SVG art sheets.

## Acceptance status

The current commit is an original, editable starter pack. It does not satisfy the procurement plan's final-art acceptance criteria yet. Before calling the 2D asset pack production-complete, every required item must have a reviewed 2D asset, state/animation requirements, correct scale and pivot, in-engine test, and licence/source record. The asset manifest must be updated as items pass review.
