# The Weight of Heaven
## Design Bible: Visual, Audio and Experiential Direction

**Document:** WH-DB-001  
**Version:** 1.2  
**Status:** Art-direction baseline  
**Companion documents:** [SRS](01-SRS.md) · [Narrative Bible](03-NARRATIVE.md) · [Level Design](04-LEVEL-DESIGN.md) · [Character Sketches](05-CHARACTER-SKETCHES.md) · [Screenplay](06-SCREENPLAY.md) · [Historical Reference Register](07-HISTORICAL-REFERENCE-REGISTER.md) · [Asset Procurement](../assets/procurement.md)

---

## 1. Creative identity

The Weight of Heaven should look like a rediscovered PS1 / PSX-era narrative adventure that has been art-directed with contemporary taste and technical care.

Its visual language is intentionally low-poly: simple geometry, readable silhouettes, restrained texture detail, stylised proportions and authored imperfections. Its atmosphere, however, should feel rich and deliberate through vibrant colour, expressive lighting, carefully composed environments, fog, material variation and fluid animation.

The desired contrast is essential:

**Old-school geometry. Modern composition. Expressive light. Emotionally precise animation.**

The game must not look like a realistic game with deliberately poor assets. Nor should it look like a random collection of primitive shapes. The low-poly style is an artistic language and must be consistent across characters, props, architecture, vegetation and effects.

## 2. Emotional and sensory pillars

### 2.1 Intimacy inside the monumental

The protagonist's goal is intimate: one last moment with his wife. The spaces he crosses are immense, strange and sometimes overwhelming. Keep returning the player's attention to human scale: a letter, a hand on a door, a chair left out, a voice heard through a wall, a small object carried across a vast landscape.

### 2.2 Beauty without comfort

The afterlife must not be visually monotonous. Hell is not only red fire and darkness. Purgatory is not simply a green mountain. Heaven is not only white clouds. Every realm can contain beauty, tenderness, ugliness, absurdity and unease.

### 2.3 Colour as narrative information

Colour should communicate emotional and spatial character, but never become a rigid one-colour-per-moral-category code. A beautiful warm light can illuminate something cruel. A dark corridor can shelter someone compassionate.

### 2.4 Handmade and imperfect

Prefer visible craft over sterile perfection. Slight asymmetry, hand-painted texture transitions, chunky props, angular silhouettes and carefully chosen imperfections help the world feel authored.

### 2.5 Restraint

Not every scene needs particles, dramatic god rays or a musical swell. Quiet spaces and visual pauses are essential. Save the most intense compositions for moments that deserve them.

## 3. Reference language

The target is broadly associated with:
- PS1 / PSX-era low-poly 3D adventure and narrative games.
- Firewatch's confidence in colour composition and atmospheric environment design.
- The emotional and narrative ambition of Disco Elysium, translated into a different third-person exploration format.
- Dante's Divine Comedy as a public-domain literary and philosophical foundation.

These are directional references, not instructions to copy specific protected character designs, maps, artwork, dialogue, music or distinctive assets from other games.

## 3.1 Cultural and linguistic identity

The fictional world is Avarta, with Dharaval as its capital. Its visual and linguistic identity should feel like a lived civilisation with overlapping histories, not a generic fantasy kingdom with Indian decoration.

Avarta's cultural texture uses:
- Old Sanskritic and ceremonial forms in inherited cosmology, formal inscriptions and old institutions.
- Evolved regional and vernacular forms in settlements, markets, domestic speech and place names.
- Persianate court and administrative registers where the history of the fictional civilisation supports them.
- Distinct contemporary speech patterns across class, age, region, education and occupation.

Do not make every Avartan character speak the same form of Hindi. A teacher, clerk, court poet, street organiser, village singer, bureaucrat and industrial worker must not sound interchangeable. The fictional setting is not a one-to-one map of Gujarat or any other real state.

All canonical in-game names use plain Romanised spelling in production documents, such as Avarta, Dharaval, Savan Dungar and Vasantara. Do not add scholarly diacritics to these names. Original poems may use their relevant natural script alongside plain Romanised performance support and an English gloss.

## 3.2 Historical poetry and voice

Historical poets appear through biographical and literary clues rather than explanatory name cards. Their speech must reflect the period, language and literary function that inspired the cameo.

- The Court Poet is informed by Amir Khusrau's Persian court poetry and multilingual literary practice. Persian is the principal poetic register; any Hindavi-inspired line must be clearly treated as original pastiche.
- The Singer of the Western Province is informed by Narsinh Mehta's Gujarati bhakti tradition. Use Gujarati, not Sanskritised Hindi.
- The Weaver is informed by Kabir's mixed vernacular/Sadhukkari tradition. Avoid treating it as one standardised modern Hindi dialect.
- The Princess Singer is informed by Mirabai's Rajasthani and Braj-associated padas.
- The Reforming Lexicographer is informed by Narmad's nineteenth-century Gujarati public writing and language work.
- The Teacher Poet is informed by Savitribai Phule's Marathi poetry and educational work.

Every newly written verse must be labelled in the Screenplay as original game verse, not a historical quotation. Do not reproduce popular online lines with uncertain attribution. A native speaker or appropriate literary specialist must review every original-language passage before recording.

These characters must not become costume pieces. Their poems arise from the immediate place, action and concern of the scene. A line should sound as though the poet might have written it for the person in front of them, not for a modern audience waiting to recognise a reference.

## 4. Geometry and modelling

### 4.1 Character models

Characters should have:
- Simple, readable silhouettes.
- Low-poly facial and body geometry.
- Stylised proportions.
- Distinct clothing shapes and colour blocks.
- Limited but intentional facial detail.
- Strong recognisability at gameplay camera distance.

Do not make all characters identical mannequins with different textures. Distinguish them through posture, silhouette, clothing, gesture and movement.

The supplied visual reference for the desired character style is a simple, angular, low-detail human model with a recognisable face surface, restrained clothing geometry and deliberately uncomplicated proportions. Treat it as an art-direction reference, not an asset to trace.

### 4.2 Protagonist

The protagonist should read as an ordinary, physically present man rather than a heroic fantasy warrior. His clothing, silhouette and posture should support his personal history and the progression of the journey. Final costume specifics remain a narrative/art-direction decision.

### 4.3 Virgil and Beatrice

The guide models share the project's stylised character language. Their portrait surfaces can display player-supplied cropped photographs. The photo should be integrated as a deliberate portrait material or face-card surface, not a photorealistic face reconstruction.

The guide's model, silhouette, clothing and animation remain authored. Player customisation changes the portrait and display name, not the guide's narrative function.

### 4.4 Environment models

Use modular architecture and reusable prop families. Build strong silhouettes from:
- Doorways and arches.
- Stairs, bridges and ledges.
- Towers, walls and ruins.
- Statues and reliefs.
- Trees, rocks and terrain masses.
- Mechanisms and puzzle structures.
- Domestic and civic objects.

Geometry should direct the eye and support navigation. Avoid visual clutter that makes interaction targets hard to read.

### 4.5 Polygon and texture philosophy

Do not impose one universal polygon budget. Use as much geometry as needed to maintain a readable silhouette, but avoid invisible detail. Texture resolution should be chosen for screen-space importance. Hand-painted textures, vertex colours and simple material properties are preferred over highly realistic surface maps.


### 4.6 PS1 / PSX execution

The modelling target is now explicitly PS1 / PSX-inspired. Prefer low-resolution texture maps, compact atlases, simple diffuse materials, flat or deliberately faceted shading and strong silhouettes. Nearest-neighbour sampling, restrained dithering, colour quantisation, subtle vertex snapping and distance fog may support the look, but must be tested in the actual game camera.

Do not pursue a rigid polygon count at the expense of silhouette or animation. The project should feel authored within the visual language of the original PlayStation era, not like modern realistic assets with a pixel filter applied. Keep interface text, subtitles and important archive evidence readable at all times. The CRT effect remains optional and separate from the core PSX art direction.

## 5. Materials and surface language

Materials should feel designed, not physically accurate by default.

Use:
- Broad colour fields.
- Hand-painted value variation.
- Selective roughness contrast.
- Simple specular response.
- Vertex colour variation for terrain and large forms.
- Restrained emissive surfaces for meaningful light sources.
- Repeated texture motifs to establish cultural or architectural identity.

Avoid excessive metallic gloss, photorealistic grime, noisy high-frequency textures and uniform material complexity.

Important interactive objects should have a distinct material or shape language, but should not glow constantly. The world should teach players what is interactable through composition and repetition.

## 6. Lighting direction

Lighting is one of the project's main sources of visual richness.

### 6.1 Principles

- Light should create composition, not merely illuminate geometry.
- Use warm/cool contrast to separate planes and guide attention.
- Let darkness preserve mystery while keeping navigation fair.
- Use coloured light to distinguish spaces and emotional states.
- Use fog and atmospheric perspective to create depth.
- Reserve extreme contrast for moments of narrative or spatial significance.
- Avoid placing every important object under an obvious spotlight.

### 6.2 Lighting methods

Use a hybrid of baked and dynamic lighting:
- Baked lighting for stable architectural ambience where practical.
- Dynamic lights for moving or interactive sources.
- Carefully budgeted shadows.
- Environment lighting and colour grading for broad mood.
- Fog and volumetric effects selectively.
- Emissive materials for authored light sources, with actual light nodes only where illumination is needed.

### 6.3 Colour is not moral certainty

The player must not learn that gold always means goodness, red always means evil or darkness always means corruption. Reuse palettes in unexpected contexts. The art direction should invite interpretation rather than provide a moral HUD.

## 7. Realm identities

The three realms must be distinct, but each must contain tonal variation and internal contradictions.

### 7.1 Inferno

**Emotional register:** Confinement, consequence, discomfort, revelation, occasional strange beauty.

**Palette direction:** Burnt orange, rust, deep red, bruised purple, dirty amber, sickly green, near-black and isolated cool highlights.

**Spatial language:**
- Compressed corridors opening into immense voids.
- Layered verticality.
- Heavy thresholds, gates and walls.
- Ruined civic, domestic and monumental structures.
- Repeated forms that feel oppressive or bureaucratic.
- Paths that reveal destinations without always revealing safe routes.

**Lighting:**
- Localised warm sources.
- Strong shadow shapes.
- Contrasting cool light in unexpected places.
- Atmospheric haze that separates depth planes.
- Avoid a constant red wash.

**Materials:**
- Dark stone, worn plaster, corroded metal, scorched wood and stylised mineral surfaces.
- Keep surface detail simple and graphic.

**Sound:**
- Low environmental drones.
- Distant mechanical or human activity.
- Wind through architecture.
- Sparse, specific sound events.
- Silence before important discoveries.

Inferno should not be one continuous combat gauntlet. Its primary verbs are observe, navigate, investigate, interact and occasionally evade or confront.

### 7.2 Purgatorio

**Emotional register:** Effort, uncertainty, reflection, recovery, exposure and possibility.

**Palette direction:** Moss green, muted blue, slate, earth, pale gold, warm sunlight and restrained flowers or mineral accents.

**Spatial language:**
- Climbing routes and terraces.
- Winding paths.
- Ruined settlements and places of labour.
- Open views interrupted by difficult passages.
- Bridges and stairs that make progress visible.
- Spaces that reward looking back and recognising changed perspective.

**Lighting:**
- More open natural light than Inferno.
- Mist and soft directional sun.
- Contrasts between sheltered interiors and exposed slopes.
- Warm light that does not automatically signify moral approval.

**Materials:**
- Weathered stone, soil, wood, vegetation, cloth and repaired structures.
- Evidence of human use should be visible.

**Sound:**
- Wind, leaves, water, distant voices and footsteps.
- More tonal variation than Inferno.
- Music may emerge from silence rather than continuously accompany travel.

Purgatorio should make traversal and environmental manipulation feel like effortful progress. Its spaces can be beautiful without becoming safe.

### 7.3 Paradiso

**Emotional register:** Vastness, clarity, strangeness, intimacy, uncertainty and emotional culmination.

**Palette direction:** Ivory, pale blue, soft lavender, luminous gold, restrained pink, silver and occasional deep saturated accents.

**Spatial language:**
- Unusual scale and perspective.
- Floating or apparently impossible structures where visually justified.
- Clear silhouettes against expansive skies.
- Geometric repetition and celestial patterns.
- Spaces that feel ordered but not necessarily comprehensible.

**Lighting:**
- Broad luminous ambience.
- Strongly composed highlights.
- Controlled bloom.
- Soft atmospheric depth.
- Deliberate colour shifts.
- Avoid overexposing the world into featureless white.

**Materials:**
- Pale stone, glass-like or translucent accents, polished surfaces used sparingly, luminous motifs and simple celestial geometry.

**Sound:**
- Spacious ambience.
- Air, resonance and delicate tonal detail.
- Music should become more open without becoming triumphalist.
- The final reunion must have room for silence.

Paradiso should not automatically communicate that every resident is morally perfect or that every question has been answered.

## 8. Character animation and performance

Animation must be fluid, grounded and readable. Low polygon count is not an excuse for stiff movement.

### 8.1 Locomotion

- Weighty starts and stops.
- Clear turning intent.
- Natural idle shifts.
- Distinct walk and run rhythms.
- Foot placement appropriate to terrain.
- Smooth blending between movement states.

### 8.2 Interaction

- Hand reaches should align with object placement.
- Pickup and drop animations should communicate weight.
- Held objects should sit convincingly in the hand.
- Inspection should direct body and head attention.
- Rotating and placing should avoid abrupt pose changes.

### 8.3 Dialogue

Use restrained gestures and posture changes. Not every line needs an animation. Character performance should communicate attention, avoidance, discomfort, warmth or authority without excessive theatricality.

### 8.4 Guides

Virgil and Beatrice should have distinct body language and movement identities, but the exact performance direction must be defined with their final characterisation.

## 9. Camera and composition

The camera is dynamic and activity-aware:
- Exploration: close, readable over-the-shoulder framing.
- Inspection: controlled framing of the object and relevant context.
- Interaction: preserve visibility of hands and object.
- Dialogue: compose the speaker and protagonist without excessive camera cuts.
- Combat: slightly wider and readable, even though encounters are rare.
- Traversal: authored framing only where it improves spatial understanding.
- Cinematics: deliberate compositions with clear restoration of player control.

Avoid excessive camera shake, aggressive zooms and constant cuts. Let players read spaces and character performances.

## 10. CRT and retro presentation

The CRT mode is optional and must not be necessary to understand or enjoy the art direction.

### 10.1 Presets

**Clean**
- No CRT effect.
- Native UI clarity.
- Standard colour output.

**Retro**
- Subtle scanlines.
- Gentle grain.
- Slight colour separation.
- Restrained vignette.

**CRT**
- Adjustable scanlines.
- Optional screen curvature.
- RGB/phosphor-inspired pattern.
- Subtle chromatic aberration.
- Vignette.
- Very restrained noise or flicker.

### 10.2 Implementation and comfort

Use a full-screen shader or equivalent post-process stage. Expose parameters and persist settings. Keep UI legible and avoid rapid flicker. Provide immediate access to disable the effect. Test the effect at multiple resolutions and aspect ratios.

Reduced internal 3D resolution may be offered as a separate visual option. It must not force the UI to become low resolution.

## 11. UI and typography

The interface should feel like part of the world without becoming an imitation of a specific existing game. It must also respect the game's multiple written languages.

Principles:
- Minimal on-screen clutter.
- Contextual interaction prompts.
- Readable journal and document layouts.
- Clear dialogue choices.
- Consistent typography hierarchy.
- Subtitles with adjustable size and enough time for original-language delivery.
- Font coverage and fallback for Latin, Devanagari, Gujarati, Marathi and Persian/Arabic-script passages where used.
- Correct right-to-left shaping and punctuation behaviour for Persian.
- Separate presentation of original script, optional Romanised performance aid and English gloss.
- No permanent quest compass or morality meter.
- Use colour sparingly and never as the sole carrier of important information.

Journal pages may use a tactile paper or notebook treatment, but navigation must remain quick and accessible. Do not stylise scripts so heavily that native readers cannot recognise letters. Poetry should not be forced into a narrow decorative text box or broken at arbitrary syllable boundaries.

## 12. Audio bible

### 12.1 Ambient sound

Each realm needs a layered ambience system with:
- A broad environmental bed.
- Localised sound sources.
- Transition zones.
- Occasional one-shot events.
- Silence as an intentional compositional tool.

### 12.2 Foley

Footsteps should respond to surfaces. Object manipulation should have weight and material identity. Doors, mechanisms, paper, cloth, stone and carried items need distinct sounds.

### 12.3 Music

Music should support rather than dictate emotion. Avoid continuous dramatic scoring. Use silence, sparse motifs and carefully timed transitions. The soundtrack must be original or properly licensed.

### 12.4 Dialogue

Dialogue should remain intelligible above ambience. Subtitles are required. Voice performance, if used, should avoid over-explaining what visual storytelling already communicates.

## 13. Visual consistency and quality control

Every asset should be reviewed against these questions:
1. Does its silhouette fit the low-poly style?
2. Is its colour palette intentional?
3. Does it read at gameplay camera distance?
4. Does it belong to the realm's visual language?
5. Does it support navigation, interaction or atmosphere?
6. Does its material complexity match neighbouring assets?
7. Does it avoid copying a recognisable protected design from another work?

Create a small style test scene containing one character, one prop, one architectural module, one vegetation asset, one dynamic light, fog and the CRT presets. Use it as the visual calibration scene before large-scale asset production.

## 14. Final art-direction test

A screenshot should be recognisable as The Weight of Heaven through:
- Angular low-poly forms.
- Expressive, saturated but controlled lighting.
- Strong environmental composition.
- Deliberate colour relationships.
- A slightly nostalgic 3D presentation.
- Human-scale emotional detail inside monumental spaces.

The intended result is not a retro filter pasted over a generic modern game. The entire world must be designed in the same visual language.

---

**End of Design Bible.**