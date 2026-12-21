# The Weight of Heaven
## Level Design Document: World Structure, Locations, Interactions and Progression

**Document:** WH-LD-001  
**Version:** 1.0  
**Status:** Structural level-design baseline  
**Companion:** SRS WH-SRS-001 and Narrative WH-NAR-001

---

## 1. Purpose

This document translates the narrative and gameplay direction into a playable world structure. It defines the intended progression through the realms, spatial principles, encounter types, object placement conventions, puzzle placement, optional discoveries and level-to-level transitions.

This is a structural baseline, not a final coordinate-level map. Exact coordinates, prop transforms, final room dimensions and every individual collectible must be authored in Godot/Blender greyboxes and approved through playtesting. Unapproved story details must remain placeholders.

## 2. Level design pillars

1. Every space must support a clear player activity: navigate, observe, investigate, interact, solve, converse or confront.
2. Exploration must be rewarding without requiring the player to search every corner.
3. Physical objects must have clear spatial affordances.
4. Puzzle clues must be diegetic and placed where players can reasonably notice them.
5. Main-path readability must coexist with optional discoveries.
6. Encounters should reveal character and world, not simply interrupt movement.
7. The three realms must have distinct spatial and visual identities.
8. The game must remain under five hours for a typical first playthrough.
9. Reuse mechanics, not entire level layouts. Each level should feel authored.
10. Avoid combat-heavy pacing.

## 3. World structure and progression

The game is structured as a focused sequence of authored spaces across three realms, connected by short transitions and narrative scenes.

### 3.1 High-level route

Prologue: The threshold and the wife's offer  
→ Inferno: descent and encounters with consequence  
→ Purgatorio: ascent, effort and changed conduct  
→ Paradiso: perception, return and final reunion  
→ Ending: remaining or falling

The precise number of levels and names remain open. The following proposed sequence provides a production scaffold.

### 3.2 Proposed playable chapters

| ID | Proposed chapter | Realm | Primary activity | Target time |
|---|---|---|---|---:|
| P-00 | The Farewell | Threshold/prologue | Narrative and character setup | 20–30 min |
| I-01 | The Descent | Inferno | Orientation and exploration | 15–20 min |
| I-02 | The Record of the Condemned | Inferno | Investigation and physical puzzle | 20–25 min |
| I-03 | The Civic Furnace | Inferno | Political encounter and environmental navigation | 20–25 min |
| I-04 | The Lower Passage | Inferno | Threat avoidance and culmination | 20–25 min |
| P-01 | The Ascent | Purgatorio | Traversal and reorientation | 15–20 min |
| P-02 | The Broken Terrace | Purgatorio | Physical puzzles and repair | 20–25 min |
| P-03 | The House of Testimony | Purgatorio | Character choices and investigation | 20–25 min |
| P-04 | The Open Ridge | Purgatorio | Optional encounters and act culmination | 20–25 min |
| H-01 | The Luminous Approach | Paradiso | Observation and spatial puzzles | 15–20 min |
| H-02 | The Ordered Garden | Paradiso | Revisiting motifs and narrative consequences | 20–25 min |
| H-03 | The Last Threshold | Paradiso | Final progression and reunion | 25–30 min |

These chapter names and counts are proposed scaffolding, not immutable canon. Consolidate or split levels if playtesting shows that the pacing is better served by fewer spaces.

## 4. Spatial grammar

### 4.1 Main path

Every level needs a legible critical path. Use architecture, lighting, silhouette, material contrast and composition to suggest direction. Do not rely on constant quest markers.

### 4.2 Optional spaces

Optional spaces should be discoverable through:
- A visible but inaccessible doorway.
- A path that branches from the main route.
- A sound source.
- A change in light or material.
- An object arrangement that invites inspection.
- An NPC whose conversation suggests a nearby place.
- A document or clue that gives a reason to investigate.

Optional spaces should not hide essential controls or required puzzle instructions behind obscure pixel hunting.

### 4.3 Verticality

Use stairs, terraces, bridges, ledges and overlooks to create a sense of journey. Traversal should be authored and readable. Avoid requiring precision platforming.

### 4.4 Landmarks

Each level should contain one primary visual landmark and a small number of secondary landmarks. Landmarks help players orient themselves and create memorable compositions.

## 5. Interaction placement rules

For every interactable object, level authors must record:
- Stable object ID.
- Scene and parent level.
- Object type.
- Player approach direction.
- Interaction distance.
- Visibility and line-of-sight requirements.
- Whether the object can be picked up, rotated, carried, placed or operated.
- Whether it persists after leaving the level.
- Associated puzzle, discovery or narrative state.
- Any animation or sound requirement.

Important objects must not be hidden behind visual noise. Use framing, contrast, silhouette and placement to make them readable without turning every object into a glowing collectible.

### 5.1 Physical object placement

- Place pickup objects on surfaces with enough clearance for the player to reach them.
- Ensure carried objects do not collide with nearby geometry in ordinary movement.
- Provide clear placement surfaces for puzzle objects.
- Avoid placing essential objects in locations where physics can push them into inaccessible spaces.
- Use stable snap points for precision puzzle placement.
- Test object restoration after save/load and scene transitions.

## 6. Puzzle placement and authoring

Every puzzle must have a level-design record containing:
- Puzzle ID.
- Room or area.
- Narrative purpose.
- Components and their initial positions.
- Player-visible clue locations.
- Optional hint sources.
- Required actions.
- Validation conditions.
- Reset behaviour.
- Completion event.
- Resulting door, bridge, light or narrative change.
- Expected completion time.
- Accessibility and failure considerations.

### 6.1 Puzzle families

Use a small reusable family:
1. Find and activate.
2. Rotate and align.
3. Weight or pressure.
4. Sequence activation.
5. Light redirection.
6. Symbol or pattern arrangement.
7. Multi-stage mechanism.

A puzzle should introduce one principal idea at a time. Multi-stage puzzles may combine previously taught mechanics.

### 6.2 Diegetic clue placement

Place the primary clue within the same spatial cluster as the puzzle or in a nearby discoverable location. Optional clues can deepen interpretation. The player should not need to remember an arbitrary symbol from an unrelated chapter unless the connection is deliberately reinforced.

A guide or NPC may provide a contextual hint, but should not immediately solve the puzzle.

## 7. Collectibles and discoveries

The game should favour meaningful discoveries over large collectible counts.

Discovery categories:
- Documents and letters.
- Personal objects.
- Public records or inscriptions.
- Environmental evidence.
- Optional character memories or testimonies.
- Objects that recontextualise earlier events.

Every discovery must have a stable ID and a journal entry or other documented result. Some discoveries may unlock dialogue topics or clarify a later choice.

Avoid filler collectibles that exist only to increase completion percentage. Do not require every discovery for the main ending.

### 7.1 Easter eggs

Easter eggs should be optional and should not undermine the emotional tone of the main story. Player-created guide names and portraits may create humorous playthrough moments; the game itself should not assume a particular meme or joke.

Any references to other intellectual properties must be reviewed for rights and should not copy protected assets, music, characters or text.

## 8. Realm and chapter layout briefs

The following are proposed layout briefs. They define spatial and gameplay intent without claiming final object coordinates.

### P-00: The Farewell

**Purpose:** Establish the protagonist, his wife, her knowledge and love, her offer to accompany him, and his refusal.

**Spatial design:**
- A small, intimate environment.
- A clear focal space for the conversation.
- A threshold or departure route visible before the scene ends.
- A limited number of meaningful props tied to shared life or memory.

**Required interactions:**
- Approach and speak with the wife.
- Optional inspection of one or more personal objects.
- Dialogue choice or response that communicates the protagonist's refusal.

**Optional discoveries:**
- A personal object or memory that can be revisited later.
- A detail that establishes the wife's independent personality.

**Progression:** The protagonist departs. Guide customisation is introduced at the appropriate authored moment. Do not interrupt the emotional scene with a large configuration menu.

### I-01: The Descent

**Purpose:** Teach movement, camera, interaction and environmental reading without a tutorial wall of text.

**Spatial design:**
- A clear entrance route.
- One safe exploration pocket.
- One visible landmark.
- One simple interactable object.
- A route that descends into the next area.

**Required interactions:**
- Move, inspect and operate one simple object.
- Encounter the first guide.
- Learn the basic interaction prompt through context.

**Optional discovery:** A document or inscription that establishes a detail of the fictional afterlife.

**Progression:** A gate or environmental event opens the descent route.

### I-02: The Record of the Condemned

**Purpose:** Introduce investigation and the discrepancy between public reputation and private conduct.

**Spatial design:**
- A record room, archive, civic chamber or equivalent authored location.
- A central mechanism or blocked route.
- Side alcoves containing testimony or records.
- A clear visual relationship between the archive and the mechanism.

**Required interactions:**
- Inspect records.
- Pick up or move at least one physical object.
- Solve a rotation, sequence or symbol puzzle.
- Trigger a route change.

**Optional discoveries:**
- A contradictory account.
- A personal item associated with a condemned person.
- A record that complicates a respected figure's reputation.

**Progression:** The player opens the passage after understanding or manipulating the archive mechanism.

### I-03: The Civic Furnace

**Purpose:** Introduce the fictional civilisation's political machinery through lived consequences.

**Spatial design:**
- A civic or industrial space with a strong landmark.
- Public messaging or ceremonial architecture.
- Evidence of informal enforcement or social pressure.
- A quieter side route showing the lives of ordinary people.

**Required interactions:**
- Speak with a character or witness.
- Investigate at least one contradiction between public narrative and private evidence.
- Make a choice about disclosure, trust, intervention or departure.

**Optional discoveries:**
- Evidence of corporate and political entanglement.
- A record of selective institutional treatment.
- A personal testimony that complicates the player's assumptions.

**Progression:** The main route opens through an environmental mechanism or a character-driven event. The level must not require the player to agree with a particular political speech.

### I-04: The Lower Passage

**Purpose:** Culminate Inferno's pressure and prepare the transition to Purgatorio.

**Spatial design:**
- More compressed spaces and a threatening route.
- One optional safe observation point.
- One environmental hazard or threat encounter.
- A visible exit landmark.

**Required interactions:**
- Navigate an environmental challenge.
- Resolve one minimal encounter through avoidance, environmental action or limited confrontation.
- Trigger the transition.

**Combat rule:** Combat is exceptional. Do not add repeated enemy waves.

**Progression:** The protagonist exits Inferno with a changed but incomplete understanding of righteousness.

### P-01: The Ascent

**Purpose:** Shift from descent and confinement toward effort and possibility.

**Spatial design:**
- A winding route with visible vertical progress.
- A broad vista.
- A sheltered rest or conversation pocket.
- A traversal obstacle that uses established movement.

**Required interactions:**
- Complete an authored traversal sequence.
- Speak with a character or guide.
- Notice an environmental motif from Inferno in a changed context.

**Optional discovery:** A personal testimony that complicates a prior judgement.

**Progression:** The player reaches the first terrace.

### P-02: The Broken Terrace

**Purpose:** Make physical manipulation and environmental repair central.

**Spatial design:**
- A broken bridge, mechanism or terrace system.
- Several clearly visible components.
- A nearby clue source.
- A safe space for testing object placement.

**Required interactions:**
- Pick up, carry, rotate and place objects.
- Solve a multi-stage environmental mechanism.
- Restore a route or activate a structure.

**Optional discoveries:**
- A record of someone who attempted the repair before.
- A clue that changes the meaning of a previously encountered symbol.

**Progression:** The restored structure opens the route upward.

### P-03: The House of Testimony

**Purpose:** Deepen character relationships and make the protagonist's changed conduct observable.

**Spatial design:**
- A domestic or communal interior.
- Several distinct conversation spaces.
- Objects associated with different lives and accounts.
- A private side room for optional discoveries.

**Required interactions:**
- Speak with multiple characters.
- Inspect personal objects.
- Make at least one decision with a meaningful interpersonal consequence.

**Optional discoveries:**
- Contradictory testimonies.
- A private letter.
- Evidence that someone previously hated or admired is more complex than expected.

**Progression:** A character, discovery or physical mechanism provides access to the next route. Avoid a single mandatory dialogue answer.

### P-04: The Open Ridge

**Purpose:** Conclude Purgatorio and test whether the player's actions have begun to change.

**Spatial design:**
- An exposed, expansive landscape.
- One optional encounter.
- A clear route toward Paradiso.
- A landmark visible from multiple positions.

**Required interactions:**
- Complete a traversal or environmental challenge.
- Resolve a character situation through a meaningful action or refusal.
- Trigger the transition to Paradiso.

**Progression:** The protagonist enters Paradiso with a changed relationship to others, but still believes he does not deserve Heaven.

### H-01: The Luminous Approach

**Purpose:** Establish Paradiso's visual language and introduce perception-based environmental interaction.

**Spatial design:**
- An open, luminous space.
- Strong silhouettes and unusual geometry.
- A simple mechanism that requires observation rather than force.
- A clear landmark toward the next area.

**Required interactions:**
- Observe and manipulate a light, pattern or spatial mechanism.
- Discover a clue that recontextualises an earlier motif.
- Continue toward the inner realm.

**Optional discovery:** A detail about the nature of the afterlife that complicates certainty.

### H-02: The Ordered Garden

**Purpose:** Bring earlier characters, motifs and decisions into a changed context.

**Spatial design:**
- A beautiful but not morally simplistic environment.
- Repeated visual motifs from earlier realms.
- Several optional observation points.
- A central path with one optional branch.

**Required interactions:**
- Resolve a final environmental challenge using familiar mechanics in a new context.
- Encounter a narrative callback.
- Review or confront the accumulated meaning of discoveries.

**Optional discoveries:** A final testimony or object that can deepen the player's interpretation of the protagonist's journey.

**Progression:** The route to the final threshold opens.

### H-03: The Last Threshold

**Purpose:** Deliver the reunion and the two endings.

**Spatial design:**
- Minimal distraction.
- A clear approach to the wife.
- A composed space for dialogue and the kiss.
- No conventional puzzle or combat interruption.

**Required interactions:**
- Approach the wife.
- Allow the authored reunion scene to play.
- Preserve the same emotional core across both endings.

**Ending resolution:**
- Evaluate the documented ending conditions.
- If the optimistic condition is met, the embrace continues and the image fades to white.
- Otherwise, the kiss ends, the protagonist falls into the void and the image fades to black.

The scene must not expose a numerical score or announce a moral grade.

## 9. Encounter design

Encounters are classified by purpose rather than enemy type.

### 9.1 Character encounters

Every major character encounter must specify:
- Character ID.
- Initial location.
- Entry and exit routes.
- What the character wants.
- What the protagonist knows before meeting them.
- What can be discovered.
- Available dialogue and physical choices.
- State changes.
- Whether the character can reappear.

### 9.2 Threat encounters

Threats should be rare. Each threat encounter must document:
- Detection rules.
- Safe routes or cover if applicable.
- Whether combat is possible.
- Environmental alternatives.
- Failure and recovery.
- Whether the encounter is mandatory.

Avoid placing an enemy immediately after every dialogue scene. Combat must not become the default punctuation of the story.

### 9.3 Political/social encounters

Political encounters should be staged through spaces and actions:
- Public squares and official buildings.
- Records and notices.
- Controlled information spaces.
- Informal enforcement or intimidation.
- Private domestic consequences.
- Institutions that appear orderly while producing unequal outcomes.

The player should encounter ordinary people affected by systems, not only officials who explain them.

## 10. Collectible and object register template

Every important object must be recorded in a table or data file with the following fields:

| Field | Description |
|---|---|
| Object ID | Stable unique identifier |
| Name | Player-facing name |
| Level ID | Owning level |
| Location | Room, area or landmark |
| Type | Clue, quest object, physical prop, puzzle component |
| Initial state | Default state |
| Interaction | Inspect, pick up, rotate, place, operate, read |
| Persistence | Whether it survives scene changes and saves |
| Discovery result | Journal entry or state change |
| Narrative link | Associated character, choice or flag |
| Required? | Main path or optional |
| Notes | Animation, audio, collision and placement constraints |

Do not assign final coordinates until a greybox exists. Record meaningful spatial relationships first, then add exact transforms in scene files.

## 11. Progression gates and dependencies

Progression gates should be driven by understandable actions:
- A physical mechanism is operated.
- A puzzle is completed.
- A character encounter is resolved.
- A required discovery is made.
- A traversal route is opened.
- A narrative event changes the world state.

Avoid invisible arbitrary locks. If a route is closed, the player should be able to infer why and identify the relevant interaction or clue.

Optional discoveries should not block the main path unless the level explicitly teaches that requirement.

## 12. Checkpoints and save placement

Place checkpoints:
- Before a significant threat encounter.
- After a long puzzle sequence.
- At major realm transitions.
- Before the final sequence.

Save behaviour must preserve important object positions, puzzle states, discoveries and narrative decisions. Avoid forcing players to replay long conversations after a technical failure.

## 13. Playtime and pacing

Planning target: approximately 3.5–4.5 hours for a typical first playthrough, remaining under five hours.

Do not inflate runtime with empty corridors or repeated puzzle variants. A level is too long if the player repeats an activity without gaining new information, spatial understanding or narrative consequence.

Optional exploration should add depth, not become mandatory padding.

## 14. Greybox and validation requirements

Before final art production, each chapter must have:
- A navigable greybox.
- A tested critical path.
- Verified camera clearance.
- Tested interaction distances.
- Puzzle blockout and clue placement.
- Encounter and NPC staging.
- Checkpoint placement.
- A rough timing pass.
- A performance pass.

The first complete vertical slice should contain one small environment, one physical puzzle, a character interaction and a persistent object state.

## 15. Open level-design questions

The following must be finalised during production:
1. Final number and names of levels.
2. Exact geography and connective topology.
3. Final object and collectible list.
4. Exact puzzle solutions and clue placement.
5. Final NPC locations and encounter scripts.
6. Exact combat encounter count and placement.
7. Final checkpoint positions.
8. Final navigation and traversal dimensions.
9. Realm transition cinematics.
10. Exact ending-scene staging.

---

**End of Level Design Document.**

## 16. Creator-approved character staging register

This register makes the character names and placements consistent with the Narrative Document and Character Sketches. These names are creator-approved and supersede all earlier assistant-proposed names.

| Character | Dantean/source mapping | Level and location | Staging purpose |
|---|---|---|---|
| Dev | Dante | P-00 through all levels | Player-controlled protagonist |
| Gayatri | Gema, creator's mapping | P-00 The Last Room; H-03 Empyrean | Wife; opening offer and final reunion |
| Virgil (customisable) | Virgil | I-01 Dark Wood; Inferno and Purgatorio | Lower-realm guide; player supplies portrait and display name |
| Beatrice (customisable) | Beatrice | P-03 Earthly Paradise; Paradiso | Upper-realm guide; player supplies portrait and display name |
| Brijeshwar Lahiri | Brunetto Latini | I-05 Three Belts, Belt 3 Burning Plain | Admired mentor and confrontation |
| Giridhar Lakshmipati | Guido Cavalcanti | I-04 Flaming Vaults; related records in I-06 | Former friend and intellectual rival; accountability encounter |
| Piuba | La Pia, reinterpreted as the ration-line mother | I-02 Feast of Crumbs; H-02 Sphere 6 Jupiter | Human life behind the ration-programme category; later return without the label |
| Manish Lodhi | Marco Lombardo | Purgatorio Terrace 3 Blind Smoke; H-02 Sphere 5 Mars | Challenges fatalism and explains constrained but real human agency |
| Mahant Bhanudaas | Pope Boniface VIII | I-06 Trench 2 Inverted Office; Trench 10 Grand Tally recording | Religious-political authority who trades sacred legitimacy |

### 16.1 Character continuity rules for level authors

- Piuba's Feast of Crumbs appearance is a remembered or realm-staged echo of a living-world moment. Her later Jupiter appearance is her soul. Do not imply that receiving food under economic pressure is itself a sin.
- Giridhar's encounter is personal as well as political. He and Dev were once friends and intellectual sparring partners. Do not stage the scene as a generic debate with a stranger.
- Brijeshwar's mentor relationship must be visible in blocking and performance. Their exchange is not a boss encounter.
- Manish must distinguish structural pressure from the erasure of individual agency. Do not write him as saying everyone had equal freedom.
- Mahant Bhanudaas is a fictional individual. The level critiques transactional use of authority, not an entire religion or community.
- Virgil and Beatrice are role identifiers only. Their player-selected names and portraits must be persisted locally and substituted into dialogue UI without changing character IDs, conditions or narrative logic.
- Gayatri knows Dev's failings and loves him. The final reunion must not reveal that she was unaware of his past.

### 16.2 Required encounter placements

**P-00 — The Last Room:** Dev and Gayatri's conversation establishes the offer to accompany him and his refusal. Personal objects are optional inspection items.

**I-01 — The Dark Wood:** Virgil customisation occurs at first meeting, without breaking the emotional pace.

**I-02 — The Feast of Crumbs:** Piuba appears in a ration queue. Place the spilled ration bag and neighbour's small parcel within the same interaction cluster so the player's optional act of help is physically legible.

**I-04 — The Flaming Vaults:** Giridhar appears in a contained conversation space with a visible but non-interactive dossier fragment. The player can ask about his son, but must not be offered a resolution or location reveal that the story has not earned.

**I-05 — The Burning Plain:** Brijeshwar stands in a broad ash field, with an optional pause point that lets the player end the conversation without a forced verdict or combat.

**I-06 — The Inverted Office:** Mahant Bhanudaas stands beside the appointment ledger and contract register in Trench 2. Place the inspection objects within reach and avoid hiding the essential evidence behind obscure searching.

**Purgatorio Terrace 3 — The Blind Smoke:** Manish Lodhi stands beside the low wall, with the route ahead partially obscured. Use his dialogue to introduce the player's understanding of constrained choice and personal agency.

**Paradiso Sphere 5 — Mars:** Manish reappears in a changed visual context. His return should be calm and brief, showing that his journey has continued.

**Paradiso Sphere 6 — Jupiter:** Piuba reappears among the Unlikely Just. Her interaction should recall the Feast of Crumbs without implying that she was a condemned soul there.

**H-03 — The Empyrean:** Gayatri appears in the final reunion. No unrelated NPC, puzzle or collectible should interrupt the scene.

