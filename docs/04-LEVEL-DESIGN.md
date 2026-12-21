# The Weight of Heaven
## Level Design Document: Avarta, Spatial Structure and Encounter Progression

**Document:** WH-LD-001  
**Version:** 2.1  
**Status:** Reconstructed spatial baseline  
**Companion documents:** [SRS](01-SRS.md) · [Design Bible](02-DESIGN-BIBLE.md) · [Narrative Bible](03-NARRATIVE.md) · [Character Sketches](05-CHARACTER-SKETCHES.md) · [Screenplay](06-SCREENPLAY.md)

> This document defines playable spaces, geography, traversal, objects, puzzles, encounter placement, state dependencies and scene triggers. It contains no spoken dialogue. The full dialogue and performance direction for each scene are in the linked Screenplay section.

---

# 1. Purpose and production boundary

This document translates the narrative into a production-ready spatial scaffold. It defines:
- The route through the three realms.
- The canonical Avartan place names.
- The relationship between Dantean structures and playable spaces.
- Scene IDs and reciprocal Screenplay links.
- Spatial landmarks, traversal, interaction clusters and puzzle dependencies.
- Historical-memory staging in the western province.
- Save, checkpoint and validation requirements.

This is not a coordinate-level map. Exact room dimensions, transforms, collision volumes, prop models and final camera paths will be authored in Godot and Blender and validated in playable greyboxes. Any detail not approved in the Narrative Bible remains a placeholder.

# 2. Level design pillars

1. Every space supports a clear player activity: traverse, observe, investigate, manipulate, converse, repair or confront.
2. The player should understand the main route through architecture, light, silhouette, material and sound rather than constant quest markers.
3. Physical objects must have readable affordances and stable persistence.
4. Puzzles use nearby environmental clues and do not require pixel hunting.
5. Optional discoveries deepen interpretation but do not block the main route by default.
6. Encounters reveal character and history rather than interrupting movement for exposition.
7. The three realms must have distinct visual, spatial and acoustic identities.
8. All nine circles, seven terraces and nine spheres are represented without creating nine separate full-length levels for each realm.
9. Reuse interaction mechanics, not entire level layouts.
10. Combat remains rare; avoidance, observation and object manipulation are the default verbs.
11. Historical reference props must be legible as evidence, not as a trivia checklist.
12. The map must preserve the intimacy of Dev and Gayatri's story despite the scale of Avarta.

# 3. Canonical world geography

## 3.1 Country and capital

| Place | Function |
|---|---|
| Avarta | Common name of the fictional country |
| Avarta Ganarajya | Formal constitutional name |
| Dharaval | Capital |
| Western Province | Fictionalised region carrying the Gujarat historical memory |
| Khar Pat | Salt coast and entrance to the mountain route |
| Savan Dungar | Mountain of ascent |
| Vasantara | Summit garden and earthly paradise |

The western province is deliberately not given a real-world state name. Do not insert actual Gujarat place names into in-game signage. The private historical correspondence belongs in [Narrative Bible](03-NARRATIVE.md#6-avarta-and-the-western-province) and [Historical Reference Register](07-HISTORICAL-REFERENCE-REGISTER.md).

## 3.2 State and civic institutions

| Name | Spatial manifestation |
|---|---|
| Adi Riti / Riti | Ceremonial language, state iconography and civic architecture |
| Rakhwal | Informal neighbourhood enforcement |
| Sanad Daftar | Records, verification terminals and document stamps |
| Kayam Kacheri | Legal and administrative chambers |
| Dohra Gharana | Port, power, transport and public-contract infrastructure |
| Janmela | Election and public-tally ritual |
| Goonj | Screens, speakers, handheld mirrors and public broadcast surfaces |

These are fictional institutions. Do not use real party symbols, corporate logos, religious insignia or exact contemporary government interface designs.

## 3.3 Inferno locations

| ID | Canonical place | Spatial identity |
|---|---|---|
| INF-01 | Kajalvan | Bent signposts, cable roots, dead trees and a distant hill |
| INF-01 | Saankri Pol | Endless tiled public lobby |
| INF-01 | Aakhri Deorhi | Gate between the lobby and the river |
| INF-01 | Nirvar Aangan | Twilight courtyard-library |
| INF-02 | Rangmahal | Storm of posters, portraits and public screens |
| INF-02 | Chulha Bazaar | Ration queue in freezing rain |
| INF-03 | Lohar Maidan | Industrial plain and merchant-prince arena |
| INF-03 | Kansar Nala | Black canal beneath a rusted bridge |
| INF-04 | Rakhkot | Lower Citadel complex |
| INF-04 | Rakhkot ke Garbh | Burning stone vaults |
| INF-05 | Tridhar Ghati | Three connected belts of violence |
| INF-05 | Lohit Ghat | Boiling river and informal enforcers |
| INF-05 | Kantar Van | Thorn forest of removed records |
| INF-05 | Rakhpaat | Ash-covered burning plain |
| INF-06 | Bhitar Kot | Subterranean administrative city |
| INF-06 | Rangrez Chowk | Praise market |
| INF-06 | Bhadra Kothi | Inverted ceremonial office |
| INF-06 | Ravayat Daptar | Backward archive |
| INF-06 | Kalbeli Kacheri | Black-tar tribunal |
| INF-06 | Manak Mahal | Lead-lined magistrates' hall |
| INF-06 | Dohra Bhandar | Identity exchange and shell-house records |
| INF-06 | Vag Dalan | Gallery of fraudulent counsel |
| INF-06 | Janjal Gali | Discord studio |
| INF-06 | Sanad Kothi | Verification bureau |
| INF-06 | Janmela Chowk | Grand Tally hall |
| INF-07 | Neel Sar | Frozen lake |
| INF-07 | Madh Kothar | Central ice chamber |

## 3.4 Purgatorio locations

| ID | Canonical place | Spatial identity |
|---|---|---|
| PUR-01 | Khar Pat | Salt coast, tide flats and abandoned landing |
| PUR-02 | Savan Dungar | Winding mountain route |
| PUR-02 | Rudrai | Terrace of stone burdens |
| PUR-02 | Nimri Ghat | Terrace of sewn eyes and shared objects |
| PUR-02 | Dhuvar | Smoke-filled terrace |
| PUR-02 | Baval Dhaar | Narrow running ridge |
| PUR-02 | Kansari Kot | Dust-covered terrace of brokers and accumulators |
| PUR-02 | Amrai | Unreachable orchard |
| PUR-02 | Sanjh Dari | Wall of fire |
| PUR-03 | Vasantara | Summit garden |
| PUR-03 | Nirjari | First stream |
| PUR-03 | Smarai | Second stream |

## 3.5 Paradiso locations

| ID | Canonical place | Spatial identity |
|---|---|---|
| PAR-01 | Taraval | Luminous approach to the first three spheres |
| PAR-02 | Sukhavan | Connected garden and constellation spaces |
| PAR-03 | Antar Pol | Final threshold |
| PAR-03 | Anant Aangan | Final reunion room |

The Moon, Mercury, Venus, Sun, Mars, Jupiter, Saturn, Fixed Stars and Primum Mobile remain internal sphere identifiers. They should not be replaced with literal translations of the planetary names.

# 4. High-level route and timing

The expected first playthrough is designed for **5 hours 10 minutes (310 minutes)**. The normal first-playthrough tolerance is **5 hours to 5 hours 25 minutes**, depending on exploration speed, puzzle-solving and dialogue choices. Optional discoveries and fully explored dialogue branches may add approximately 20–35 minutes.

These are production budgets, not guarantees. They must be validated through timed playtests with players who have not seen the levels before. Do not make the game reach the target through forced walking, repeated backtracking, unskippable exposition or inflated interaction animations.

| Sequence ID | Realm / segment | Location | Target time |
|---|---|---|---:|
| PRO-01 | Prologue | The Last Room | 18 min |
| INF-01 | Inferno: Dark Wood, Vestibule and Limbo | Kajalvan, Saankri Pol, Nirvar Aangan | 20 min |
| INF-02 | Inferno: Circles 2–3 | Rangmahal, Chulha Bazaar | 20 min |
| INF-03 | Inferno: Circles 4–5 | Lohar Maidan, Kansar Nala | 15 min |
| INF-04 | Inferno: Circle 6 | Rakhkot ke Garbh | 15 min |
| INF-05 | Inferno: Circle 7 | Tridhar Ghati | 18 min |
| INF-06 | Inferno: Circle 8 | Bhitar Kot | 32 min |
| INF-07 | Inferno: Circle 9 | Neel Sar | 15 min |
| PUR-01 | Purgatorio: Ante-Purgatory | Khar Pat | 20 min |
| PUR-02 | Purgatorio: Seven terraces | Savan Dungar | 44 min |
| PUR-03 | Purgatorio: Earthly Paradise | Vasantara | 18 min |
| PAR-01 | Paradiso: Spheres 1–3 | Taraval | 22 min |
| PAR-02 | Paradiso: Spheres 4–8 | Sukhavan | 35 min |
| PAR-03 | Paradiso: Sphere 9 and Empyrean | Antar Pol, Anant Aangan | 18 min |

**Total expected route: 310 minutes / 5 hours 10 minutes.**

The sequence IDs above are level containers, not individual dramatic scenes. The screenplay contains 61 individually identified scene units within those containers, plus two mutually exclusive endings.

# 5. Scene and screenplay linking contract

Every parent sequence ID identifies a playable level container. Every child scene ID identifies a distinct dramatic beat with its own location, trigger, cast, player activity, dialogue or environmental event and target duration. The story is authored around 61 child scene units, not 16 monolithic scenes.

## 5.1 Sequence-level screenplay links

| Sequence ID | Screenplay section |
|---|---|
| PRO-01 | [The Farewell](06-SCREENPLAY.md#pro-01-the-farewell) |
| INF-01 | [Kajalvan, Saankri Pol and Nirvar Aangan](06-SCREENPLAY.md#inf-01-kajalvan-saankri-pol-and-nirvar-aangan) |
| INF-02 | [Rangmahal and Chulha Bazaar](06-SCREENPLAY.md#inf-02-rangmahal-and-chulha-bazaar) |
| INF-03 | [Lohar Maidan and Kansar Nala](06-SCREENPLAY.md#inf-03-lohar-maidan-and-kansar-nala) |
| INF-04 | [Rakhkot ke Garbh](06-SCREENPLAY.md#inf-04-rakhkot-ke-garbh) |
| INF-05 | [Tridhar Ghati](06-SCREENPLAY.md#inf-05-tridhar-ghati) |
| INF-06 | [Bhitar Kot](06-SCREENPLAY.md#inf-06-bhitar-kot) |
| INF-07 | [Neel Sar](06-SCREENPLAY.md#inf-07-neel-sar) |
| PUR-01 | [Khar Pat](06-SCREENPLAY.md#pur-01-khar-pat) |
| PUR-02 | [Savan Dungar](06-SCREENPLAY.md#pur-02-savan-dungar) |
| PUR-03 | [Vasantara](06-SCREENPLAY.md#pur-03-vasantara) |
| PAR-01 | [Taraval](06-SCREENPLAY.md#par-01-taraval) |
| PAR-02 | [Sukhavan](06-SCREENPLAY.md#par-02-sukhavan) |
| PAR-03 | [Antar Pol and Anant Aangan](06-SCREENPLAY.md#par-03-antar-pol-and-anant-aangan) |
| END-FALL | [The Fall](06-SCREENPLAY.md#end-fall-the-fall) |
| END-EMBRACE | [The Embrace](06-SCREENPLAY.md#end-embrace-the-embrace) |

## 5.2 Detailed dramatic scene register

The target time includes traversal, observation, puzzle-solving and conversation. It does not mean uninterrupted dialogue. Branch times are mutually exclusive. Timing estimates are to be validated in playtests.

| Dramatic scene ID | Scene | Location | Target | Screenplay |
|---|---|---|---:|---|
| PRO-01-S01 | Arrival and recognition | Dharaval, The Last Room | 6 min | [Open scene](06-SCREENPLAY.md#pro-01-s01-arrival-and-recognition) |
| PRO-01-S02 | The offer and refusal | Dharaval, The Last Room | 12 min | [Open scene](06-SCREENPLAY.md#pro-01-s02-the-offer-and-refusal) |
| INF-01-S01 | The guide in Kajalvan | Kajalvan / Saankri Pol / Nirvar Aangan | 4 min | [Open scene](06-SCREENPLAY.md#inf-01-s01-the-guide-in-kajalvan) |
| INF-01-S02 | The three shapes | Kajalvan / Saankri Pol / Nirvar Aangan | 4 min | [Open scene](06-SCREENPLAY.md#inf-01-s02-the-three-shapes) |
| INF-01-S03 | Saankri Pol and the Banner-Chasers | Kajalvan / Saankri Pol / Nirvar Aangan | 4 min | [Open scene](06-SCREENPLAY.md#inf-01-s03-saankri-pol-and-the-banner-chasers) |
| INF-01-S04 | Aakhri Deorhi and the Ferryman | Kajalvan / Saankri Pol / Nirvar Aangan | 4 min | [Open scene](06-SCREENPLAY.md#inf-01-s04-aakhri-deorhi-and-the-ferryman) |
| INF-01-S05 | Nirvar Aangan and the Weaver | Kajalvan / Saankri Pol / Nirvar Aangan | 4 min | [Open scene](06-SCREENPLAY.md#inf-01-s05-nirvar-aangan-and-the-weaver) |
| INF-02-S01 | The Wind of Spectacle | Rangmahal / Chulha Bazaar | 6 min | [Open scene](06-SCREENPLAY.md#inf-02-s01-the-wind-of-spectacle) |
| INF-02-S02 | The Lovers of Rangmahal | Rangmahal / Chulha Bazaar | 5 min | [Open scene](06-SCREENPLAY.md#inf-02-s02-the-lovers-of-rangmahal) |
| INF-02-S03 | Chulha Bazaar and Piuba | Rangmahal / Chulha Bazaar | 9 min | [Open scene](06-SCREENPLAY.md#inf-02-s03-chulha-bazaar-and-piuba) |
| INF-03-S01 | The Twin Wheels | Lohar Maidan / Kansar Nala | 8 min | [Open scene](06-SCREENPLAY.md#inf-03-s01-the-twin-wheels) |
| INF-03-S02 | Kansar Nala | Lohar Maidan / Kansar Nala | 7 min | [Open scene](06-SCREENPLAY.md#inf-03-s02-kansar-nala) |
| INF-04-S01 | Arrival at the Lower Citadel | Rakhkot ke Garbh | 2 min | [Open scene](06-SCREENPLAY.md#inf-04-s01-arrival-at-the-lower-citadel) |
| INF-04-S02 | Main confrontation | Rakhkot ke Garbh | 7 min | [Open scene](06-SCREENPLAY.md#inf-04-s02-main-confrontation) |
| INF-04-S03 | Optional questions | Rakhkot ke Garbh | 4 min | [Open scene](06-SCREENPLAY.md#inf-04-s03-optional-questions) |
| INF-04-S04 | Exit | Rakhkot ke Garbh | 2 min | [Open scene](06-SCREENPLAY.md#inf-04-s04-exit) |
| INF-05-S01 | Lohit Ghat | Lohit Ghat / Kantar Van / Rakhpaat | 6 min | [Open scene](06-SCREENPLAY.md#inf-05-s01-lohit-ghat) |
| INF-05-S02 | Kantar Van | Lohit Ghat / Kantar Van / Rakhpaat | 4 min | [Open scene](06-SCREENPLAY.md#inf-05-s02-kantar-van) |
| INF-05-S03 | Rakhpaat and Brijeshwar Lahiri | Lohit Ghat / Kantar Van / Rakhpaat | 8 min | [Open scene](06-SCREENPLAY.md#inf-05-s03-rakhpaat-and-brijeshwar-lahiri) |
| INF-06-S01 | Entering the machine | Bhitar Kot | 2 min | [Open scene](06-SCREENPLAY.md#inf-06-s01-entering-the-machine) |
| INF-06-S02 | Rangrez Chowk | Bhitar Kot | 2 min | [Open scene](06-SCREENPLAY.md#inf-06-s02-rangrez-chowk) |
| INF-06-S03 | Bhadra Kothi and Mahant Bhanudaas | Bhitar Kot | 4 min | [Open scene](06-SCREENPLAY.md#inf-06-s03-bhadra-kothi-and-mahant-bhanudaas) |
| INF-06-S04 | Ravayat Daptar and the backward record | Bhitar Kot | 3 min | [Open scene](06-SCREENPLAY.md#inf-06-s04-ravayat-daptar-and-the-backward-record) |
| INF-06-S05 | Kalbeli Kacheri and Manak Mahal | Bhitar Kot | 3 min | [Open scene](06-SCREENPLAY.md#inf-06-s05-kalbeli-kacheri-and-manak-mahal) |
| INF-06-S06 | Dohra Bhandar, Vag Dalan and Janjal Gali | Bhitar Kot | 3 min | [Open scene](06-SCREENPLAY.md#inf-06-s06-dohra-bhandar-vag-dalan-and-janjal-gali) |
| INF-06-S07 | The Woman with the Petition | Bhitar Kot | 5 min | [Open scene](06-SCREENPLAY.md#inf-06-s07-the-woman-with-the-petition) |
| INF-06-S08 | The Young Convenor and the Lawyer from the Cattle Road | Bhitar Kot | 4 min | [Open scene](06-SCREENPLAY.md#inf-06-s08-the-young-convenor-and-the-lawyer-from-the-cattle-road) |
| INF-06-S09 | Sanad Kothi and the missing page | Bhitar Kot | 3 min | [Open scene](06-SCREENPLAY.md#inf-06-s09-sanad-kothi-and-the-missing-page) |
| INF-06-S10 | Janmela Chowk and the public tally wall | Bhitar Kot | 2 min | [Open scene](06-SCREENPLAY.md#inf-06-s10-janmela-chowk-and-the-public-tally-wall) |
| INF-06-S11 | The archive choice | Bhitar Kot | 1 min | [Open scene](06-SCREENPLAY.md#inf-06-s11-the-archive-choice) |
| INF-07-S01 | The descent to the lake | Neel Sar | 3 min | [Open scene](06-SCREENPLAY.md#inf-07-s01-the-descent-to-the-lake) |
| INF-07-S02 | The three reflections | Neel Sar | 2 min | [Open scene](06-SCREENPLAY.md#inf-07-s02-the-three-reflections) |
| INF-07-S03 | Carrying the record | Neel Sar | 10 min | [Open scene](06-SCREENPLAY.md#inf-07-s03-carrying-the-record) |
| PUR-01-S01 | The shore and the Former Editor | Khar Pat | 4 min | [Open scene](06-SCREENPLAY.md#pur-01-s01-the-shore-and-the-former-editor) |
| PUR-01-S02 | The Court Poet | Khar Pat | 3 min | [Open scene](06-SCREENPLAY.md#pur-01-s02-the-court-poet) |
| PUR-01-S03 | The Singer of the Western Province | Khar Pat | 3 min | [Open scene](06-SCREENPLAY.md#pur-01-s03-the-singer-of-the-western-province) |
| PUR-01-S04 | Dev's lament for the western province | Khar Pat | 8 min | [Open scene](06-SCREENPLAY.md#pur-01-s04-devs-lament-for-the-western-province) |
| PUR-01-S05 | The province as memory, not verdict | Khar Pat | 2 min | [Open scene](06-SCREENPLAY.md#pur-01-s05-the-province-as-memory-not-verdict) |
| PUR-02-S01 | Rudrai — Pride | Savan Dungar | 6 min | [Open scene](06-SCREENPLAY.md#pur-02-s01-rudrai-pride) |
| PUR-02-S02 | Nimri Ghat — Envy | Savan Dungar | 6 min | [Open scene](06-SCREENPLAY.md#pur-02-s02-nimri-ghat-envy) |
| PUR-02-S03 | Dhuvar — Wrath | Savan Dungar | 7 min | [Open scene](06-SCREENPLAY.md#pur-02-s03-dhuvar-wrath) |
| PUR-02-S04 | Baval Dhaar — Sloth | Savan Dungar | 4 min | [Open scene](06-SCREENPLAY.md#pur-02-s04-baval-dhaar-sloth) |
| PUR-02-S05 | Kansari Kot — Avarice and Prodigality | Savan Dungar | 6 min | [Open scene](06-SCREENPLAY.md#pur-02-s05-kansari-kot-avarice-and-prodigality) |
| PUR-02-S06 | Amrai — Gluttony | Savan Dungar | 5 min | [Open scene](06-SCREENPLAY.md#pur-02-s06-amrai-gluttony) |
| PUR-02-S07 | Sanjh Dari — Borrowed Identity | Savan Dungar | 5 min | [Open scene](06-SCREENPLAY.md#pur-02-s07-sanjh-dari-borrowed-identity) |
| PUR-02-S08 | Virgil's farewell | Savan Dungar | 5 min | [Open scene](06-SCREENPLAY.md#pur-02-s08-virgils-farewell) |
| PUR-03-S01 | Beatrice at the garden threshold | Vasantara | 4 min | [Open scene](06-SCREENPLAY.md#pur-03-s01-beatrice-at-the-garden-threshold) |
| PUR-03-S02 | The two streams | Vasantara | 7 min | [Open scene](06-SCREENPLAY.md#pur-03-s02-the-two-streams) |
| PUR-03-S03 | Gayatri's memory | Vasantara | 7 min | [Open scene](06-SCREENPLAY.md#pur-03-s03-gayatris-memory) |
| PAR-01-S01 | Sphere 1 — The Moon: Imperfect Courage | Taraval | 5 min | [Open scene](06-SCREENPLAY.md#par-01-s01-sphere-1-the-moon-imperfect-courage) |
| PAR-01-S02 | The Teacher Poet | Taraval | 7 min | [Open scene](06-SCREENPLAY.md#par-01-s02-the-teacher-poet) |
| PAR-01-S03 | Sphere 2 — Mercury: Measured Ambition | Taraval | 4 min | [Open scene](06-SCREENPLAY.md#par-01-s03-sphere-2-mercury-measured-ambition) |
| PAR-01-S04 | Sphere 3 — Venus: Transformed Passion | Taraval | 6 min | [Open scene](06-SCREENPLAY.md#par-01-s04-sphere-3-venus-transformed-passion) |
| PAR-02-S01 | Sphere 4 — The Sun: The Two Garlands | Sukhavan | 6 min | [Open scene](06-SCREENPLAY.md#par-02-s01-sphere-4-the-sun-the-two-garlands) |
| PAR-02-S02 | The Reforming Lexicographer | Sukhavan | 4 min | [Open scene](06-SCREENPLAY.md#par-02-s02-the-reforming-lexicographer) |
| PAR-02-S03 | Sphere 5 — Mars: The Ancestor | Sukhavan | 13 min | [Open scene](06-SCREENPLAY.md#par-02-s03-sphere-5-mars-the-ancestor) |
| PAR-02-S04 | Sphere 6 — Jupiter: The Unlikely Just | Sukhavan | 5 min | [Open scene](06-SCREENPLAY.md#par-02-s04-sphere-6-jupiter-the-unlikely-just) |
| PAR-02-S05 | Sphere 7 — Saturn: The Contemplatives | Sukhavan | 3 min | [Open scene](06-SCREENPLAY.md#par-02-s05-sphere-7-saturn-the-contemplatives) |
| PAR-02-S06 | Sphere 8 — The Fixed Stars: The Three Quiet Tests | Sukhavan | 4 min | [Open scene](06-SCREENPLAY.md#par-02-s06-sphere-8-the-fixed-stars-the-three-quiet-tests) |
| PAR-03-S01 | The Primum Mobile | Antar Pol / Anant Aangan | 3 min | [Open scene](06-SCREENPLAY.md#par-03-s01-the-primum-mobile) |
| PAR-03-S02 | Anant Aangan — The reunion | Antar Pol / Anant Aangan | 15 min | [Open scene](06-SCREENPLAY.md#par-03-s02-anant-aangan-the-reunion) |

**Total: 61 dramatic scene units.** The two ending scenes are mutually exclusive and are not added together in the 310-minute expected route.

A level section may link to more than one screenplay scene if optional and main-path scenes are separate. Do not place a dialogue block inside this document.

# 6. Spatial grammar

## 6.1 Main path

Every level must have a legible critical route. Use architecture, lighting, silhouette, sound and material contrast to suggest direction. Do not rely on constant quest markers.

## 6.2 Optional spaces

Optional spaces may be suggested by:
- A visible but inaccessible doorway.
- A branch from the main route.
- A sound source.
- A change in light, material or floor pattern.
- An object arrangement that invites inspection.
- A character whose activity reveals a nearby space.
- A document that gives the player a reason to investigate.

Essential controls and required puzzle instructions must not be hidden behind obscure pixel hunting.

## 6.3 Verticality

Use stairs, terraces, bridges, ledges, overlooks and winding routes to express the journey. Avoid precision platforming. Vertical progress must be visible enough for the player to understand their movement through Savan Dungar.

## 6.4 Landmarks

Every level needs one primary visual landmark and a small number of secondary landmarks. Landmarks should support orientation and create memorable compositions without becoming floating quest markers.

# 7. Interaction and puzzle authoring

Every interactable object must have:
- Stable object ID.
- Scene and parent level.
- Object type and affordance.
- Player approach direction and interaction distance.
- Line-of-sight and visibility requirements.
- Pickup, carry, rotate, place, operate and drop permissions.
- Persistence behaviour after level transitions.
- Associated puzzle or narrative state.
- Animation and audio requirements.
- Reset and recovery behaviour.

## 7.1 Physical object placement

- Place pickup objects on reachable surfaces with enough player clearance.
- Avoid ordinary movement collisions between carried objects and nearby geometry.
- Provide clear, stable placement surfaces for puzzle objects.
- Prevent physics from pushing essential items into inaccessible spaces.
- Use snap points for precision placement.
- Test object restoration after save/load and scene transitions.

## 7.2 Reusable puzzle families

1. Find and activate.
2. Rotate and align.
3. Weight or pressure.
4. Sequence activation.
5. Light redirection.
6. Symbol or pattern arrangement.
7. Multi-stage mechanism.

Introduce one principal idea at a time. Multi-stage puzzles may combine established mechanics.

## 7.3 Diegetic clue placement

The primary clue must be within the same spatial cluster as the puzzle or in a nearby discoverable space. Optional clues deepen interpretation. Do not require an unrelated symbol from a distant chapter unless the connection is deliberately reinforced.

A guide may offer a contextual hint but must not solve the puzzle immediately.

# 8. Realm and chapter layout briefs

## 8.1 PRO-01 — The Last Room

**Screenplay:** [PRO-01 — The Farewell](06-SCREENPLAY.md#pro-01-the-farewell)  
**Purpose:** Establish Dev and Gayatri's relationship, Gayatri's knowledge of his failures, her offer to accompany him and his refusal.

**Spatial design**
- Small, intimate room with recognisable domestic objects.
- The focal conversation area is visible from the entrance.
- The departure threshold is visible before the scene ends.
- Objects should suggest shared life, not a gallery of sentimental collectibles.
- No combat, puzzle or intrusive configuration menu during the emotional centre.

**Required interactions**
- Approach Gayatri.
- Complete the central conversation.
- Optional inspection of one or two meaningful personal objects.
- Leave through the threshold.
- Trigger player customisation for the lower guide at the appropriate later moment.

**Progression:** Dev leaves the room and enters Kajalvan.

## 8.2 INF-01 — Kajalvan, Saankri Pol and Nirvar Aangan

**Dantean coverage:** Dark Wood, guide arrival, Vestibule, Gate, river crossing and Limbo.  
**Screenplay:** [INF-01](06-SCREENPLAY.md#inf-01-kajalvan-saankri-pol-and-nirvar-aangan)

**Spatial design**
- Kajalvan is built from bent signposts, dead branches, cables and fragments of old public notices.
- A bright hill is visible but unreachable through the opening route.
- Three threatening silhouettes block the path. They are not boss fights.
- Saankri Pol is an endless tiled lobby with a blank luminous banner and brass flies.
- Aakhri Deorhi stands at the end of the lobby.
- The river crossing is a short traversal sequence.
- Nirvar Aangan is a twilight courtyard-library with readable books and quiet alcoves.

**Required interactions**
- Move through the first environment and approach the lower guide.
- Complete the player customisation interaction: portrait image, crop and displayed name.
- Observe the Banner-Chasers.
- Cross the gate and reach the Ferryman.
- Complete the short river crossing.
- Explore the courtyard-library and continue.

**Optional discoveries**
- A notice with an erased signature.
- A book whose title has been removed but whose pages remain.
- A personal object belonging to an unnamed teacher.

**Puzzle / interaction**
- The first gate route is opened by observing the banner's movement and finding the physical mechanism that releases the latch. Keep the tutorial diegetic.

**Progression:** The route into Rangmahal opens.

## 8.3 INF-02 — Rangmahal and Chulha Bazaar

**Dantean coverage:** Circles 2 and 3.  
**Screenplay:** [INF-02](06-SCREENPLAY.md#inf-02-rangmahal-and-chulha-bazaar)

**Spatial design**
- Rangmahal is a storm of posters, glowing portraits, stadium sound and public screens.
- Wind direction changes with the player's gaze and proximity to the central portrait.
- Sheltered structures create a readable crossing route.
- Chulha Bazaar is a freezing rain of soot and wet paper.
- Golden plates and abundance sit physically above the ration queue.
- White ration bags bear a fictional smiling insignia of the Riti.

**Required interactions**
- Read the pattern of gusts and cross between sheltered structures.
- Encounter the Lovers of Rangmahal, a fictional pair.
- Find Piuba in the queue.
- Inspect the ration bag and its damaged seam.
- Complete the main route regardless of whether the player helps.

**Optional interaction**
- Help Piuba recover a spilled ration bag.
- The act records `helped_piuba`; it does not produce a public morality message.

**Historical memory controls**
- Do not place real 2002 imagery in this chapter.
- Do not imply that ration recipients are condemned.
- Keep the ration scene about hunger, public categorisation and the limits of Dev's essay.

**Progression:** The route opens toward Lohar Maidan.

## 8.4 INF-03 — Lohar Maidan and Kansar Nala

**Dantean coverage:** Circles 4 and 5.  
**Screenplay:** [INF-03](06-SCREENPLAY.md#inf-03-lohar-maidan-and-kansar-nala)

**Spatial design**
- Lohar Maidan contains two enormous containers shaped like ports, power stations and towers.
- Two merchant-princes push against each other while anonymous clerks feed blank promissory slips into a furnace.
- The player crosses through freight locks, counterweights and safe stepping surfaces.
- Kansar Nala is a dark waterway beneath a rusted bridge.
- Angry figures repeat slogans into glowing mirrors; sullen figures remain beneath the waterline.

**Required interactions**
- Operate freight locks and counterweights.
- Observe the relationship between the two containers.
- Cross the canal by operating sluice gates and using safe platforms.
- Listen to the Canal Voice, whose cadence echoes Dev's older public rhetoric.

**Optional discovery**
- A ledger connecting a public contract to both merchant houses.
- A worker's note about the maintenance that keeps the system moving.

**Progression:** The passage opens to Rakhkot.

## 8.5 INF-04 — Rakhkot ke Garbh

**Dantean coverage:** Circle 6, Heresy.  
**Screenplay:** [INF-04](06-SCREENPLAY.md#inf-04-rakhkot-ke-garbh)

**Spatial design**
- The larger Rakhkot complex is a fortress of stone, iron and old administrative architecture.
- Rakhkot ke Garbh consists of stone tombs with fire visible through their openings.
- Each chamber has a different public inscription, but the people inside cannot be reduced to those inscriptions.
- Giridhar's conversation space has a clear exit and a visible fragment of the dossier.

**Required interactions**
- Enter the vault.
- Speak with Giridhar.
- Inspect the dossier fragment.
- Offer the optional question about Giridhar's son.
- Record whether Dev acknowledges harm, shifts blame or becomes defensive.

**Optional discovery**
- A personal note from Dev and Giridhar's former intellectual friendship.

**Progression:** The route into Tridhar Ghati opens. Giridhar must not forgive Dev or disclose the son's fate.

## 8.6 INF-05 — Tridhar Ghati

**Dantean coverage:** Circle 7, Violence.  
**Screenplay:** [INF-05](06-SCREENPLAY.md#inf-05-tridhar-ghati)

**Spatial design**
- Three connected belts with distinct movement rules.
- Lohit Ghat contains a boiling river and Rakhwal enforcers in plain, matching sashes.
- Magistrates watch from balconies but do not intervene.
- Kantar Van is a forest of thorn-like trees bearing stripped record fragments.
- Rakhpaat is a broad ash-covered plain under a rain of fire.

**Required interactions**
- Cross Lohit Ghat using cover, a timed crossing or a pressure mechanism.
- Recover a paper from Kantar Van and return it to the relevant tree.
- Meet Brijeshwar in Rakhpaat.
- Allow the player to leave his encounter without a rescue or boss fight.

**Threat rule**
- Only one short mandatory threat encounter.
- Combat may be a limited escape action, not the expected solution.

**Progression:** A descent opens into Bhitar Kot.

## 8.7 INF-06 — Bhitar Kot

**Dantean coverage:** Circle 8, Fraud and all ten trenches.  
**Screenplay:** [INF-06](06-SCREENPLAY.md#inf-06-bhitar-kot)

**Spatial design**
Bhitar Kot is one connected subterranean city. Each trench is a short space with a distinct rule and visual identity. The player should understand the city's administrative continuity even as each office performs a different kind of fraud.

| Trench | Canonical section | Spatial mechanic / visual rule |
|---:|---|---|
| 1 | Rangrez Chowk | Public praise and outrage sold as interchangeable commodities |
| 2 | Bhadra Kothi | Inverted ceremonial shafts; Mahant Bhanudaas appears |
| 3 | Ravayat Daptar | Records and figures physically turned backwards |
| 4 | Kalbeli Kacheri | Black tar freezes accounts, hearings and movement |
| 5 | Manak Mahal | Gilded robes contain heavy lead; sealed evidence cannot be opened |
| 6 | Dohra Bhandar | Auditors and brokers exchange identities among shell-house ledgers |
| 7 | Vag Dalan | Persuasive flames carry promises of a golden age |
| 8 | Janjal Gali | Rumour-makers carry their own slogans as lanterns |
| 9 | Sanad Kothi | Uncomfortable facts receive a COUNTERFEIT stamp and are routed to an incinerator |
| 10 | Janmela Chowk | Ceremonial tally hall whose result is written before the doors open |

**Required interactions**
- Trace a file through several offices.
- Manipulate a multi-stage routing mechanism.
- Inspect the appointment ledger and contract register at Bhadra Kothi.
- Find the complete copy of Dev's dossier and its missing page.
- Choose to open the full archive, take the page privately or destroy the file.

**Western Province historical archive**
- A side chamber contains records that evoke the 2002 rupture and its aftermath.
- Evidence is arranged as petitions, relief registers, address changes, hearing notices, rehabilitation files and public statements.
- Include an optional encounter with the Woman with the Petition, a fictional composite inspired by the public history of long-running survivor advocacy.
- The room must not recreate violence. It contains paperwork, traces of absence and the persistence of people seeking answers.
- A wall timeline provides clues to the 2003 investment summit, 2014 transfer from state to national office, 2015 reservation agitation, 2016 Una protests and Dalit mobilisation, the 2017 and 2022 election results, and 2026 budget documents.

**Historical reference props**
- Use dated material, not real party logos.
- A public banner may show a long-serving provincial head leaving for national office in 2014, using only public career chronology.
- The election archive may include a small printed seat tally: 99 and 77 in one result; 156, 17 and 5 in a later result.
- Development archive material must distinguish actuals, nominal values and budget projections.
- Do not invent a quote for any recognisable real person.

**Progression**
The main route opens only after the player traces the dossier. The three archive choices affect later dialogue and ending logic but must not block movement through the game.

## 8.8 INF-07 — Neel Sar

**Dantean coverage:** Circle 9, Treachery.  
**Screenplay:** [INF-07](06-SCREENPLAY.md#inf-07-neel-sar)

**Spatial design**
- A vast silent frozen lake.
- No flames, crowd noise or ordinary enemy encounters.
- At the centre stands a frozen mirror-statue with three brass wings.
- Its reflective faces distort Truth, Mercy and Agency.
- The player's missing-page object is readable and stable throughout the sequence.

**Required interactions**
- Navigate the ice.
- Recover and carry the missing page across the lake.
- Encounter the Daftari voice.
- Complete the sequence with the record still in the player's physical inventory.

**Progression:** The ice gives way to the exit path beneath the mountain.

## 8.9 PUR-01 — Khar Pat

**Dantean coverage:** Ante-Purgatory and the Sordello political lament function.  
**Screenplay:** [PUR-01](06-SCREENPLAY.md#pur-01-khar-pat)

**Spatial design**
- Salt flats, tide pools, a broken landing and wind-worn structures.
- A small group of people wait near the ascent route.
- A former editor carries letters and petitions in an oilcloth bundle.
- The Court Poet and Singer of the Western Province occupy a modest performance space, not a throne or formal court.

**Required interactions**
- Walk with the former editor.
- Carry a bundle of letters across the shore.
- Encounter the Court Poet and Singer.
- Trigger Dev's questions about the western province.
- Activate a series of memory displays that show the 2002–2026 timeline through objects and environmental records.

**Historical memory installation**
1. A train-carriage memorial and damaged neighbourhood register recall the 2002 rupture and its aftermath. Do not recreate the event as a playable spectacle.
2. A trade-summit invitation and industrial map point to the investment narrative from 2003.
3. A pair of public-office banners record the 2014 state-to-national transition.
4. A youth rally notice and reservation memorandum evoke the 2015 agitation.
5. A protest march record and court notice evoke Una and Dalit mobilisation in 2016.
6. Two election tally boards evoke 2017 and 2022.
7. A current budget sheet and infrastructure proposal place the scene in the 2026 horizon.

**Progression**
The poet's recognition of Dev's regional speech triggers the homeland lament. The scene ends with the route to Savan Dungar opening. The player should not be required to agree with the poet to proceed.

## 8.10 PUR-02 — Savan Dungar

**Dantean coverage:** All seven terraces.  
**Screenplay:** [PUR-02](06-SCREENPLAY.md#pur-02-savan-dungar)

**Spatial design**
- A winding climb with visible vertical progress.
- Each terrace has a separate spatial and gameplay rule.
- The mountain shifts from grey mist to warm dawn.
- A sheltered rest area separates the most physically demanding traversal segments.
- The route can be read without quest markers.

### Terrace sequence

| Terrace | Place | Theme | Required gameplay |
|---:|---|---|---|
| 1 | Rudrai | Pride | Lift and place heavy stones without restoring the essayist's self-promoting inscription |
| 2 | Nimri Ghat | Envy | Move two objects from opposing sides into a shared resting place; remove faction marks |
| 3 | Dhuvar | Wrath | Navigate smoke and a low wall; encounter Manish Lodhi |
| 4 | Baval Dhaar | Sloth | Follow a narrow ridge while runners repeat failed attempts to wait for a safer moment |
| 5 | Kansari Kot | Avarice and prodigality | Redistribute weights among containers without creating a new hoard |
| 6 | Amrai | Gluttony | Cross an orchard whose fruit remains unreachable until the player stops following false signs and observes the water route |
| 7 | Sanjh Dari | Lust / borrowed identity | Cross a wall of flame while leaving behind factional labels and public titles |

**Optional encounters**
- A short meeting with the Bent-Boulder Essayist.
- The two former rivals at Nimri Ghat.
- The Runner at Baval Dhaar.
- The Broker at Kansari Kot.
- The Critic at Amrai.

**Progression**
Virgil reaches the edge of his guidance. At the summit threshold, he leaves Dev to continue with Beatrice.

## 8.11 PUR-03 — Vasantara

**Dantean coverage:** Earthly Paradise and guide transition.  
**Screenplay:** [PUR-03](06-SCREENPLAY.md#pur-03-vasantara)

**Spatial design**
- A wind-swept courtyard with open sky and restrained vegetation.
- Two clear streams, Nirjari and Smarai, cross the same garden without merging into one.
- A memory or echo of Gayatri appears in a quiet space.
- Beatrice appears at the upper path.
- The scene must be quiet and not feel like a reward chamber.

**Required interactions**
- Meet Beatrice and complete player customisation.
- Observe the two streams.
- Choose to drink from Nirjari, Smarai or both.
- Record the choice for later dialogue tone.
- Continue upward.

**Progression**
The route to Taraval opens. No choice here can erase Dev's earlier harm.

## 8.12 PAR-01 — Taraval

**Dantean coverage:** Spheres 1–3.  
**Screenplay:** [PAR-01](06-SCREENPLAY.md#par-01-taraval)

**Spatial design**
- A luminous route of translucent surfaces, quiet courtyards and increasingly open geometry.
- Sphere 1 (Moon) contains a classroom and a file corridor.
- Sphere 2 (Mercury) contains a modest civic repair site, water line and schoolyard.
- Sphere 3 (Venus) is warm and rose-coloured without becoming a romance set.

**Required interactions**
- Encounter the Teacher Poet in the classroom.
- Inspect a form signed by the Moon Clerk.
- Observe the small administrator's repairs.
- Encounter the Princess Singer and two former firebrands.
- Continue without a conventional combat or boss event.

**Progression**
The three spaces connect into the rotating garlands of Sukhavan.

## 8.13 PAR-02 — Sukhavan

**Dantean coverage:** Spheres 4–8.  
**Screenplay:** [PAR-02](06-SCREENPLAY.md#par-02-sukhavan)

**Spatial design**
- A sequence of spaces connected through light, rotation and changes in scale.
- Sphere 4 (Sun) is two rotating intellectual garlands with an open central axis. The Weaver's appearance is integrated into a working loom and the scholars' conversation.
- Sphere 5 (Mars) is a cross-shaped constellation and a place for the Ancestor's long conversation about the western province.
- Sphere 6 (Jupiter) is a great balance of light populated by ordinary souls, including Piuba.
- Sphere 7 (Saturn) is a ladder of quiet glass that lets the player look back at Avarta.
- Sphere 8 (Fixed Stars) is a dark open space with three quiet points of light.

**Required interactions**
- Align the two garlands while preserving their distinct patterns.
- Meet the Weaver and the two scholars.
- Meet the Ancestor and complete the regional inheritance conversation.
- Encounter Manish and Piuba in their changed context.
- Climb the glass ladder.
- Answer the three quiet questions.

**Optional discoveries**
- Narmad-inspired lexicographer's notebook with a Gujarati word list.
- A map of the western province showing how administrative boundaries and regional memory differ.
- A small personal object from one of the ordinary souls in Jupiter.

**Progression**
The light at the end of the Fixed Stars opens the route to Antar Pol.

## 8.14 PAR-03 — Antar Pol and Anant Aangan

**Dantean coverage:** Primum Mobile and Empyrean.  
**Screenplay:** [PAR-03](06-SCREENPLAY.md#par-03-antar-pol-and-anant-aangan)

**Spatial design**
- Antar Pol is a final threshold with no visible verdict or institutional seal.
- The Primum Mobile is an observational space built around a point of light and nine rings.
- Anant Aangan resembles the prologue room without duplicating its layout.
- Gayatri stands in the room.
- Remove inventory, journal and standard interaction prompts from the final reunion.

**Required interactions**
- Observe the point of light and allow the camera to complete its movement.
- Enter Anant Aangan.
- Approach Gayatri.
- Complete the final authored reunion.
- Resolve the fall or embrace ending from narrative state and final interaction.

**Progression**
End the game. Do not add an epilogue explaining which ending is cosmically correct.

# 9. Scene and interaction record templates

## 9.1 Interactable object record

| Field | Requirement |
|---|---|
| Object ID | Stable unique identifier |
| Scene ID | Parent scene |
| Object type | Pickup, carry, rotate, place, operate, inspect |
| Initial transform | Authored position and rotation |
| Interaction radius | Tested reach |
| Line of sight | Required visibility |
| Persistence | Save, scene transition and reset behaviour |
| Narrative effect | Dialogue, discovery or state flag |
| Puzzle dependency | Required condition |
| Recovery | How the object can be restored if displaced |

## 9.2 Puzzle record

| Field | Requirement |
|---|---|
| Puzzle ID | Stable unique identifier |
| Location | Named room or area |
| Narrative purpose | Why the puzzle exists |
| Initial state | Object and mechanism positions |
| Clue location | Player-visible source |
| Optional hint | Character or journal hint |
| Required actions | Physical player verbs |
| Validation | Completion conditions |
| Reset | Reset and failure behaviour |
| Completion event | State change and result |
| Expected time | Tested completion range |
| Accessibility | Reach, visual and input considerations |

# 10. Discoveries and historical objects

Discoveries should be meaningful rather than numerous. Categories include personal letters, civic notices, records, testimony, maps, public speeches, material objects, photographs and environmental evidence.

Historical objects from the western province should be staged as an archive, not as a collectible chronology. Each item must answer at least one question:
- Whose life does this record concern?
- Who created it?
- What does it omit?
- Is it a public claim, a private account, a legal record or a budget estimate?
- What changed between the date of the event and the date of the document?

Do not use real party logos, corporate marks or identifiable contemporary religious insignia. Public figures may be recognisable through dated career details and public documents, but no invented private speech is permitted.

# 11. Save, checkpoint and state persistence

Save behaviour must preserve:
- Important physical object positions.
- Puzzle states.
- Evidence and discoveries.
- Dialogue decisions and branch flags.
- Player-selected guide portraits and displayed names.
- Historical archive choices.
- Ending condition events.

Checkpoint placement should avoid forcing the player to replay long conversations after a technical failure. The final reunion should resume cleanly without duplicating the kiss or re-running the preceding dialogue.

# 12. Performance, accessibility and readability

- Maintain stable interaction distance across levels.
- Ensure carried objects remain readable against the background.
- Do not make essential clues depend only on colour.
- Provide captions for all spoken dialogue, including poetry and public-address fragments.
- Original-language poetry should include an optional translation display, not force an English subtitle over the performance timing.
- The player may replay discovered poetry through the journal if the scene permits.
- Avoid excessive camera shake, flashing screens and motion effects.
- Threats must have clear safe routes and recovery.
- No required puzzle should depend on hearing a sound without a visual cue.

# 13. Greybox and validation order

1. Build a ten-minute interaction prototype with player movement, dynamic camera, three physical objects, pickup/carry/rotate/place/drop, one puzzle, an event trigger and save/reload persistence.
2. Greybox PRO-01 and INF-01 to validate the emotional transition into movement and the first guide interaction.
3. Greybox INF-02 to validate the wind mechanic and physical ration interaction.
4. Greybox INF-06 to validate multi-room state persistence and document routing.
5. Greybox PUR-02 to validate traversal and reuse of puzzle components across terraces.
6. Greybox PAR-01 through PAR-03 to validate light, scale and the final uninterrupted cinematic.
7. Profile all scenes on the target hardware tiers.

# 14. Playtest questions

- Can players understand the critical path without constant quest markers?
- Do physical objects remain controllable and recoverable?
- Are required clues discoverable without pixel hunting?
- Does the player understand that Piuba's ration-line appearance is a staged memory rather than a condemnation?
- Do players understand Dev's responsibility without assuming he caused the entire political system?
- Does the western province history feel like a lived regional memory rather than a lecture?
- Are historical clues recognisable without requiring prior political knowledge?
- Do players who miss the references still understand the emotional and narrative purpose?
- Are the seven terraces varied enough despite shared mechanics?
- Does the final reunion feel intimate after the large-scale journey?

# 15. Creator-approved character staging register

| Character / role | Scene placement | Level-design requirement |
|---|---|---|
| Dev | All scenes | No player choice may rewrite his established central harm |
| Gayatri | PRO-01, PUR-03 memory, PAR-03 | Final scene must remain uncluttered |
| Virgil | INF-01 through PUR-02 | Player customisation is a portrait and name only |
| Beatrice | PUR-03 onward | Separate model and customisation from Virgil |
| Brijeshwar Lahiri | INF-05, Rakhpaat | Non-combat confrontation |
| Giridhar Lakshmipati | INF-04, Rakhkot ke Garbh | No forgiveness branch or son's fate reveal |
| Piuba | INF-02, PAR-02 | Ration-line scene is a staged memory; later appearance is her soul |
| Manish Lodhi | PUR-02, Dhuvar; PAR-02, Mars | Distinguish systemic pressure from erased agency |
| Mahant Bhanudaas | INF-06, Bhadra Kothi and Janmela Chowk | Fictional individual, no identifiable real likeness |
| Daftari | INF-06, INF-07 | Procedural institutional voice, not Bhanudaas |
| Court Poet | PUR-01, Khar Pat | Multilingual poetic cameo; original pastiche only |
| Singer of the Western Province | PUR-01, Khar Pat | Triggers the western-province lament |
| Weaver | INF-01 or PAR-02 | Mixed vernacular poetic register |
| Princess Singer | PAR-01, Venus | Rajasthani/Braj-inspired original verse |
| Teacher Poet | PAR-01, Moon | Marathi classroom encounter |
| Reforming Lexicographer | PAR-02, Mars or regional archive | Gujarati manuscript and word list |
| Ancestor | PAR-02, Mars | Fictional composite; no direct real-person dialogue |
| Woman with the Petition | INF-06 archive | Composite, testimony-led and respectful |
| Young Convenor | INF-06 archive | Composite reference to the reservation agitation |
| Lawyer from the Cattle Road | INF-06 archive | Composite reference to the Una mobilisation |

## 15.1 Continuity rules for level authors

- Do not add a new historical name or real-world logo to a prop without creator approval.
- Do not turn public tragedy into a combat arena or collectible challenge.
- Do not add dialogue to this document.
- Use the exact Screenplay scene ID for every conversation trigger.
- If a dialogue branch changes a physical interaction, record the state dependency here and in the Screenplay.
- Use only approved Avartan place names in player-facing signage.
- Keep the Dantean circle, terrace and sphere identifiers in production metadata.

---

**End of Level Design Document. Version 2.0.**
