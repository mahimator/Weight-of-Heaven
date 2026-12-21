# The Weight of Heaven
## Software Requirements Specification (SRS)

**Document:** WH-SRS-001  
**Version:** 1.2  
**Status:** Baseline specification for pre-production  
**Project:** Weight-of-Heaven
**Narrative sources:** [Narrative Bible](03-NARRATIVE.md) · [Character Sketches](05-CHARACTER-SKETCHES.md) · [Level Design](04-LEVEL-DESIGN.md) · [Screenplay](06-SCREENPLAY.md) · [Historical Reference Register](07-HISTORICAL-REFERENCE-REGISTER.md) · [Asset Procurement](../assets/procurement.md)  
**Engine:** Godot 4.x  
**Primary language:** GDScript  
**Target platforms:** Windows, macOS, Linux  
**Perspective:** Third-person, dynamically framed  
**Target playtime:** Approximately 5 hours 10 minutes; expected first-playthrough range 5–5 hours 25 minutes  
**Primary audience:** Players who enjoy atmospheric narrative adventures, exploration, environmental storytelling and morally complex choices.

---

## 1. Purpose and scope

This document defines what The Weight of Heaven must do and the technical approach by which it should do it. It is the implementation-facing source of truth for gameplay systems, runtime behaviour, data structures, performance, platform support and acceptance criteria.

The Weight of Heaven is a short, single-player, third-person narrative adventure inspired by Dante Alighieri's public-domain Divine Comedy. The game follows a bereaved man who believes himself unworthy of Heaven and journeys through interpretations of Inferno, Purgatorio and Paradiso for one final opportunity to see his wife. His wife knows his history, loves him, and offers to accompany him wherever his fate leads. He declines her offer and continues alone.

The game is not an action RPG and must not acquire unnecessary RPG systems. Exploration, physical interaction, investigation, environmental puzzles and narrative decisions are the primary activities. Combat is minimal and exceptional.

### 1.1 Product goals

1. Deliver a complete, coherent first playthrough of approximately 5 hours 10 minutes, with a normal expected range of 5 to 5 hours 25 minutes before optional discoveries.
2. Make exploration mechanically engaging rather than relying on continuous dialogue or walking.
3. Make the environment a source of information, puzzle clues and narrative meaning.
4. Support meaningful choices without reducing morality to a simplistic good/evil score.
5. Preserve player decisions, discoveries, puzzle states and important physical object states.
6. Establish a recognisable PS1 / PSX-inspired low-poly visual identity with vibrant contemporary lighting, fluid animation and an optional CRT presentation mode.
7. Ship playable builds for Windows, macOS and Linux from a macOS Apple Silicon development environment.
8. Keep the codebase modular and approachable for code-first AI-assisted development without autonomous computer-control agents.

### 1.2 Non-goals

The following are explicitly outside the intended scope unless separately approved:
- Open-world structure or procedural world generation.
- Multiplayer, online co-op or competitive modes.
- Loot rarity, crafting economies, character classes or extensive equipment progression.
- Large weapon catalogues, combo trees or skill trees.
- Photorealistic rendering.
- Fully simulated physics for every world object.
- Mandatory online services or cloud accounts.
- Generative AI runtime features.
- A morality meter that tells players whether a choice is good or evil.
- A requirement that players complete every optional conversation or collectible to understand the main story.

## 2. Product vision and design constraints

### 2.1 Core experience

The player explores a stylised afterlife as a physically present protagonist. They move through authored spaces, inspect and manipulate objects, solve environmental challenges, encounter characters, make decisions and uncover evidence that complicates their assumptions about righteousness.

The three realms must have distinct visual and experiential identities while reusing the same foundational gameplay systems:
- Inferno emphasises hostile spaces, discovery, environmental danger and occasional evasion or minimal confrontation.
- Purgatorio emphasises traversal, reconstruction, social encounters and increasingly layered environmental puzzles.
- Paradiso emphasises observation, perception, reflection and the culmination of previously established mechanics.

These are design emphases, not exclusive mechanics. All core systems may appear in more than one realm.

### 2.2 Locked creative and technical decisions

The following decisions are approved project direction:
- Third-person perspective with a dynamic camera.
- Minimal combat.
- Physical object interaction and a physical-feeling inventory.
- Diegetic puzzle assistance: clues are delivered through the world, documents, inscriptions and characters rather than intrusive solution markers.
- Low-poly, PS1 / PSX-inspired geometry and character proportions.
- Vibrant materials, expressive lighting, strong colour composition and atmospheric effects.
- Fluid character animation despite intentionally simple models.
- Optional CRT post-processing filter, with a clean presentation option.
- Player-customisable guide portraits: the player can supply a photograph, crop it to a portrait frame, name the guide and see the portrait applied to the guide character.
- Offline-first operation and local persistence.
- Cross-platform desktop release.

### 2.3 Decisions not yet fixed

The narrative baseline is now defined in the companion documents. Do not revert to the earlier placeholders for the protagonist, wife, recurring cast, fictional country, capital, institutions or canonical locations.

The following implementation and production decisions remain open:
- Exact Godot minor version and rendering fallback policy.
- Final dialogue engine or structured resource format.
- Exact puzzle solutions and all optional discoveries.
- Detailed coordinate maps, room dimensions and final object transforms.
- Exact defensive or combat tool, if any.
- Final soundtrack, licensed assets, casting and voice-recording plan.
- Final game title trademark clearance.
- Native-language reviewer and translation approval for each original poetic passage.

Use the Narrative Bible for story canon, Character Sketches for character canon, Level Design for spatial implementation, Screenplay for dialogue and the Historical Reference Register for creator-facing historical research. Do not create conflicting copies of those decisions in code comments or scene-local notes.

## 3. Target platforms and technical stack

### 3.1 Engine

Use Godot 4.x with GDScript. Pin the exact Godot minor version in the repository once the project is initialised. Avoid casually upgrading the engine mid-production.

Recommended tools:
- Godot 4.x: runtime, scene authoring, animation, physics, navigation, rendering and export.
- GDScript: gameplay and system implementation.
- Blender: low-poly modelling, UVs, rigging, animation and asset preparation.
- VS Code: primary code editing and AI-assisted development.
- Git: source control.
- Git LFS: large binary assets such as source models, textures and audio when needed.
- Ink or a custom structured dialogue format: evaluate for branching dialogue. The final choice must be made through a small integration prototype before narrative content depends on it.
- Godot command-line tools: project import, headless validation, test execution where supported and export automation.

Do not add a dependency merely because it is fashionable. Prefer native Godot features unless a demonstrated requirement justifies a third-party package.

### 3.2 Platform requirements

The project must:
- Run natively on Apple Silicon macOS for development and testing.
- Produce Windows desktop builds.
- Produce Linux desktop builds.
- Use platform-neutral resource paths and avoid hard-coded absolute filesystem paths.
- Support keyboard and mouse at minimum.
- Provide controller support as a planned first-class input path, not as an afterthought.
- Keep user settings, saves and guide portraits in the platform-appropriate user data directory.
- Avoid mandatory online access.

Cross-platform builds must be tested on their actual target operating systems. A successful macOS run is not proof of Windows or Linux compatibility.

### 3.3 Rendering

Start with Godot Forward+ for visual development. Evaluate Compatibility as a possible lower-end fallback only after testing the required effects. Do not promise identical visuals across renderers.

Rendering priorities:
1. Stable frame pacing.
2. Readable silhouettes and materials.
3. Strong art-directed lighting.
4. Efficient environment rendering.
5. Optional post-processing.
6. Scalable quality settings.

### 3.4 Performance targets

The creative target is high responsiveness, with 90–120 FPS desirable on capable desktop hardware. This is a target, not a universal guarantee. Establish practical tiers:
- High tier: target 90–120 FPS on capable hardware.
- Standard tier: target 60 FPS.
- Compatibility tier: target 30–60 FPS where hardware and renderer allow.

Measure frame times in representative scenes. Do not optimise solely from editor impressions. The Mac development machine has 8 GB unified memory, so keep the editor, Blender and local inference workloads from competing unnecessarily. Use external or cloud coding models when local inference causes memory pressure.

## 4. Gameplay architecture

### 4.1 Architectural principles

- Separate gameplay logic from content data.
- Keep systems loosely coupled through documented interfaces and signals.
- Use stable IDs for persistent entities.
- Prefer reusable components and authored scene composition over bespoke one-off scripts.
- Make each major system testable in a small isolated scene.
- Avoid global mutable state except for explicitly owned services.
- Do not let one system directly manipulate another system's private implementation.
- Keep narrative state separate from player inventory and physical world state.
- All persistent state must have a defined save representation and migration strategy.

### 4.2 Proposed runtime services

A bootstrap scene should initialise the following services:
- Game/scene manager.
- Event bus or typed signal hub.
- Save manager.
- Settings manager.
- Narrative state manager.
- Audio manager.
- Input and accessibility settings.

Services must have explicit ownership and documented public methods. Avoid a monolithic global manager that knows every game object.

## 5. Player controller

Use CharacterBody3D for the protagonist's primary movement.

Required capabilities:
- Walk and run.
- Camera-relative directional movement.
- Jumping where level design permits.
- Crouching where level design requires it.
- Contextual vaulting or climbing at authored traversal points.
- Ground detection and stable slope handling.
- Animation blending for locomotion.
- Interaction and combat state integration.
- Sensible collision handling in narrow spaces.

Movement should feel deliberate and grounded, not like a high-speed platform game. Acceleration, deceleration, turn response and animation timing must be tuned together.

Do not implement unrestricted parkour. Traversal actions should be authored and predictable, using animation-driven or constrained movement for ledges, vaults and climbs.

## 6. Dynamic camera system

Implement a camera director with priority-based profiles. Systems request a profile; the director resolves conflicts and transitions smoothly.

Initial profiles:
- Exploration: default over-the-shoulder follow.
- Inspection: frames the target object and relevant context.
- Interaction: adjusts framing to show hands and manipulated objects.
- Dialogue: character-focused framing.
- Combat: slightly wider, target-aware framing.
- Traversal: authored framing for selected movement sequences.
- Cinematic: scripted camera control with explicit entry and exit.

Each profile should be data-driven and expose distance, height, shoulder offset, field of view, transition duration, collision behaviour and target tracking. Camera requests must be cancellable and restore the previous valid profile. Cinematic control must not permanently corrupt player camera state.

Acceptance criteria:
- The camera does not pass through ordinary level geometry.
- Profile transitions do not snap unless explicitly authored.
- The player can rotate the exploration camera.
- Interaction framing does not obscure the object being manipulated.
- Dialogue and cinematic overrides return control correctly.
- Camera behaviour remains usable with mouse and controller.

## 7. Interaction system

### 7.1 Unified interaction contract

All interactable objects expose a common interaction contract:
- Stable interaction ID.
- Display name or contextual prompt.
- Valid interaction distance.
- Optional visibility or line-of-sight requirement.
- Availability conditions.
- Interaction method.
- Optional inspection description.
- Optional state-change event.

The player interaction detector identifies candidates using a raycast and/or proximity area. The UI displays a minimal contextual prompt. The system must not depend on a specific input device.

### 7.2 Interaction types

Support:
- Inspect.
- Pick up.
- Carry.
- Drop.
- Rotate.
- Place.
- Operate.
- Read.
- Give or receive.
- Contextual character interaction.

Do not create a separate detection system for each object category. The common interface should dispatch to the object's behaviour.

### 7.3 Physical manipulation

For ordinary held objects, use a controlled attachment transform rather than unrestricted rigid-body simulation. Use physics constraints only for interactions that genuinely require physical simulation.

Requirements:
- Picked-up objects must not jitter uncontrollably.
- Held objects must not routinely clip through the player or camera.
- Rotation must be predictable and bounded where required.
- Placement must support authored snap points where appropriate.
- Dropped objects must settle without launching unpredictably.
- Important objects must retain identity and state across scene transitions and saves.

## 8. Physical inventory and object persistence

The inventory is not a conventional grid-based RPG inventory.

Categories:
1. Carried objects: objects currently held or visibly attached to the protagonist.
2. Quest objects: important objects used in progression and interactions.
3. Recorded discoveries: documents, clues and information stored in the journal without requiring physical carriage.

A physical object may be carried, placed, dropped or transferred. Not every discovered item must occupy a hand or inventory slot.

Persistent object data must include:
- Stable object ID.
- Item definition ID.
- Current world or inventory ownership.
- Transform when placed in the world.
- Relevant object state.
- Whether the object is consumed, destroyed, transferred or unavailable.

The save system must restore important object positions and states. Avoid saving transient physics velocities unless a specific puzzle requires them.

## 9. Puzzle framework

Puzzles must be assembled from reusable components and data definitions. The system should support:
- Activation and deactivation.
- Rotation.
- Pressure or weight conditions.
- Sequence validation.
- Symbol or pattern matching.
- Light source and receiver relationships.
- Multi-stage mechanisms.
- Completion events and reset behaviour.

A puzzle definition should identify its components, conditions, validation rules, discovery references, optional hint references and completion event.

The puzzle framework must not hard-code narrative dialogue. It emits state changes; the narrative system decides what those changes mean.

### 9.1 Diegetic hints

Hints must be discoverable in the world through:
- Environmental composition and visual motifs.
- Inscriptions, letters and documents.
- Object placement and wear patterns.
- NPC and guide dialogue.
- Earlier discoveries that acquire new meaning.

Do not use floating solution arrows or intrusive tutorial text as the default. Accessibility options may later offer optional assistance, but the canonical puzzle experience is diegetic.

## 10. Combat and threats

Combat is minimal and exceptional. It must not become the main progression loop.

The initial system may support:
- A simple attack if a suitable tool or weapon is narratively justified.
- A defensive or evasive action.
- Hit reactions.
- Basic damage and health handling.
- Enemy awareness and a small state machine.
- Encounter start, resolution and checkpoint recovery.

Do not build weapon rarity, crafting, skill trees, elaborate combos or loot drops.

Threats may be resolved through avoidance, escape, environmental interaction or limited confrontation. Not every hostile entity must be killable.

Enemy AI should begin with a small reusable state set such as idle, patrol, investigate, pursue, attack, recover and return. Use NavigationAgent3D where navigation is required. Keep encounter-specific logic in data or small behaviours rather than duplicating full AI scripts.

## 11. Investigation, journal and discoveries

The investigation system records clues and discoveries, not merely collectible counts.

Each discovery should have:
- Stable ID.
- Display title.
- Content or description.
- Discovery source.
- Optional associated characters, locations or narrative topics.
- Optional dialogue unlock references.
- Optional completion or review state.

The journal should let players revisit discoveries and understand their context. It must not reveal every answer automatically. Discoveries may unlock dialogue topics or help the player interpret an environmental challenge.

## 12. Narrative system

The narrative system must support:
- Dialogue nodes and branching choices.
- Conditions based on discoveries, decisions and world state.
- Effects that update persistent state.
- Character-specific dialogue topics.
- Optional conversations.
- Internal monologue or interpretive text where authored.
- Narrative callbacks.
- Ending eligibility evaluation.

Separate four state categories:
1. Actions taken by the protagonist.
2. Beliefs or assumptions attributed to the protagonist.
3. Information discovered by the player.
4. Reputation or interpretation held by the world and its characters.

Do not collapse these into one morality number.

Dialogue data must be authored from [06-SCREENPLAY.md](06-SCREENPLAY.md), which is the single source of truth for all spoken lines, branches, lyrics, poems, public-address fragments and cinematic speech. The [Level Design](04-LEVEL-DESIGN.md) document owns scene placement, triggers and spatial dependencies. Character voice and performance rules live in [Character Sketches](05-CHARACTER-SKETCHES.md). Do not duplicate dialogue in scene scripts, character dossiers or level notes.

Each screenplay scene has a stable scene ID. Runtime dialogue data must reference that ID and store node IDs, speaker IDs, text, timing, choice options, conditions, effects, audio cues, subtitle variants and translation metadata as structured content. The selected Virgil and Beatrice display names are presentation variables only.

Evaluate Ink or a custom JSON/resource-based system in a prototype. Choose based on localisation support, tooling, Godot integration, testability, conditional branching, subtitle timing and ease of authoring. The format must support non-Latin scripts, font fallback, right-to-left text where required for Persian, and a plain Romanised performance aid without treating transliteration as the original text.

## 13. Guide portrait customisation

The player may upload a local image for the guide characters and assign each a display name.

Requirements:
- Support common image formats such as PNG and JPEG.
- Provide a preview and manual crop/position control.
- Fit the cropped image to a predefined portrait surface or face card on the character model.
- Do not require automatic 3D face reconstruction.
- Store the image locally in the game's user data directory.
- Store the selected name and image reference in settings/save data.
- Validate file size and dimensions.
- Handle invalid images gracefully.
- Do not upload portraits to a server.
- Do not assume the image depicts a real person or infer identity.

The guide's authored personality and narrative role remain fixed. Player customisation changes appearance and name presentation, not the underlying character's scripted identity or behaviour.

## 14. Visual rendering and post-processing

### 14.1 Low-poly art direction

Use intentionally low-poly models, simple stylised silhouettes, restrained geometry, readable proportions and hand-authored material palettes. The goal is an authored PS1 / PSX-inspired visual language, not accidental technical degradation.

Use hand-painted or deliberately low-resolution textures, vertex colours and simple materials where suitable. Prefer compact texture atlases, nearest-neighbour sampling where appropriate and simple diffuse materials. Controlled dithering, colour quantisation, subtle vertex snapping and distance fog may support the PSX presentation, but must be tested in the actual camera. Geometry should be economical but not mechanically constrained to a specific polygon count. Keep subtitles, interface text and important archive evidence readable.

### 14.2 Lighting

Use expressive, colour-driven lighting, selective dynamic lights, baked lighting where appropriate, atmospheric fog and deliberate shadow composition. Lighting must support navigation and narrative readability.

### 14.3 CRT filter

Implement an optional full-screen post-process shader, with at least:
- Clean mode: no CRT effect.
- Retro mode: subtle scanlines, grain and colour separation.
- CRT mode: scanlines, vignette, optional curvature and RGB/phosphor treatment.

Expose effect strengths through settings. Keep UI legible and preferably render UI at native resolution. Avoid excessive flicker or effects that make text unreadable. Provide a way to disable the effect at any time.

### 14.4 Resolution and upscaling

Evaluate an optional reduced internal 3D render resolution with native-resolution UI. Do not commit to a low-resolution pipeline until it has been tested against the desired lighting, transparency, anti-aliasing and CRT effects.

## 15. Animation

Use Blender for authoring and Godot AnimationPlayer/AnimationTree for runtime animation and blending.

Required animation groups:
- Idle variations.
- Walk and run locomotion.
- Start, stop and turn.
- Jump and landing where used.
- Crouch.
- Authored traversal.
- Pickup, hold, rotate, place and drop.
- Inspection and reading.
- Dialogue gestures.
- Combat actions and hit reactions if combat requires them.
- Death or defeat.
- Cinematic-specific actions.

Fluidity is a requirement even though the models are low-poly. Prioritise clear weight shifts, readable silhouettes, timing and transitions. Avoid a large animation library before the controller and interaction prototypes establish which animations are actually needed.

## 16. Audio requirements

Audio should reinforce atmosphere and physicality:
- Distinct ambience for each realm.
- Footsteps that respond to surface type.
- Object handling and mechanism sounds.
- Restrained interface sounds.
- Spatialised environmental audio where useful.
- Character dialogue and vocal performance according to the final production plan.
- Music that supports emotional pacing without constant underscoring.

Do not use unlicensed recordings, samples or compositions. Track asset provenance and licences.

## 17. Save and settings systems

Use a versioned save format. Save data should include:
- Schema version.
- Player position and relevant state.
- Current scene/checkpoint.
- Persistent world state.
- Important object states and transforms.
- Puzzle states.
- Narrative decisions and flags.
- Discoveries and journal state.
- Guide names and portrait references.
- Ending eligibility state.

Settings should include:
- Master, music, ambience and effects volume.
- Display mode and resolution.
- Quality preset.
- CRT filter mode and intensity.
- Camera sensitivity and inversion.
- Input remapping where supported.
- Accessibility options approved for the project.

Implement safe writes and version migrations. Do not overwrite the only valid save if serialisation fails.

## 18. Input and accessibility

Use Godot InputMap actions rather than hard-coding physical keys in gameplay scripts.

Support keyboard/mouse and controller. Include remapping where feasible, adjustable camera sensitivity, subtitles, readable text sizing and audio controls. Avoid requiring rapid repeated inputs for ordinary narrative progression.

The exact control layout must be documented in a separate controls reference once the prototype establishes final bindings.

## 19. Testing and acceptance

Every major system must have a small test scene and documented acceptance criteria.

Minimum test suites:
- Player movement and collision.
- Camera profile transitions and collision.
- Interaction candidate selection.
- Pickup, carry, rotate, placement and drop.
- Persistent object restoration.
- Puzzle state transitions and completion.
- Dialogue conditions and effects.
- Narrative save/load.
- Guide portrait crop, persistence and invalid-file handling.
- CRT mode toggling and UI readability.
- Export and launch on Windows, macOS and Linux.

### 19.1 Vertical-slice acceptance criteria

The first vertical slice is a neutral greybox environment containing:
- One controllable protagonist.
- A functional dynamic camera.
- Three physical interactable objects.
- Pickup, rotation, placement and drop.
- One reusable environmental puzzle.
- One environmental event triggered by puzzle completion.
- One save/reload cycle that preserves important object and puzzle states.
- A measurable performance profile.

No polished narrative chapter is required for this milestone.

## 20. AI-assisted development rules

Coding assistants must:
1. Read this SRS and the architecture notes before making structural changes.
2. Make small, reviewable changes.
3. Avoid unrelated rewrites.
4. Preserve public interfaces unless a change is explicitly justified.
5. Add or update tests when changing system behaviour.
6. Keep content data separate from implementation.
7. Use stable IDs for persistent entities.
8. Report assumptions and unresolved dependencies.
9. Validate the project after changes.
10. Never claim a feature works without running the relevant test or clearly stating that it has not been tested.

The project is intended for code-first AI assistance. No workflow may depend on an autonomous agent controlling the developer's desktop.

## 21. Definition of done

A feature is done only when:
- Its intended behaviour is documented.
- It is implemented in the correct subsystem.
- It has a usable test scene or test coverage.
- It behaves correctly with keyboard/mouse and, where applicable, controller.
- It does not break save/load or cross-platform assumptions.
- Errors are handled gracefully.
- Its dependencies and public interface are documented.
- The feature has been tested, with limitations recorded.

---

**End of SRS.**