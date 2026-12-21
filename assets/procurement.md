
# The Weight of Heaven
## Asset Procurement Plan

**Document:** WH-AS-001  
**Version:** 1.0  
**Status:** Initial procurement baseline  
**Primary visual target:** PS1 / PSX-inspired 3D  
**Engine:** Godot 4.x  
**Authoring:** Blender  
**Companion documents:** [Design Bible](../docs/02-DESIGN-BIBLE.md) · [Level Design](../docs/04-LEVEL-DESIGN.md) · [Character Sketches](../docs/05-CHARACTER-SKETCHES.md) · [Screenplay](../docs/06-SCREENPLAY.md)

---

## 1. Purpose

This document is the shopping and production checklist for the 3D assets required by *The Weight of Heaven*. It translates the current level design and 61-scene screenplay into practical model requirements.

It is written to help decide what to:

1. Buy as a reusable model or modular pack.
2. Build in Blender because it is central to the game's identity.
3. Adapt from a generic asset without losing the Avartan visual language.
4. Leave until the relevant chapter is in production.

**Do not buy every item in this document immediately.** The list describes the eventual asset needs. The procurement phases near the end identify what is worth acquiring first.

The current Level Design document is the source for scene requirements. This document does not add new story locations, characters or puzzle mechanics.

## 2. Procurement principles

### 2.1 Buy kits, not finished levels

Prioritise modular architecture, reusable terrain pieces, simple furniture, foliage, rocks, industrial components and generic human base meshes. These can be recombined across multiple scenes.

Avoid buying a complete fantasy village, medieval town, hell environment or heaven environment and attempting to force it into Avarta. The game's identity comes from the relationship between its architecture, objects, language, colour and people. A generic environment pack will usually make that identity harder to preserve.

### 2.2 Create the signature assets

The following should be custom-built or heavily adapted, even if a base model is purchased:

- Dev, Gayatri, Virgil and Beatrice.
- The main recurring characters and historical/literary cameos.
- The prologue room and its personal objects.
- The frozen mirror-statue with three brass wings.
- The ten visually distinct offices of Bhitar Kot.
- The main archive and its dated evidence objects.
- The rotating intellectual garlands.
- The Primum Mobile's nine rings.
- The final room at Anant Aangan.

These are recognisable story assets. They should not look like unmodified marketplace purchases.

### 2.3 Reuse mechanics, not whole environments

The Level Design document already calls for reusable interaction families. Build one well-tested version of each mechanical family, then change its housing, scale, material and context for later chapters.

For example, a counterweight, a turning wheel and a document-routing mechanism may share interaction code, but they should not all look like the same machine.

### 2.4 Preserve the world

Avarta is not a generic fantasy kingdom and it is not a one-to-one reconstruction of Gujarat. Architecture and dressing may draw on overlapping regional, vernacular, Persianate, Sanskritic and contemporary civic influences where the scene calls for them. Do not decorate every building with the same ornamental motifs.

Historical archive scenes must use fictionalised, carefully dated evidence props. Do not buy or insert real political party logos, real campaign artwork or unlicensed photographs. The 2002 memory spaces are records, petitions, absence and aftermath, not a playable recreation of violence.

---

## 3. PS1 / PSX visual specification

The current target is **PS1 / PSX-inspired**, replacing the earlier PS2-era wording in the visual direction. The aim is a deliberate art style, not merely low polygon counts.

### 3.1 Model characteristics

| Area | Target |
|---|---|
| Silhouette | Strong, angular, readable at the normal gameplay camera distance |
| Geometry | Low-poly meshes, simple forms, visible planes and restrained detail |
| Shading | Flat or deliberately simple shading; use smooth shading only where it helps the silhouette |
| Texture | Small hand-painted or reduced-resolution textures, limited palettes and broad colour fields |
| UVs | Clean UVs, atlas-friendly where practical, no dependence on dense unique maps |
| Materials | Simple diffuse response; restrained emissive accents; avoid photorealistic PBR complexity |
| Surface detail | Geometry and colour blocks first; small details only where they matter at gameplay scale |
| Imperfection | Slightly uneven handmade forms are welcome; random noise is not a substitute for art direction |

### 3.2 Starting technical targets

These are **initial art-direction ranges**, not hard limits. Test them in Godot at the intended camera distance before enforcing them across the project.

| Asset type | Suggested starting range |
|---|---:|
| Main character | 800–2,000 triangles |
| Recurring speaking NPC | 500–1,500 triangles |
| Minor NPC / crowd figure | 200–800 triangles |
| Small hand-held prop | 20–200 triangles |
| Furniture / medium prop | 80–500 triangles |
| Architectural module | 50–600 triangles |
| Large landmark / puzzle machine | 500–3,000 triangles |
| Large terrain mass | As needed for a clear silhouette; use modular pieces |

For texture sizes, start with 32×32, 64×64 and 128×128 maps for small or medium props. A 256×256 atlas is reasonable for a hero character or an important larger prop. Use 512×512 only when a large visible surface genuinely needs it. Prefer a consistent atlas and material over many tiny materials.

### 3.3 PSX presentation effects

These are renderer or shader decisions, not reasons to buy special models:

- Optional vertex snapping or subtle vertex wobble.
- Nearest-neighbour texture filtering.
- Controlled colour quantisation and dithering.
- Distance fog and a deliberate draw-distance horizon.
- Optional low internal 3D render resolution, with UI kept at native resolution.
- Carefully tuned affine-style texture distortion, if it is stable and looks good in the actual camera.
- Optional CRT presentation as a separate accessibility-controlled setting.

Do not add every retro effect at full strength. Excessive wobble, noise, chromatic separation or fog will make dialogue scenes and evidence objects harder to read. The clean presentation must remain attractive without the CRT filter.

### 3.4 Formats and delivery

Preferred delivery for purchased or commissioned models:

- **Source:** .blend where the source file is available.
- **Runtime export:** .glb / glTF 2.0.
- **Textures:** .png or another lossless source format, supplied separately when possible.
- **Rigged characters:** one consistent skeleton and a documented animation setup.
- **Static environment pieces:** separate meshes or clearly separated modular parts.
- **Materials:** simple and editable; avoid assets that only work with a proprietary shader.

FBX is acceptable when a vendor only supplies it, but import the rig and animations into a test Godot project before treating it as production-ready.

Model at a consistent real-world scale. Use sensible origins and pivots. Keep collision separate from decorative geometry where practical. Never assume a marketplace model is ready for Godot simply because it can be downloaded.

---

## 4. Priority key

| Priority | Meaning |
|---|---|
| **P0 — Prototype** | Needed to test the visual style, camera, movement or core interaction loop |
| **P1 — First playable** | Needed to build the opening and a representative Inferno vertical slice |
| **P2 — Main production** | Needed for the remaining main-path chapters |
| **P3 — Optional / polish** | Optional discoveries, background richness or final visual polish |

**Action key:**  
- **BUY:** A generic, well-made asset or kit can be purchased and adapted.  
- **BUILD:** Make this in Blender; it is too specific to the story or visual identity.  
- **ADAPT:** Buy a compatible base, then alter its shape, texture, material or components.  
- **REUSE:** Build once and use in multiple scenes.  

---

## 5. Character models

Characters are a major part of the game's identity. Do not purchase a different unrelated human model for every speaking role. Buy or create a small number of compatible base meshes, then build the cast from a consistent skeleton, shared proportions and modular clothing.

### 5.1 Bespoke principal models

| ID | Model required | Quantity | Main appearances | Priority | Action |
|---|---|---:|---|---|---|
| CH-001 | Dev, main protagonist | 1 | All chapters | P0 | BUILD / ADAPT |
| CH-002 | Gayatri | 1 | Prologue, Vasantara memory, final reunion | P0 | BUILD / ADAPT |
| CH-003 | Virgil, player-customisable guide | 1 | Inferno and Purgatorio | P0 | BUILD / ADAPT |
| CH-004 | Beatrice, player-customisable guide | 1 | Purgatorio transition and Paradiso | P2 | BUILD / ADAPT |
| CH-005 | Brijeshwar Lahiri | 1 | Rakhpaat | P1 | BUILD / ADAPT |
| CH-006 | Giridhar Lakshmipati | 1 | Rakhkot ke Garbh | P1 | BUILD / ADAPT |
| CH-007 | Piuba | 1 | Chulha Bazaar and Jupiter | P1 | BUILD / ADAPT |
| CH-008 | Manish Lodhi | 1 | Dhuvar and Jupiter | P2 | BUILD / ADAPT |
| CH-009 | Mahant Bhanudaas | 1 | Bhadra Kothi and recorded appearance | P2 | BUILD / ADAPT |
| CH-010 | Court Poet | 1 | Khar Pat | P2 | BUILD / ADAPT |
| CH-011 | Singer of the Western Province | 1 | Khar Pat | P2 | BUILD / ADAPT |
| CH-012 | The Weaver | 1 | Nirvar Aangan / Two Garlands | P2 | BUILD / ADAPT |
| CH-013 | Princess Singer | 1 | Venus | P2 | BUILD / ADAPT |
| CH-014 | Reforming Lexicographer | 1 | Sukhavan | P2 | BUILD / ADAPT |
| CH-015 | Teacher Poet | 1 | Moon / classroom | P2 | BUILD / ADAPT |
| CH-016 | The Ancestor | 1 | Mars | P2 | BUILD / ADAPT |

The historical and literary cameos are stylised fictionalised game representations informed by the character document. Do not use a photorealistic likeness or treat a generic marketplace model as an authentic historical portrait.

### 5.2 Shared NPC base models

Acquire or create a compact, compatible set of low-poly human bases:

| ID | Model / kit | Suggested quantity | Use |
|---|---|---:|---|
| NPC-001 | Adult human base body, slim build | 1 rigged base | Supporting adult roles |
| NPC-002 | Adult human base body, average build | 1 rigged base | Supporting adult roles |
| NPC-003 | Adult human base body, broad build | 1 rigged base | Supporting adult roles |
| NPC-004 | Older adult body / posture variant | 1 base or modular variant | Older clerks, teachers and officials |
| NPC-005 | Modular clothing set | 8–12 interchangeable sets | Civilian, worker, clerk, official, scholar, traveller and ceremonial silhouettes |
| NPC-006 | Hair / headwear / accessory set | 1 reusable kit | Age, occupation and regional silhouette variation |
| NPC-007 | Crowd silhouettes | 4–6 figures | Stadium, market, queue, offices and distant gatherings |

Use one compatible skeleton wherever possible. The same base can support several roles, but each character needs a distinct silhouette, posture, clothing and colour identity. Do not make the supporting cast look like a row of palette swaps.

### 5.3 Supporting character assignments

These roles do not all need bespoke models. Build them from the shared NPC bases unless a scene test proves that a unique silhouette is necessary.

| Role | Suggested implementation | Scene |
|---|---|---|
| Ferryman | Older adult base, practical clothing | Aakhri Deorhi |
| Banner-Chaser | Civilian base, one distinctive accessory | Saankri Pol |
| Lovers of Rangmahal | Two civilian variants | Rangmahal |
| Merchant-Princes | Two broad / formal variants | Lohar Maidan |
| Clerk and former records assistant | Clerk clothing variant | Lohar Maidan / Bhitar Kot |
| Canal Voice figures | Reused NPC silhouettes, partly submerged | Kansar Nala |
| Sash Captain | Worker / enforcer base with sash variant | Tridhar Ghati |
| Wounded Clerk | Clerk base with restrained damage variant | Tridhar Ghati |
| Former Editor | Adult base, travel clothing | Khar Pat |
| Woman with the Petition | Adult base, understated clothing | Bhitar Kot archive |
| Young Convenor | Young adult base, rally clothing | Bhitar Kot archive |
| Lawyer from the Cattle Road | Adult base, practical clothing | Bhitar Kot archive |
| Bent-Boulder Essayist | Adult base, distinctive posture and clothing | Savan Dungar |
| Neral and Sovin | Two compatible climber variants | Savan Dungar |
| Runner, Broker and Critic | Three clothing / posture variants | Savan Dungar |
| Two Former Rivals | Two scholar variants | Savan Dungar |
| Moon Clerk | Clerk base | Moon |
| Small Administrator | Worker / public servant variant | Mercury |
| Inner and Outer Scholars | Two scholar variants | Sun |
| The Just | Shared NPC silhouettes | Jupiter |
| Three Quiet Voices | Abstract light / silhouette treatment; no full models required by default | Fixed Stars |

**Daftari does not require a conventional full-body character model.** Its presence is primarily institutional, through voice, documents, interface elements and environmental presentation. Do not spend money on a humanoid model for Daftari unless a later approved scene requires one.

### 5.4 Character animation set

The project needs a coherent reusable animation library. Procure a compatible low-poly animation pack only after verifying the skeleton, or animate the shared rig in Blender.

**Player character:**
- Idle, look-around and subtle weight shifts.
- Walk, run, turn, start and stop.
- Step up / step down and simple ledge movement.
- Talk / listen / look toward a speaker.
- Inspect, read, point and reach.
- Pick up, carry, place and drop.
- Push, pull, turn wheel and operate lever.
- Lift and set down a heavy object.
- Hold a letter or page.
- Final embrace / release performance, custom animated.

**NPCs:**
- Idle variants, walk, sit or stand where needed.
- Speak, listen, look away, gesture and turn.
- Work loops for the Weaver, clerk, teacher and administrator.
- Carry letters, sort papers, write, stamp, operate a loom and sing.
- A small number of distinct emotional performances for the main cast.

Do not buy a combat animation pack as a priority. Combat is not the core activity of this game.

---

## 6. Environment model kits

The game should be assembled from modular environment kits. A kit is a family of compatible pieces, not a complete finished level.

### ENV-01 — Domestic interior kit

**Used in:** Prologue room in Dharaval; visual echo in Anant Aangan.  
**Priority:** P0.  
**Action:** BUILD / ADAPT.

Models:
- Interior wall modules, corners and floor / ceiling pieces.
- Simple doorway and door.
- Window frame and shutters.
- Low-poly ceiling fan.
- Table, chair and one small shelf.
- Bookcase or reading shelf.
- Curtain / cloth panel.
- Simple household clutter and floor trim.

The prologue must remain intimate. Do not turn it into an elaborate antique room or a collectible museum.

### ENV-02 — Dead wood / forest / ruin kit

**Used in:** Kajalvan, Kantar Van and distant Inferno transitions.  
**Priority:** P0 / P1.  
**Action:** BUY / ADAPT / REUSE.

Models:
- Angular dead trees in several silhouettes.
- Bare branches, twisted roots and thorn branches.
- Bent signposts and broken street signs.
- Loose wires and hanging cables.
- Rocks, broken masonry and ground debris.
- Torn public notices and simple wooden frames.
- Distant hill and cliff silhouettes.
- Optional tree variants for Kantar Van with hanging record fragments.

### ENV-03 — Civic architecture and corridor kit

**Used in:** Saankri Pol, Aakhri Deorhi, Nirvar Aangan, parts of Bhitar Kot and civic interiors.  
**Priority:** P1.  
**Action:** BUY modular pieces, then ADAPT.

Models:
- Repeating tiled floor and wall panels.
- Columns, arches, lintels and door frames.
- Simple stairs, landings and corridor corners.
- Large institutional doors and gate leaves.
- Shelving, bookcases and small reading alcoves.
- Bench, reading table and desk.
- Reusable wall niches and inscription panels.
- Plain courtyard walls and balustrades.

This kit should be architecturally restrained. Saankri Pol's endless lobby, the library courtyard and Bhitar Kot's offices must not look like the same room with a different texture.

### ENV-04 — Market / public gathering kit

**Used in:** Rangmahal, Chulha Bazaar and parts of Khar Pat.  
**Priority:** P1.  
**Action:** BUY / ADAPT.

Models:
- Market stalls, awnings and shade cloth.
- Tables, low counters, baskets and crates.
- Queue barriers and simple crowd-control rails.
- Benches and water vessels.
- Poster boards, banners and notice frames.
- Public display screens / billboard frames.
- Low-poly speaker stacks and lighting stands.
- Simple seating rows or stadium fragments.
- Market clutter and hanging signs.

Rangmahal needs a media-spectacle variant: large glowing portraits, posters and screens. Chulha Bazaar needs a colder, poorer and more compressed variant. These are separate art-direction passes on a shared kit.

### ENV-05 — Ration and domestic market props

**Used in:** Chulha Bazaar.  
**Priority:** P1.  
**Action:** BUY generic props / BUILD story-specific pieces.

Models:
- Ration bags with a fictional Riti insignia.
- One damaged / torn ration bag.
- Metal and ceramic plates.
- Cooking vessels, cups and bowls.
- Food containers and simple weighing scale.
- Queue marker and distribution table.
- Spilled ration contents as a small reusable mesh set.

Do not use real government marks or real relief-programme branding.

### ENV-06 — Industrial / port / freight kit

**Used in:** Lohar Maidan and the entrance to Kansar Nala.  
**Priority:** P1.  
**Action:** BUY / ADAPT / BUILD puzzle-specific mechanisms.

Models:
- Large abstract port container modules.
- Industrial tower and power-station silhouettes.
- Freight doors and lock frames.
- Simple crane / gantry pieces.
- Chains, pulleys, hooks and rails.
- Counterweight blocks and tracks.
- Furnace and furnace opening.
- Promissory-slip feed / deposit point.
- Industrial platform, bridge and maintenance walkway.
- Pipes, valves and heavy support beams.

The two merchant-house structures must read as enormous opposing commercial machines, not as realistic branded facilities.

### ENV-07 — Canal / bridge / waterway kit

**Used in:** Kansar Nala.  
**Priority:** P1.  
**Action:** BUY / ADAPT.

Models:
- Canal wall and bed modules.
- Rusted bridge sections and railings.
- Sluice gates and wheel controls.
- Safe stepping platforms.
- Water edge, drain and pipe pieces.
- Submerged ledges and alcove geometry.

Water itself is a material / shader and effect task, not a purchasable static model. The canal should remain legible and safe to navigate.

### ENV-08 — Fortress / crypt / tomb kit

**Used in:** Rakhkot and Rakhkot ke Garbh.  
**Priority:** P1.  
**Action:** BUY modular stone pieces / BUILD signature tombs.

Models:
- Fortress wall modules and gatehouse.
- Defensive towers and battlements as distant silhouettes.
- Stone stairs, arches and heavy doors.
- Crypt room modules.
- Stone tombs and tomb lids.
- Iron grates and bars.
- Fire openings / braziers / vents.
- Inscription plates and carved public statements.
- Dossier fragment display / evidence niche.

The people inside the tombs must not be visually reduced to their inscriptions. Do not make the crypt a conventional monster dungeon.

### ENV-09 — Valley / river / ash / fire kit

**Used in:** Lohit Ghat, Kantar Van and Rakhpaat.  
**Priority:** P2.  
**Action:** BUY / ADAPT / BUILD.

Models:
- Cliff and ravine modules.
- Riverbank rocks and safe cover stones.
- Low crossing walls.
- Balcony and overlook sections.
- Thorn-tree variants.
- Hanging paper / record fragments.
- Ash ground and cracked earth pieces.
- Burnt tree stumps and broken posts.
- Sparse fire source meshes and ember cards.

Boiling water, smoke, falling ash and fire are predominantly effects and materials. They should be developed as reusable Godot effects rather than purchased as opaque environment meshes.

### ENV-10 — Underground administrative city kit

**Used in:** Bhitar Kot and its ten trenches.  
**Priority:** P2.  
**Action:** BUILD a shared modular base; BUY only compatible generic components.

Shared models:
- Office wall, floor and ceiling modules.
- Counter, desk and reception window.
- Filing cabinets, archive shelves and drawers.
- Doors, gates, lifts and stair modules.
- Paper trays, document slots and wall-mounted notice boards.
- Pillars, shafts, service corridors and ventilation pieces.
- Lamps, signs, stamps and waiting benches.
- Incinerator housing and refuse / paper bins.

The ten sections need distinct signature dressing, listed in Section 8. Do not model ten unrelated office environments.

### ENV-11 — Ice / frozen lake kit

**Used in:** Neel Sar and Madh Kothar.  
**Priority:** P2.  
**Action:** BUILD signature centrepiece; BUY / ADAPT ice and rock modules.

Models:
- Modular ice shore and lake edges.
- Flat, cracked and raised ice plates.
- Frozen rock and frost-covered ground.
- Low distant ice formations.
- Three-wing mirror-statue with brass details.
- A stable page / record display point.

The mirror-statue is a bespoke landmark and should not be replaced with a generic fantasy statue.

### ENV-12 — Coast / salt flat kit

**Used in:** Khar Pat.  
**Priority:** P2.  
**Action:** BUY / ADAPT terrain pieces; BUILD signature structures.

Models:
- Salt-flat ground tiles and eroded edges.
- Tide-pool basins and shallow rock formations.
- Broken landing / dock.
- Weather-worn posts, rope and small shelter pieces.
- Wind-worn walls and stone seating.
- Simple modest performance area.
- Low distant coastal silhouettes.

The landscape needs a wide horizon and a strong sense of quiet. Avoid tropical beach props, resort furniture or a generic pirate dock.

### ENV-13 — Mountain / terrace kit

**Used in:** Savan Dungar and its seven terraces.  
**Priority:** P2.  
**Action:** BUY modular terrain / rock pieces; BUILD terrace landmarks.

Shared models:
- Cliff wall sections, rock ledges and slope pieces.
- Winding path segments, stairs and narrow ridges.
- Stone bridges, retaining walls and landings.
- Rest platforms and sheltered alcoves.
- Ground cover, sparse plants and mountain trees.
- Distant mountain silhouettes.
- Rope / railing / simple traversal supports where needed.

The seven terraces also need seven visual identities. Refer to Section 8 rather than buying seven complete landscape packs.

### ENV-14 — Garden / stream kit

**Used in:** Vasantara, Nirjari and Smarai.  
**Priority:** P2.  
**Action:** ADAPT / BUILD.

Models:
- Courtyard walls and paving.
- Trees, low vegetation and restrained flowers.
- Stone stream banks and stepping stones.
- Water channels, small cascades and pools.
- One or two quiet resting places.
- Upper garden path and threshold.

The two streams need visibly distinct paths. The garden is not a trophy room or a reward chamber.

### ENV-15 — Celestial architecture kit

**Used in:** Taraval, Sukhavan and Antar Pol.  
**Priority:** P2.  
**Action:** BUILD signature pieces; ADAPT simple modular geometry.

Models:
- Translucent platform modules.
- Pale stone and geometric courtyard modules.
- Simple floating / suspended structural pieces.
- Classroom and schoolyard pieces reused from ENV-03.
- Rose-toned courtyard variants.
- Rotating ring and garland modules.
- Loom and working loom frame.
- Cross-shaped constellation structure.
- Large balance / scales structure.
- Glass ladder modules.
- Three quiet light-point fixtures.
- Nine large celestial rings for the Primum Mobile.

The celestial spaces should be strange through scale, geometry and composition, not through generic fantasy ornament.

---

## 7. Interactive models and puzzle objects

These are not background props. Each needs a clear interaction surface, pivot, collision setup and readable state changes. Where several mechanisms share code, keep the models visually distinct.

| ID | Interactive model | Required form / variants | Scene use | Priority |
|---|---|---|---|---|
| INT-001 | Prologue inspectables | Open book, paper bookmark, repaired cup | PRO-01 | P0 |
| INT-002 | Moving banner | Cloth banner with readable wind movement | Saankri Pol | P1 |
| INT-003 | Gate latch mechanism | Lever, latch, hinge and counter-piece | Aakhri Deorhi | P1 |
| INT-004 | River crossing pieces | Small boat / stepping platforms as required by greybox | River crossing | P1 |
| INT-005 | Library inspectables | Books, erased title, notice, teacher's personal object | Nirvar Aangan | P1 |
| INT-006 | Wind-shelter pieces | Sheltered panels, doors or cover structures | Rangmahal | P1 |
| INT-007 | Ration bag | Intact and damaged bag, spilled contents | Chulha Bazaar | P1 |
| INT-008 | Freight locks | Lock blocks, rails, turning wheel and latch | Lohar Maidan | P1 |
| INT-009 | Counterweights | Multiple weights, tracks, handles and sockets | Lohar Maidan | P1 |
| INT-010 | Furnace / slip feed | Furnace opening and blank promissory slips | Lohar Maidan | P1 |
| INT-011 | Sluice gate controls | Turning wheel, gate panel and water channel | Kansar Nala | P1 |
| INT-012 | Cover / pressure objects | Movable cover stones or pressure plates | Lohit Ghat | P2 |
| INT-013 | Record return point | Thorn tree attachment point and recoverable paper | Kantar Van | P2 |
| INT-014 | Evidence object | Small paper / dossier fragment with readable front and back | Tridhar Ghati / Rakhkot | P1 |
| INT-015 | Archive routing machine | Multi-stage desk, route tracks, drawers, slots and destination indicators | Bhitar Kot | P2 |
| INT-016 | Office stamp | Hand stamp and several fictional status plates | Sanad Kothi | P2 |
| INT-017 | Record incinerator | Slot, tray and contained fire effect | Sanad Kothi | P2 |
| INT-018 | Memory display pedestals | Seven modular object stands with simple activation points | Khar Pat | P2 |
| INT-019 | Letter bundle | Oilcloth-wrapped letters, individual letter props | Khar Pat | P2 |
| INT-020 | Ice carry object | Missing page, stable readable surface and hand-hold placement | Neel Sar | P2 |
| INT-021 | Stone movement set | Several heavy stones with stable grip / placement forms | Rudrai | P2 |
| INT-022 | Shared resting place | Two object sockets / resting plinths | Nimri Ghat | P2 |
| INT-023 | Weight redistribution set | Containers, weights and clear placement surfaces | Kansari Kot | P2 |
| INT-024 | Orchard water route | Channel pieces, water-control point and false-sign variants | Amrai | P2 |
| INT-025 | Identity-label wall | Removable tags, plaques or paper labels | Sanjh Dari | P2 |
| INT-026 | Two stream choice points | Two separate drink / interaction points with clear visual distinction | Vasantara | P2 |
| INT-027 | Classroom records | Desk, book, school form and clerk's signed form | Moon | P2 |
| INT-028 | Water repair assembly | Pipe sections, joint, valve and repair tools | Mercury | P2 |
| INT-029 | Rotating garlands | Two independently rotatable ring structures with distinct patterns | Sun | P2 |
| INT-030 | Working loom | Low-poly loom, shuttle and thread geometry | Sun | P2 |
| INT-031 | Celestial balance | Large balance structure with movable elements if required | Jupiter | P2 |
| INT-032 | Glass ladder | Modular climbable ladder with safe collision | Saturn | P2 |
| INT-033 | Final threshold | Doorway / threshold with no verdict symbol or seal | Antar Pol | P2 |
| INT-034 | Primum Mobile rings | Nine rotating / aligned ring meshes around one point of light | Primum Mobile | P2 |

**Important:** do not build all 34 interactive assets as separate bespoke systems. Many are prop variants driven by a smaller number of interaction types: inspect, pick up, carry, place, rotate, push, pull, activate, read and choose. Build and test the interaction code separately from the art assets.

---

## 8. Location-specific dressing and landmark assets

This section converts the chapter layouts into a location-by-location checklist. Shared architecture and terrain come from Section 6; these are the pieces that make each place recognisable.

### 8.1 Prologue — Dharaval room

- [ ] Fan.
- [ ] Open book and bookmark.
- [ ] Repaired cup.
- [ ] Table and chair.
- [ ] Window and doorway.
- [ ] Small lived-in domestic details.
- [ ] A separate but visually related room variant for Anant Aangan.

### 8.2 Kajalvan, Saankri Pol, Aakhri Deorhi and Nirvar Aangan

- [ ] Bent signposts, dead branches and loose cables.
- [ ] Fragments of old public notices.
- [ ] Distant bright hill silhouette.
- [ ] Three threatening silhouettes, not boss models.
- [ ] Endless tiled lobby modules.
- [ ] Blank luminous banner.
- [ ] Brass fly particle / sprite set.
- [ ] Heavy gate and latch mechanism.
- [ ] River crossing pieces.
- [ ] Twilight courtyard-library.
- [ ] Shelves, books and quiet reading alcoves.
- [ ] Erased-title book and unnamed teacher's personal object.

### 8.3 Rangmahal and Chulha Bazaar

- [ ] Posters, banners, public screens and portrait frames.
- [ ] Stadium-style speaker and lighting props.
- [ ] Sheltered crossing structures for the wind route.
- [ ] Two Lovers of Rangmahal character variants.
- [ ] Market queue and stall structures.
- [ ] Ration distribution table.
- [ ] White ration bags with fictional insignia.
- [ ] Damaged bag and spilled contents.
- [ ] Plates, vessels and food containers.

### 8.4 Lohar Maidan and Kansar Nala

- [ ] Two huge opposing commercial containers.
- [ ] Port / power-station / tower silhouettes.
- [ ] Freight locks and mechanical rails.
- [ ] Counterweights, chains and pulleys.
- [ ] Furnace and promissory slips.
- [ ] Anonymous clerks and two merchant-prince variants.
- [ ] Dark canal and rusted bridge.
- [ ] Sluice gates, wheels and safe platforms.
- [ ] Ledger and worker's maintenance note.

### 8.5 Rakhkot ke Garbh

- [ ] Fortress outer walls, stairs and gate.
- [ ] Crypt chamber modules.
- [ ] Stone tombs with visible fire openings.
- [ ] Different public inscription plates.
- [ ] Dossier fragment and personal note.
- [ ] Giridhar's character model and restrained conversation staging.

### 8.6 Tridhar Ghati

- [ ] Lohit Ghat boiling river and safe crossing cover.
- [ ] Balconies and distant magistrate silhouettes.
- [ ] Rakhwal sash variants.
- [ ] Kantar Van thorn-tree variants.
- [ ] Record fragments attached to branches.
- [ ] Rakhpaat ash plain and falling fire / ember effect.
- [ ] Brijeshwar's encounter space.
- [ ] One short threat encounter staging kit.

### 8.7 Bhitar Kot: ten distinct trenches

The underlying office architecture can be shared, but every trench needs its own landmark and material treatment.

| Trench | Place | Unique models / dressing |
|---:|---|---|
| 1 | Rangrez Chowk | Praise and outrage stalls, interchangeable public banners, reputation display pieces |
| 2 | Bhadra Kothi | Inverted ceremonial shaft, appointment ledger stand, contract register and ceremonial architecture |
| 3 | Ravayat Daptar | Backward-facing shelves, reversed records, rotated document props |
| 4 | Kalbeli Kacheri | Black tar pools, frozen account papers, hearing counters |
| 5 | Manak Mahal | Heavy lead robes, display mannequins / robe forms, sealed evidence containers |
| 6 | Dohra Bhandar | Paired auditor desks, identity-exchange ledgers, shell-house account books |
| 7 | Vag Dalan | Persuasive flame fixtures, promise scrolls and glowing route lines |
| 8 | Janjal Gali | Rumour lanterns, slogan placards and narrow street dressing |
| 9 | Sanad Kothi | Counterfeit stamp, document slot, routing controls and incinerator |
| 10 | Janmela Chowk | Grand tally wall, ceremonial tally board and main routing mechanism |

**Western Province archive chamber:**
- [ ] Petition folders and hearing notices.
- [ ] Relief and rehabilitation registers.
- [ ] Address-change records.
- [ ] Public statements and dated notices.
- [ ] A restrained train-carriage memorial element, not a recreated disaster scene.
- [ ] Industrial map and investment-summit invitation.
- [ ] 2014 public-office transition banners using fictionalised artwork.
- [ ] 2015 youth rally notice and reservation memorandum.
- [ ] 2016 protest march record and court notice.
- [ ] 2017 and 2022 election tally boards.
- [ ] 2026 budget sheet and infrastructure proposal.
- [ ] No real party logos, invented public quotations or fabricated survivor testimony.

### 8.8 Neel Sar and Madh Kothar

- [ ] Large frozen lake surface and modular ice edges.
- [ ] Cracked ice plates and subtle frost details.
- [ ] Central frozen mirror-statue.
- [ ] Three brass wings.
- [ ] Three reflective faces / surfaces.
- [ ] Missing page carry prop.
- [ ] Quiet entry and exit path.

### 8.9 Khar Pat

- [ ] Salt-flat ground and tide pools.
- [ ] Broken landing.
- [ ] Wind-worn walls and posts.
- [ ] Small waiting group.
- [ ] Oilcloth bundle and separate letters.
- [ ] Modest poet performance space.
- [ ] Seven memory display stands and their dated evidence props.
- [ ] Wide coastal horizon.

### 8.10 Savan Dungar: seven terraces

| Terrace | Place | Signature environment / model needs |
|---:|---|---|
| 1 | Rudrai | Heavy stones, lifting / placement surfaces, boulder and damaged inscription |
| 2 | Nimri Ghat | Two opposed resting plinths, paired movable objects and removable faction marks |
| 3 | Dhuvar | Smoke corridor, low wall, safe traversal path and encounter staging |
| 4 | Baval Dhaar | Narrow ridge, exposed route and distant climbers |
| 5 | Kansari Kot | Containers, weight blocks, balance surfaces and small storage structures |
| 6 | Amrai | Orchard trees, false signs, water channel and inaccessible fruit forms |
| 7 | Sanjh Dari | Restrained flame wall, identity tags and a clear route beyond |

Shared across the mountain:
- [ ] Cliff, path, ledge, stair and bridge modules.
- [ ] Sheltered rest area.
- [ ] Seven recognisable terrace landmarks.
- [ ] Sparse vegetation and atmospheric mountain silhouettes.
- [ ] Optional encounter staging for the Essayist, former rivals, Runner, Broker and Critic.

### 8.11 Vasantara

- [ ] Open courtyard and upper path.
- [ ] Restrained garden vegetation.
- [ ] Nirjari stream bed and water.
- [ ] Smarai stream bed and water.
- [ ] Separate interaction points.
- [ ] Quiet memory space for Gayatri.
- [ ] Beatrice staging area.

### 8.12 Taraval: Moon, Mercury and Venus

- [ ] Translucent platforms and pale courtyard pieces.
- [ ] Classroom with desk, board, books and student space.
- [ ] File corridor and Moon Clerk's signed form.
- [ ] Schoolyard and modest public repair site.
- [ ] Water-line pipe pieces and repaired joint.
- [ ] Rose-toned Venus courtyard.
- [ ] Two former firebrand character variants.

### 8.13 Sukhavan: Sun to Fixed Stars

- [ ] Two rotating intellectual garlands.
- [ ] Distinct pattern geometry for each garland.
- [ ] Working loom and thread.
- [ ] Scholar staging area.
- [ ] Cross-shaped constellation structure for Mars.
- [ ] Open landscape for the Ancestor's conversation.
- [ ] Large balance of light for Jupiter.
- [ ] Glass ladder for Saturn.
- [ ] Dark open Fixed Stars space.
- [ ] Three quiet points of light.

### 8.14 Antar Pol, Primum Mobile and Anant Aangan

- [ ] Final threshold with no visible judgement symbol.
- [ ] Central point of light.
- [ ] Nine ring meshes, independently readable.
- [ ] Anant Aangan room, related to but not duplicated from the prologue.
- [ ] Gayatri model and final reunion staging.
- [ ] No additional inventory props or clutter in the final composition.

---

## 9. Shared prop library

Build a small, reusable prop collection with consistent scale and texture treatment.

### Paper, books and records
- [ ] Closed book, open book and stacked books.
- [ ] Loose page, folded letter and sealed letter.
- [ ] Bookmark.
- [ ] Petition bundle and oilcloth wrap.
- [ ] Ledger, register and notebook.
- [ ] Map, notice and poster.
- [ ] Dossier folder and torn dossier fragment.
- [ ] Missing page.
- [ ] Contract sheet and promissory slip.
- [ ] Form, hearing notice and rehabilitation record.
- [ ] Stamp and stamp pad.
- [ ] File box, paper tray and archive bundle.

### Domestic and market props
- [ ] Repaired cup.
- [ ] Tableware, plates, bowls and cooking vessels.
- [ ] Ration bags and food containers.
- [ ] Basket, crate and sack.
- [ ] Water vessel.
- [ ] Cloth bundle and simple furniture.

### Civic and industrial props
- [ ] Public notice board.
- [ ] Banner and flag-like cloth without real insignia.
- [ ] Desk, counter and waiting bench.
- [ ] Filing drawer and cabinet.
- [ ] Chain, pulley, hook and wheel.
- [ ] Weight block and metal plate.
- [ ] Pipe, valve and sluice wheel.
- [ ] Lamp, screen and speaker.
- [ ] Rope, post and railing.

### Natural and terrain props
- [ ] Rock clusters in several sizes.
- [ ] Dead branches and roots.
- [ ] Thorn branches and shrubs.
- [ ] Mountain plants and sparse flowers.
- [ ] Ice chunks and salt rocks.
- [ ] Tide-pool rocks.
- [ ] Ash / burnt ground decal or mesh pieces.
- [ ] Small debris and broken masonry.

---

## 10. Effects and non-model assets

Do not mistake every visual requirement for a 3D model. The following will need shader, particle, audio or 2D work.

| Effect / asset | Use |
|---|---|
| Wind and banner movement | Saankri Pol, Rangmahal, Khar Pat and mountain paths |
| Dust and brass flies | Saankri Pol and selected Inferno spaces |
| Wind gust volumes | Rangmahal traversal |
| Rain and soot | Chulha Bazaar |
| Fire and ember particles | Rakhkot, Rakhpaat and Sanjh Dari |
| Boiling river material | Lohit Ghat |
| Smoke | Dhuvar |
| Black tar material | Kalbeli Kacheri |
| Ice reflection / frost | Neel Sar |
| Salt haze and sea ambience | Khar Pat |
| Stream water | Vasantara and Amrai |
| Translucent celestial materials | Taraval and Sukhavan |
| Emissive points and rings | Fixed Stars and Primum Mobile |
| Paper, cloth and mechanism sounds | Shared interactions |
| CRT / PSX post-process | Optional visual setting |

These should be authored as reusable effects and tested in the actual scene. Avoid buying uneditable visual-effect bundles.

---

## 11. Procurement checklist for every purchased asset

Before paying for a model or pack, check all of the following:

- [ ] The silhouette fits PS1 / PSX-inspired art direction.
- [ ] The asset is genuinely low-poly, or can be reduced without destroying its shape.
- [ ] The texture can be simplified, recoloured or replaced.
- [ ] The material does not depend on a proprietary shader.
- [ ] The model can be imported into Blender or Godot.
- [ ] It has a usable .blend, .glb or .gltf source / export.
- [ ] Scale and pivot are sensible.
- [ ] Separate parts are available where modular assembly is needed.
- [ ] UVs are clean.
- [ ] Rig and animation compatibility is confirmed for characters.
- [ ] Collision can be created or replaced.
- [ ] The license permits the intended commercial game use.
- [ ] Redistribution restrictions are understood.
- [ ] The asset does not contain recognisable copyrighted characters, logos or unlicensed real-world artwork.
- [ ] The asset has been tested in a small Godot scene before it is marked acquired.

**A free asset is not automatically a usable asset.** Check the licence, quality, editability and visual fit before adding it to the project.

---

## 12. Do not procure yet

The following should not be early purchases:

- Complete Inferno, Heaven or fantasy-world environment packs.
- Photorealistic city, temple, palace or village packs.
- Large libraries of unrelated human characters.
- Highly detailed PBR material bundles.
- Combat weapons, enemy armies or boss monsters.
- Real political posters, campaign banners or party logos.
- Real photographs or historical disaster reconstructions.
- Generic angel wings, demon horns or fantasy armour.
- Large vegetation packs before the final palette and terrain style are tested.
- Elaborate particle or weather packs before the Godot effect prototype exists.

The game is an exploration and narrative adventure. Its visual identity depends more on a few authored landmarks and a consistent set of reusable modules than on asset quantity.

---

## 13. Recommended acquisition order

### Phase A — PSX style test and interaction prototype

Acquire or make only enough to validate the art style and basic interaction loop:

1. Dev, Gayatri and Virgil models.
2. One shared NPC base.
3. Domestic interior kit.
4. Small dead-wood / forest kit.
5. Civic corridor / gate modules.
6. Book, letter, cup, banner and gate-latch props.
7. One small library set.
8. Basic character locomotion and pickup / carry / place animations.

**Exit condition:** a short Godot test containing one character, one speaking character, one environment, three inspectable objects, one pickup / carry / place interaction and one gate puzzle. The models must look coherent together.

### Phase B — Inferno production

Acquire and adapt:
- Market and ration kit.
- Industrial / freight kit.
- Canal / bridge kit.
- Fortress / crypt kit.
- Underground office architecture kit.
- Ice kit.
- Principal Inferno characters and supporting NPC variants.
- Counterweight, sluice, archive-routing and evidence props.

### Phase C — Purgatorio production

Acquire and adapt:
- Coast / salt-flat kit.
- Mountain / terrace kit.
- Garden / stream kit.
- Historical poet models.
- Mountain character variants.
- Letter, memory-display, stone, weight, orchard and identity-label props.

### Phase D — Paradiso production

Acquire and adapt:
- Translucent celestial architecture.
- Classroom / schoolyard pieces.
- Rotating garlands.
- Loom.
- Cross-shaped constellation.
- Balance and glass ladder.
- Nine Primum Mobile rings.
- Beatrice and remaining Paradiso characters.
- Final reunion room and custom animation.

### Phase E — Optional discoveries and polish

Only after the main path works:
- Additional crowd variations.
- Secondary furniture and clutter.
- Extra environmental variants.
- More detailed optional discovery props.
- Additional idle / gesture animations.
- Background silhouettes and distant architecture.

---

## 14. Asset tracking template

Duplicate this table as assets are acquired. Keep the procurement list honest: an asset is not acquired until it has been imported and tested in the project.

| Asset ID | Asset name | Action | Priority | Source / creator | Licence | File path | Imported | Tested | Notes |
|---|---|---|---|---|---|---|---|---|---|
| CH-001 | Dev | BUILD / ADAPT | P0 | — | — | — | No | No | Main character |
| CH-002 | Gayatri | BUILD / ADAPT | P0 | — | — | — | No | No | Main character |
| CH-003 | Virgil | BUILD / ADAPT | P0 | — | — | — | No | No | Customisable portrait |
| ENV-01 | Domestic interior kit | BUILD / ADAPT | P0 | — | — | — | No | No | Prologue |

---

## 15. Relationship to the other production documents

- **Design Bible:** controls the visual style and cultural direction.
- **Level Design:** controls the location layouts, spatial mechanics and required interactions.
- **Character Sketches:** controls character identity, silhouette and performance.
- **Screenplay:** controls which characters and objects appear in each dramatic scene.
- **This document:** controls asset acquisition, creation priority, reuse and import acceptance.

When a scene or character changes, update the relevant asset rows. Do not silently add a new named character, historical symbol or real-world logo to an asset.

---

**End of Asset Procurement Plan. Version 1.0.**
