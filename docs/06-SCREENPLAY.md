# The Weight of Heaven
## Screenplay: Dialogue, Performance and Scene Timing

**Document:** WH-SC-001  
**Version:** 1.2  
**Status:** Expanded scene-by-scene draft; 61 dramatic scenes; dialogue and poetry require creator and language review  
**Companion documents:** [Narrative Bible](03-NARRATIVE.md) · [Level Design](04-LEVEL-DESIGN.md) · [Character Sketches](05-CHARACTER-SKETCHES.md) · [Historical Reference Register](07-HISTORICAL-REFERENCE-REGISTER.md)

> This is the dialogue source of truth. Every spoken line, optional branch, lyric, public-address fragment, recorded statement, non-verbal vocal cue and cinematic speech belongs here. Character Sketches contain no dialogue samples. Level Design specifies where each scene happens and links back to this document.

---

# Screenplay conventions

## Scene header

Every scene uses a stable ID and includes:
- **Level Design:** direct link to the location and gameplay brief.
- **Location:** canonical Avartan place name.
- **When:** trigger and story timing.
- **Cast:** speaking and visible characters.
- **Mode:** playable conversation, authored cinematic, optional encounter or recorded speech.
- **State:** required flags, optional branches and resulting changes.

## Dialogue and branching

- Bold speaker labels identify the voice.
- Square-bracketed text is performance, action or sound direction, not spoken dialogue.
- Player choices are shown as selectable options. Each option includes its response and return point.
- Silence, leaving and refusal are valid authored actions where noted.
- The player's selected Virgil and Beatrice display names replace the development labels in the UI. Internal character IDs remain stable.

## Original-language poetry

Any verse written for the game in an historical poet's voice is labelled **Original game verse, not a historical quotation**. The screenplay may show original script, plain Romanised reading and English gloss. The Romanised reading is for performance support, not a claim that the historical poet used modern spelling or pronunciation.

All original-language passages require native-speaker or specialist review before recording. Do not replace them with popular internet quotations of uncertain authorship.

## Sound and performance

Allow dialogue to breathe. Do not cut away from the emotional centre of a scene merely to show another location. Let footsteps, hands, objects, silence and environmental sound carry transitions.

---

# PART I — PROLOGUE

## PRO-01 — The Farewell

**Level Design:** [PRO-01 — The Last Room](04-LEVEL-DESIGN.md#81-pro-01-the-last-room)  
**Location:** A small room in Dharaval, Avarta  
**When:** Opening sequence, before Dev enters Kajalvan  
**Cast:** Dev, Gayatri  
**Mode:** Playable intimate conversation with a short authored final camera move  
**State:** Establish `prologue_gayatris_offer`, `dev_refused_company`, and the selected optional memory inspection. No ending condition is decided here.

### PRO-01-S01 — Arrival and recognition

**Scene ID:** `PRO-01-S01` · **Target time:** 6 minutes · **Level Design:** [The Last Room](04-LEVEL-DESIGN.md#81-pro-01-the-last-room)

[The room is warm but not idealised. A fan turns slowly. A book lies open with a page folded over. There is a repaired cup on the table. Gayatri stands by the window. Dev enters. She does not rush toward him.]

**GAYATRI:** You took your time.

**DEV:** I wasn't sure I was allowed to come this far.

**GAYATRI:** You always did wait for permission when it was the one thing you wanted.

**DEV:** I wanted to see you.

**GAYATRI:** I know.

**DEV:** Just once. I don't want to ask for anything else.

**GAYATRI:** You say that as though wanting one thing makes the rest of you disappear.

**DEV:** You know what I am.

**GAYATRI:** I know what you did. I know what you refused to do. I know the things you said when you were frightened and called them principles afterward.

**DEV:** Then you know I don't belong where you are.

**GAYATRI:** I know you have mistaken a sentence you passed on yourself for a law of the universe.

**DEV:** I hurt people.

**GAYATRI:** Yes.

**DEV:** I hurt you.

**GAYATRI:** Yes.

**DEV:** And you still—

**GAYATRI:** Love you. Don't make me say it as if I am defending a position in one of your essays.

**DEV:** I don't know what to do with that.

**GAYATRI:** You don't have to do anything with it. You can let it be true.

### PRO-01-S02 — The offer and refusal

**Scene ID:** `PRO-01-S02` · **Target time:** 12 minutes · **Level Design:** [The Last Room](04-LEVEL-DESIGN.md#81-pro-01-the-last-room)

**DEV:** You're there. I'm here. I don't know where I'll end up.

**GAYATRI:** Then I'll go with you.

**DEV:** No.

**GAYATRI:** Dev—

**DEV:** You have already done enough for me. You don't have to descend because I cannot bear where I belong.

**GAYATRI:** You are deciding my fate for me again.

**DEV:** I'm trying to spare you.

**GAYATRI:** I know. You have always been very good at making a cage sound like a gift.

[Dev looks at the book on the table. The player may inspect it. If inspected, a small paper bookmark is revealed, containing a note in Gayatri's handwriting. No extra exposition is required.]

**DEV:** I kept thinking I would have time to read the rest.

**GAYATRI:** You always read the first page and argued with the author.

**DEV:** The first page is where they make the promise.

**GAYATRI:** And the rest is where they have to live with it.

[The player may inspect the repaired cup. If inspected, Gayatri notices but does not turn the object into a speech.]

**DEV:** You fixed this.

**GAYATRI:** It was a good cup.

**DEV:** It was chipped.

**GAYATRI:** Those aren't opposites.

[Return to the central conversation.]

**DEV:** I need to do this myself.

**GAYATRI:** You need to walk. That is not the same as being alone.

**DEV:** I can't ask you to follow me into whatever waits below.

**GAYATRI:** You didn't ask. I offered.

**DEV:** I know.

**GAYATRI:** Then go. But don't turn my love into a punishment you have to survive.

**DEV:** I only want to see you once more.

**GAYATRI:** Then keep walking.

[Dev reaches the threshold. He pauses but does not turn fully around.]

**DEV:** Gayatri?

**GAYATRI:** Yes?

**DEV:** I love you.

**GAYATRI:** I know. Now go before you turn that into another thing you have to prove.

[Dev exits. Gayatri remains in the room. Do not show her crying. The door remains open for a few seconds before the cut.]

**Transition:** Hard cut from the room's quiet ambience to the wind and branch noise of Kajalvan.

---

# PART II — INFERNO

## INF-01 — Kajalvan, Saankri Pol and Nirvar Aangan

**Level Design:** [INF-01 — Kajalvan, Saankri Pol and Nirvar Aangan](04-LEVEL-DESIGN.md#82-inf-01-kajalvan-saankri-pol-and-nirvar-aangan)  
**Location:** Kajalvan, Saankri Pol, Aakhri Deorhi, river crossing and Nirvar Aangan  
**When:** First playable chapter after the prologue  
**Cast:** Dev, Virgil (player-customisable), Banner-Chaser, Ferryman, the Weaver  
**Mode:** Gameplay traversal with several short conversations  
**State:** Persist the selected lower-guide portrait and display name as cosmetic settings. Set `refused_crowd_dehumanisation` only if the player takes the optional action at Saankri Pol.

### INF-01-S01 — The guide in Kajalvan

**Scene ID:** `INF-01-S01` · **Target time:** 4 minutes · **Level Design:** [INF-01 sequence](04-LEVEL-DESIGN.md#82-inf-01-kajalvan-saankri-pol-and-nirvar-aangan)


[Dev wakes on damp ground. Trees are made from cables, bent signposts and dead branches. A bright hill can be seen beyond the canopy. Three silhouettes move between the trunks. They do not attack. Each time Dev approaches, the path seems to fold away from him.]

**DEV:** Hello?

[No answer. Dev stands. A figure waits where the trees open.]

**DEV:** Are you real?

**VIRGIL:** I have been asked that before. The people asking were rarely in a position to check.

**DEV:** Who sent you?

**VIRGIL:** Someone who is not here.

**DEV:** My wife?

**VIRGIL:** You said her name before you opened your eyes.

**DEV:** Can you take me to her?

**VIRGIL:** I can take you where the path goes. I cannot promise what waits at the end.

**DEV:** That's not an answer.

**VIRGIL:** It is the first honest one you're likely to hear.

**DEV:** How far?

**VIRGIL:** Far enough that asking how far will become tiresome.

**DEV:** You always this helpful?

**VIRGIL:** Only when the traveller begins with questions that cannot be answered.

[The player begins guide customisation. The player supplies a photograph, crops it to the portrait surface and selects the displayed name. The authored character model and dialogue remain the same.]

**VIRGIL:** The face is yours to choose. The road is not.

**DEV:** And the name?

**VIRGIL:** Choose one you can bear hearing when you are wrong.

[Customisation ends. The guide's selected display name replaces VIRGIL in subtitle UI.]

### INF-01-S02 — The three shapes

**Scene ID:** `INF-01-S02` · **Target time:** 4 minutes · **Level Design:** [INF-01 sequence](04-LEVEL-DESIGN.md#82-inf-01-kajalvan-saankri-pol-and-nirvar-aangan)


[The travellers move toward the visible hill. The three silhouettes block the route: appetite, force and consuming fear. They remain symbolic and do not become boss fights.]

**DEV:** What are they?

**VIRGIL:** Obstacles.

**DEV:** I can see that.

**VIRGIL:** Then we have made progress.

**DEV:** They weren't there when I woke up.

**VIRGIL:** Neither was your certainty.

**DEV:** Are they going to follow us?

**VIRGIL:** They have been following people for a very long time.

[The player tries the direct route. It closes. Virgil gestures toward a lower path between two leaning signposts.]

**DEV:** You knew that would happen.

**VIRGIL:** I suspected it.

**DEV:** Why didn't you say so?

**VIRGIL:** You were busy testing whether the world would obey you.

[The player finds a physical signpost and rotates it to reveal a worn directional mark. The route opens.]

### INF-01-S03 — Saankri Pol and the Banner-Chasers

**Scene ID:** `INF-01-S03` · **Target time:** 4 minutes · **Level Design:** [INF-01 sequence](04-LEVEL-DESIGN.md#82-inf-01-kajalvan-saankri-pol-and-nirvar-aangan)


[The forest opens into Saankri Pol, an endless tiled lobby. Pale figures chase a blank luminous banner. Brass flies sting their hands and faces. The banner never comes close enough to be held.]

**DEV:** They did nothing.

**VIRGIL:** They did not choose.

**DEV:** That's different?

**VIRGIL:** Sometimes. Sometimes it is the same thing with a kinder name.

**DEV:** They look afraid.

**VIRGIL:** Most people do when the choice they avoided becomes visible.

[A Banner-Chaser stumbles, stops for a moment and looks directly at Dev.]

**BANNER-CHASER:** Don't write me down. I never signed anything.

**DEV:** What were you waiting for?

**BANNER-CHASER:** For the noise to stop. For someone else to be wrong first. For the right moment.

**VIRGIL:** And did it come?

**BANNER-CHASER:** There was always another day.

[The Banner-Chaser runs again.]

**DEV:** He sounds like he wants me to pity him.

**VIRGIL:** Perhaps he wants you to hear him before you decide what he deserves.

**DEV:** I don't owe him anything.

**VIRGIL:** That may be true. It is not the same as knowing him.

[Optional action: the player can pick up a fallen blank banner weight and return it to the base. This briefly slows the pursuit but does not stop the figures.]

**DEV:** It doesn't change anything.

**VIRGIL:** Not everything useful is a revolution.

[If the player performs the optional action, set `refused_crowd_dehumanisation`. No praise or moral notification.]

### INF-01-S04 — Aakhri Deorhi and the Ferryman

**Scene ID:** `INF-01-S04` · **Target time:** 4 minutes · **Level Design:** [INF-01 sequence](04-LEVEL-DESIGN.md#82-inf-01-kajalvan-saankri-pol-and-nirvar-aangan)


[The gate stands ahead. Its inscription is in the Avartan formal register.]

**INSCRIPTION:** "Beyond this threshold, your excuses will not walk for you."

**DEV:** That's not the same as abandoning hope.

**VIRGIL:** No. Hope is not what the gate asks you to leave.

[At the river, the Ferryman blocks the narrow landing.]

**FERRYMAN:** The living do not cross here.

**DEV:** I'm not living.

**FERRYMAN:** Your shadow disagrees.

**VIRGIL:** He walks under a permission neither of us issued.

**FERRYMAN:** Then let the one who issued it come and carry him.

**DEV:** Can you not make an exception?

**FERRYMAN:** The river is made of exceptions. That is why it has banks.

**DEV:** What happens if I cross?

**FERRYMAN:** You arrive.

**DEV:** That's all?

**FERRYMAN:** You wanted a ferry or a philosophy?

[The water moves without sound. A narrow craft appears. The crossing is playable as a short traversal sequence. The Ferryman does not become a combat encounter.]

### INF-01-S05 — Nirvar Aangan and the Weaver

**Scene ID:** `INF-01-S05` · **Target time:** 4 minutes · **Level Design:** [INF-01 sequence](04-LEVEL-DESIGN.md#82-inf-01-kajalvan-saankri-pol-and-nirvar-aangan)


[The far bank opens into a twilight courtyard-library. Teachers, dissenters and quiet elders sit among unread books. A man works at a loom in one of the alcoves. He does not look up immediately.]

**DEV:** They did what was right.

**VIRGIL:** Some did.

**DEV:** And this is where they end up?

**VIRGIL:** You are already trying to turn a place into a verdict. Look first.

**DEV:** What am I supposed to learn here?

**VIRGIL:** That a label is not a life.

[The Weaver keeps working. Thread runs through his fingers.]

**DEV:** Are you one of them?

**THE WEAVER:** One of whom?

**DEV:** The people outside the approved gate.

**THE WEAVER:** I am inside a room. That is already more than a label can tell you.

**DEV:** You know what I mean.

**THE WEAVER:** I know what you want me to mean.

[Dev watches the loom.]

**DEV:** What are you making?

**THE WEAVER:** A cloth.

**DEV:** For whom?

**THE WEAVER:** Whoever needs it.

**DEV:** That's not an answer.

**THE WEAVER:** Then you have learned something from your guide.

[The Weaver pauses and recites.]

**THE WEAVER — ORIGINAL GAME VERSE, NOT A HISTORICAL QUOTATION (SADHUKKARI-INSPIRED):**

> सूता सबका एक है, रंग अनेक लगाय;  
> जुलहा धागा जोड़ता, मन गाँठें बढ़ाय॥

**Plain Romanised reading:**

> Soota sabka ek hai, rang anek lagay;  
> julaha dhaaga jodta, man gaanthen badhay.

**English gloss:** The thread is one, though many colours are laid upon it; the weaver joins the fibres while the mind keeps making knots.

[The line is newly written for the game in a mixed vernacular register inspired by Kabir's language tradition. It is not presented as Kabir's historical verse.]

**DEV:** You think everyone is the same?

**THE WEAVER:** No. A cloth has warp and weft. Pull one thread out and you can tell the difference.

**DEV:** Then what joins them?

**THE WEAVER:** Work. Need. The fact that cold does not ask your name.

**DEV:** People use names to hurt each other.

**THE WEAVER:** People also use them to call a child home.

[The Weaver resumes work.]

**VIRGIL:** We should go.

**DEV:** You don't want to ask him anything?

**VIRGIL:** He has answered the question you brought. You are still trying to ask another.

[The player may inspect one unread book, but no required clue is hidden here.]

**Progression:** The library path opens toward Rangmahal.

---

## INF-02 — Rangmahal and Chulha Bazaar

**Level Design:** [INF-02 — Rangmahal and Chulha Bazaar](04-LEVEL-DESIGN.md#83-inf-02-rangmahal-and-chulha-bazaar)  
**Location:** Rangmahal and Chulha Bazaar  
**When:** Second Inferno chapter  
**Cast:** Dev, Virgil, Crowd Voice, Lovers of Rangmahal, Piuba  
**Mode:** Wind traversal, optional short couple encounter and main Piuba conversation  
**State:** Optional `helped_piuba`; optional `refused_crowd_dehumanisation`.

### INF-02-S01 — The Wind of Spectacle

**Scene ID:** `INF-02-S01` · **Target time:** 6 minutes · **Level Design:** [INF-02 sequence](04-LEVEL-DESIGN.md#83-inf-02-rangmahal-and-chulha-bazaar)


[Rangmahal is filled with posters, glowing portraits, stadium noise and shifting crowd chants. Figures are swept in circles around enormous screens. The wind strengthens when the player looks directly at the central portrait.]

**DEV:** They look happy.

**VIRGIL:** They are loud.

**DEV:** There is a difference?

**VIRGIL:** You used to know one.

[A Crowd Voice speaks from several directions.]

**CROWD VOICE:** Say it with us. Say it until it is yours.

**DEV:** What are they saying?

**VIRGIL:** Listen to the words after the chant. They are never the same.

**DEV:** They all sound convinced.

**VIRGIL:** Conviction is easy to borrow when everyone around you is wearing it.

**DEV:** You think they don't believe it?

**VIRGIL:** I think you are asking me to decide what thousands of strangers believe from a balcony.

[The player crosses by observing the wind pattern and sheltering behind large poster frames. If the player stops to watch the crowd, audio layers become clearer but no route is blocked.]

### INF-02-S02 — The Lovers of Rangmahal

**Scene ID:** `INF-02-S02` · **Target time:** 5 minutes · **Level Design:** [INF-02 sequence](04-LEVEL-DESIGN.md#83-inf-02-rangmahal-and-chulha-bazaar)


[Two figures stand in a sheltered alcove, separated by a screen showing a romantic story. They speak to one another without looking directly at Dev.]

**FIRST LOVER:** We were told the story was about devotion.

**SECOND LOVER:** It was.

**FIRST LOVER:** It was also about wanting something that belonged to someone else.

**SECOND LOVER:** You make that sound simple.

**FIRST LOVER:** I make it sound like the part we left out.

**DEV:** Were you in love?

**SECOND LOVER:** We were certain.

**DEV:** That's not what I asked.

**FIRST LOVER:** It is the answer we have left.

**DEV:** Did you regret it?

**SECOND LOVER:** I regretted the lies. I regretted the people we asked to carry them. I did not know how to separate that from the feeling itself.

**FIRST LOVER:** We called every warning jealousy. We called every boundary cruelty. We read a story that made betrayal beautiful and thought it had given us permission.

**DEV:** So love made you do it?

**FIRST LOVER:** No. We used love to make the choice sound inevitable.

**VIRGIL:** We should leave them their silence.

[The pair turn back toward each other. Their story is fictional and is not intended as a direct reference to a real couple.]

### INF-02-S03 — Chulha Bazaar and Piuba

**Scene ID:** `INF-02-S03` · **Target time:** 9 minutes · **Level Design:** [INF-02 sequence](04-LEVEL-DESIGN.md#83-inf-02-rangmahal-and-chulha-bazaar)


[The storm changes. Soot and wet paper fall like freezing rain. Above, figures fight over gold plates. Below, families wait for identical white ration bags stamped with the smiling insignia of the Riti. The food is real. The weather is real. Piuba stands near the end of the queue.]

**DEV:** You waited here.

**PIUBA:** So did everyone else.

**DEV:** They put their face on the food.

**PIUBA:** The food still went into a pot.

**DEV:** You knew what the bag was meant to say.

**PIUBA:** I knew what my daughter was meant to eat.

**DEV:** You took it.

**PIUBA:** Yes.

**DEV:** And you stood under their banner.

**PIUBA:** I stood under a roof that leaked. The banner was on the bag.

**DEV:** They bought your silence.

**PIUBA:** Did they? I gave half of it to the woman upstairs. Her name wasn't on the register anymore. Would you like to put that in your next essay?

[Dev looks at the bag. A phrase from his article has been printed on a discarded paper wrapper, detached from its context.]

**DEV:** I wrote that.

**PIUBA:** Then you know how a sentence travels after you let it go.

**DEV:** I thought people were accepting the story with the food.

**PIUBA:** People were accepting the food. You supplied the story.

**DEV:** You could have refused it.

**PIUBA:** And fed my child with what?

**DEV:** I was trying to understand what the programme did to people.

**PIUBA:** You understood what it did to your argument.

[Optional question: the player chooses one branch.]

**PLAYER OPTION — Why keep the bag?**

**PIUBA:** Because the shop was empty and the child was hungry. If the Republic wants to call that loyalty, it can. I call it dinner.

**PLAYER OPTION — Why help your neighbour?**

**PIUBA:** She had a fever. Her boy couldn't lift the pot. What was I supposed to do, wait for a permission slip?

**PLAYER OPTION — You knew what the symbol meant.**

**PIUBA:** Of course. I knew what it meant to them. I also knew what it meant to my kitchen.

**PLAYER OPTION — Did you believe them?**

**PIUBA:** I believed the rice was real. I didn't have the luxury of believing every word printed beside it.

[Return to main conversation.]

**DEV:** I wrote that gratitude was the cheapest chain.

**PIUBA:** You wrote it about people you had not met.

**DEV:** I thought I knew what I was looking at.

**PIUBA:** You were looking at a queue. I was looking at the rain and trying to get home before the fire went out.

**DEV:** I'm sorry.

**PIUBA:** Don't apologise to make the page lighter. Ask whether you will write differently when you get another page.

[The player may help Piuba retrieve a spilled ration bag. The action is physical and quiet. If performed, set `helped_piuba`. Piuba does not praise Dev or change her account of the past.]

**DEV:** Here.

**PIUBA:** Hold it from the bottom. The seam is split.

**DEV:** I see it.

**PIUBA:** Then hold it properly.

[After the player helps.]

**PIUBA:** Thank you.

**DEV:** That's all?

**PIUBA:** What else were you expecting?

**DEV:** I don't know.

**PIUBA:** That is a better answer than the last one.

[The rain continues. No morality notification appears.]

**Progression:** The route through the market opens to Lohar Maidan.

---

## INF-03 — Lohar Maidan and Kansar Nala

**Level Design:** [INF-03 — Lohar Maidan and Kansar Nala](04-LEVEL-DESIGN.md#84-inf-03-lohar-maidan-and-kansar-nala)  
**Location:** Lohar Maidan and Kansar Nala  
**When:** Third Inferno chapter  
**Cast:** Dev, Virgil, First Merchant, Second Merchant, Clerk, Canal Voice  
**Mode:** Physical counterweight puzzle, followed by traversal and an optional listening alcove  
**State:** The player's choice to stop and listen may set `refused_crowd_dehumanisation` if not already set.

### INF-03-S01 — The Twin Wheels

**Scene ID:** `INF-03-S01` · **Target time:** 8 minutes · **Level Design:** [INF-03 sequence](04-LEVEL-DESIGN.md#84-inf-03-lohar-maidan-and-kansar-nala)


[Two enormous merchant-princes push containers shaped like ports, towers, power stations and grids across an oil-slicked plain. Clerks shovel blank promissory slips into a furnace. The player manipulates freight locks and counterweights to create a route.]

**FIRST MERCHANT:** The Republic needs scale.

**SECOND MERCHANT:** The Republic needs stability.

**FIRST MERCHANT:** Stability requires contracts.

**SECOND MERCHANT:** Contracts require confidence.

**FIRST MERCHANT:** Confidence requires us.

**SECOND MERCHANT:** And us.

[The two continue pushing in opposite directions. A clerk drops a stack of slips.]

**CLERK:** They used to say the wheels moved the country. Nobody says who oils them.

**DEV:** Why do they keep pushing?

**CLERK:** The other one is pushing.

**DEV:** That can't be the whole reason.

**CLERK:** You can ask them. They have a very long answer.

[Dev looks at the counterweight system.]

**DEV:** If I move this, one side will fall.

**VIRGIL:** Then perhaps the puzzle is not which side deserves to win.

**DEV:** What is it, then?

**VIRGIL:** Whether you can make a passage without becoming the next person who owns the wheel.

[The player releases a counterweight and opens a narrow route. The merchant-princes continue pushing after Dev has passed.]

### INF-03-S02 — Kansar Nala

**Scene ID:** `INF-03-S02` · **Target time:** 7 minutes · **Level Design:** [INF-03 sequence](04-LEVEL-DESIGN.md#84-inf-03-lohar-maidan-and-kansar-nala)


[Kansar Nala runs beneath a rusted bridge. The wrathful scream into glowing handheld mirrors, repeating accusations and slogans. Beneath the surface, the sullen gurgle in silence.]

**CANAL VOICE:** If you cannot change the machine, at least make sure everyone knows who built it.

**DEV:** I said that.

**VIRGIL:** You said versions of it.

**DEV:** It was true.

**VIRGIL:** Was it useful?

**DEV:** It was true.

**VIRGIL:** You keep answering a different question.

[The player opens the first sluice. A chorus becomes audible beneath the water.]

**CANAL VOICE:** I was right about so much. I was right about the fear. Right about the money. Right about the men on the screens. I was right until I needed someone to blame for not being able to fix it.

**DEV:** Who are you?

**CANAL VOICE:** A voice that learned your cadence.

**DEV:** You sound like me.

**CANAL VOICE:** You gave the words away. Other mouths kept them.

**DEV:** Did I make them angry?

**CANAL VOICE:** You gave anger a clean shirt and a place to stand.

**DEV:** That's not the same as making it.

**CANAL VOICE:** No. It is not the same.

[Silence. Dev watches the water pass beneath the bridge.]

**DEV:** I thought if people stayed angry, they would not forget.

**VIRGIL:** And did they remember?

**DEV:** Some did.

**VIRGIL:** What else did they do?

**DEV:** They repeated it.

**VIRGIL:** Repetition can keep a memory alive. It can also make the memory easier to use than to understand.

[Optional: the player may enter a side alcove and listen to the full chorus. The voices never resolve into a single named person.]

**Progression:** The sluice opens and the travellers reach Rakhkot.

---

**End of Screenplay Chunk 1.**


---

## INF-04 — Rakhkot ke Garbh

**Level Design:** [INF-04 — Rakhkot ke Garbh](04-LEVEL-DESIGN.md#85-inf-04-rakhkot-ke-garbh)  
**Location:** Rakhkot, the Lower Citadel; Rakhkot ke Garbh, the Burning Vaults  
**When:** Fourth Inferno chapter, after Kansar Nala  
**Cast:** Dev, Virgil, Giridhar Lakshmipati, distant vault voices  
**Mode:** Playable conversation in a contained chamber, optional questions and dossier inspection  
**State:** Record `giridhar_confrontation_seen`; classify response as `acknowledged`, `deflected` or `defensive`. No response grants forgiveness or reveals the son's location.

### INF-04-S01 — Arrival at the Lower Citadel

**Scene ID:** `INF-04-S01` · **Target time:** 2 minutes · **Level Design:** [INF-04 sequence](04-LEVEL-DESIGN.md#85-inf-04-rakhkot-ke-garbh)


[The passage narrows. The sound of the canal disappears. A wall of iron gates opens into Rakhkot. Beyond it, the stone vaults glow from within. There are no flames on the floor. The fire sits inside the tombs, as though each chamber has swallowed a furnace.]

**DEV:** Is this where they put everyone they couldn't persuade?

**VIRGIL:** It is where the gate put them.

**DEV:** You always make the place sound innocent.

**VIRGIL:** A place can hold a consequence without having chosen it.

**DEV:** And the people inside?

**VIRGIL:** Some were wrong. Some were dangerous. Some were neither. You will have to look.

[Dev sees a familiar profile through the heat shimmer.]

**DEV:** Giridhar.

### INF-04-S02 — Main confrontation

**Scene ID:** `INF-04-S02` · **Target time:** 7 minutes · **Level Design:** [INF-04 sequence](04-LEVEL-DESIGN.md#85-inf-04-rakhkot-ke-garbh)


[Giridhar stands beside a stone shelf. A folded paper rests in his hand. He does not approach Dev.]

**GIRIDHAR:** You still say my name like we're about to argue over a footnote.

**DEV:** We used to argue over worse.

**GIRIDHAR:** We used to trust each other with unfinished thoughts. That was before we started publishing them as weapons.

**DEV:** I read what happened to your son.

**GIRIDHAR:** No. You read the report. You helped write the sentence everyone used instead of his name.

**DEV:** I didn't send him there.

**GIRIDHAR:** You didn't need to. You made it easier for people to stop asking where he went.

**DEV:** Your work was not beyond criticism.

**GIRIDHAR:** It wasn't. I was vain. I was cruel in print. I liked humiliating men who deserved it, and sometimes I kept going after they stopped deserving it.

**DEV:** Then you understand.

**GIRIDHAR:** I understand that being wrong about one thing doesn't make the person who hurt you right.

**DEV:** I used the dossier because I believed it.

**GIRIDHAR:** You used the parts you believed. You saw the missing page. You decided it was inconvenient.

[Dev looks at the paper in Giridhar's hand.]

**DEV:** I was told the source was reliable.

**GIRIDHAR:** By Brijeshwar?

[Dev does not answer.]

**GIRIDHAR:** Your article didn't arrest my son, Dev. It made the arrest sound deserved.

**DEV:** I am sorry.

**GIRIDHAR:** That is a beginning. It is not a receipt.

[Silence. A piece of ash falls between them.]

**DEV:** I thought if I could show what he was connected to, people would understand why the office acted.

**GIRIDHAR:** You did show them something. You showed them a frightened family and told them to look at a diagram instead.

**DEV:** There was evidence.

**GIRIDHAR:** There was evidence. There were questions. There was a page missing. You had enough to ask for more. You had enough to wait.

**DEV:** I thought waiting would give the other side time to bury it.

**GIRIDHAR:** And publishing gave them a sentence they could use.

**DEV:** I didn't know how far it would travel.

**GIRIDHAR:** You knew how far your name travelled. You liked that part.

[Dev looks away. Giridhar does not soften.]

**DEV:** I thought I was protecting something.

**GIRIDHAR:** So did I. That is how the two of us became useful to people who wanted us angry.

**DEV:** I don't know what I can say.

**GIRIDHAR:** Then don't make a sentence just to fill the room.

[The player may choose a response.]

### INF-04-S03 — Optional questions

**Scene ID:** `INF-04-S03` · **Target time:** 4 minutes · **Level Design:** [INF-04 sequence](04-LEVEL-DESIGN.md#85-inf-04-rakhkot-ke-garbh)


**PLAYER OPTION — "Do you know where your son is?"**

**GIRIDHAR:** I know where the last letter came from. I know which office stamped it. I do not know whether he is alive. Don't turn my uncertainty into a clue you can solve.

**DEV:** I wasn't trying to—

**GIRIDHAR:** You were. You heard a missing answer and immediately searched for a task.

[Return to the main conversation.]

**PLAYER OPTION — "Would you have done anything differently?"**

**GIRIDHAR:** Yes. I would have listened before I wrote. I would have stopped calling contempt courage.

**DEV:** You were not always kind to me.

**GIRIDHAR:** No. I wanted to win. Sometimes I wanted you to feel small. I can answer for that. I cannot answer for what you chose.

[Return to the main conversation.]

**PLAYER OPTION — "Can you forgive me?"**

**GIRIDHAR:** I am not a gate. You do not get through me by asking the right question.

**DEV:** I know.

**GIRIDHAR:** Do you? You have spent years believing that if you found the correct formulation, the person in front of you would have to accept it.

[Return to the main conversation.]

**PLAYER OPTION — "I was under pressure."**

**GIRIDHAR:** So was I. So was my son. So were the people who had to decide whether to repeat what you wrote.

**DEV:** That isn't fair.

**GIRIDHAR:** No. It isn't. I am not asking you to call it fair.

[Return to the main conversation.]

### INF-04-S04 — Exit

**Scene ID:** `INF-04-S04` · **Target time:** 2 minutes · **Level Design:** [INF-04 sequence](04-LEVEL-DESIGN.md#85-inf-04-rakhkot-ke-garbh)


[The player may inspect the folded page on the stone shelf. It is a fragment of the original correspondence between Dev and Giridhar, from before their public rivalry.]

**DEV:** You kept this?

**GIRIDHAR:** I kept a great many things. Keeping something is not the same as being able to use it.

**DEV:** I remember writing that.

**GIRIDHAR:** You wrote it before you knew every sentence could become a weapon.

**DEV:** I knew.

**GIRIDHAR:** Perhaps. You just didn't believe it applied to you.

[Dev steps away.]

**VIRGIL:** You did not ask him to forgive you.

**DEV:** I wanted to.

**VIRGIL:** Wanting is not the same as being owed.

**DEV:** I know.

**VIRGIL:** Do you?

[No answer. The route opens toward Tridhar Ghati.]

**Progression:** Set `giridhar_confrontation_seen`. Record the selected response branch. Do not alter Giridhar's independent state or grant an automatic forgiveness flag.

---

## INF-05 — Tridhar Ghati

**Level Design:** [INF-05 — Tridhar Ghati](04-LEVEL-DESIGN.md#86-inf-05-tridhar-ghati)  
**Location:** Lohit Ghat, Kantar Van and Rakhpaat  
**When:** Fifth Inferno chapter, after Rakhkot  
**Cast:** Dev, Virgil, Sash Captain, Wounded Clerk, Brijeshwar Lahiri  
**Mode:** One short threat crossing, one physical evidence interaction and a long mentor confrontation  
**State:** Record `clerk_record_restored`, `brijeshwar_confrontation_seen` and whether Dev acknowledged his own role.

### INF-05-S01 — Lohit Ghat

**Scene ID:** `INF-05-S01` · **Target time:** 6 minutes · **Level Design:** [INF-05 sequence](04-LEVEL-DESIGN.md#86-inf-05-tridhar-ghati)


[Lohit Ghat is a river of boiling red water. Rakhwal enforcers patrol the banks in matching sashes. Above them, magistrates watch from balconies. None moves to intervene.]

**SASH CAPTAIN:** We kept the streets quiet.

**DEV:** People were afraid to speak.

**SASH CAPTAIN:** Quiet is quiet.

**VIRGIL:** There are many ways to measure a street.

**SASH CAPTAIN:** You weren't there.

**DEV:** Neither were the people who signed your orders.

**SASH CAPTAIN:** Orders? We had no orders. We had neighbours. We had lists. We had a street that needed keeping.

**DEV:** Who made the list?

**SASH CAPTAIN:** The people who knew the street.

**DEV:** And who checked it?

**SASH CAPTAIN:** We were the check.

**DEV:** That is not an answer.

**SASH CAPTAIN:** It kept the doors shut at night.

**DEV:** Whose doors?

**SASH CAPTAIN:** The ones that mattered.

[The Sash Captain turns away. The player crosses using cover and a pressure mechanism. The Captain does not pursue beyond the patrol boundary.]

**VIRGIL:** You heard him.

**DEV:** He thinks he was protecting people.

**VIRGIL:** He thinks the people he protected are the only ones who count.

### INF-05-S02 — Kantar Van

**Scene ID:** `INF-05-S02` · **Target time:** 4 minutes · **Level Design:** [INF-05 sequence](04-LEVEL-DESIGN.md#86-inf-05-tridhar-ghati)


[The forest is made of knotted, bleeding trunks. Papers have been pulled from the branches by flying shadows. A Wounded Clerk is caught against one tree, his hand still holding a broken seal.]

**CLERK:** They told me the form was temporary.

**DEV:** What did it do?

**CLERK:** It made a person disappear from the list. Then the list was the only place anyone was allowed to look.

**DEV:** Can I help?

**CLERK:** You can put the paper back.

[The player retrieves a paper fragment from the ground and returns it to the tree. A name appears. It is not the name of a main character.]

**DEV:** Is that enough?

**CLERK:** It is more than leaving it on the floor.

**DEV:** What happens to the name now?

**CLERK:** It can be read.

**DEV:** That is all?

**CLERK:** You keep asking what a thing changes after it has already changed something.

[If the player restores the paper, set `clerk_record_restored`. The clerk does not praise Dev.]

### INF-05-S03 — Rakhpaat and Brijeshwar Lahiri

**Scene ID:** `INF-05-S03` · **Target time:** 8 minutes · **Level Design:** [INF-05 sequence](04-LEVEL-DESIGN.md#86-inf-05-tridhar-ghati)


[Rakhpaat opens into a broad plain under falling ash. Brijeshwar stands near a broken marker. His posture remains composed, although he seems physically tired. Dev recognises him before Virgil speaks.]

**BRIJESHWAR:** You have become difficult to find.

**DEV:** I thought you would be lower.

**BRIJESHWAR:** You thought a great many things about where people belonged.

**DEV:** You taught me how to write.

**BRIJESHWAR:** I taught you how to make an argument survive contact with a hostile room.

**DEV:** You taught me to leave out what weakened the point.

**BRIJESHWAR:** I taught you to choose what mattered.

**DEV:** You told me the dossier was clean.

**BRIJESHWAR:** I told you it was credible.

**DEV:** You knew the page was missing.

**BRIJESHWAR:** I knew there were questions. I believed the larger danger was real.

**DEV:** It was real.

**BRIJESHWAR:** Yes.

**DEV:** And you used that to make the rest acceptable.

**BRIJESHWAR:** I watched the Republic nearly tear itself apart. I saw people killed in streets by men who did not care which flag was over the station. I thought order was the thing we had to save first.

**DEV:** First became always.

**BRIJESHWAR:** It did.

**DEV:** You could have stopped.

**BRIJESHWAR:** So could you.

[The wind picks up. Dev turns toward the marker. Brijeshwar waits.]

**DEV:** I trusted you.

**BRIJESHWAR:** I know.

**DEV:** You were the person who taught me to check a source twice.

**BRIJESHWAR:** And you were the person who stopped checking when the source told you what you wanted to hear.

**DEV:** You said the page would complicate the story.

**BRIJESHWAR:** It would have.

**DEV:** It would have changed it.

**BRIJESHWAR:** Perhaps. I thought the danger was too immediate to let the story become uncertain.

**DEV:** It was uncertain.

**BRIJESHWAR:** Yes.

**DEV:** You knew.

**BRIJESHWAR:** I knew enough to be afraid. I knew enough to make the wrong calculation.

**DEV:** You made it for everyone.

**BRIJESHWAR:** No. I made it for myself. I told myself I was protecting a country. I was also protecting the place I had made for myself inside it.

**DEV:** You had a platform. People listened to you.

**BRIJESHWAR:** That was part of the danger. I began to believe that if I did not speak, the world would become worse. Then I began to believe that anything I said in the name of preventing that was necessary.

**DEV:** And I repeated it.

**BRIJESHWAR:** You improved it. You made the language cleaner. You gave the argument a younger face.

**DEV:** Don't flatter me.

**BRIJESHWAR:** I am not. I am telling you what happened.

**DEV:** I thought the cause mattered more than the person.

**BRIJESHWAR:** I thought that too.

**DEV:** Did you ever wonder what happened to his son?

**BRIJESHWAR:** Every day.

**DEV:** Did you ask?

**BRIJESHWAR:** Not soon enough.

**DEV:** Why?

**BRIJESHWAR:** Because then I would have had to look at the article again. I would have had to decide what I was willing to undo.

**DEV:** And you were not willing.

**BRIJESHWAR:** I was afraid.

**DEV:** That is not an answer.

**BRIJESHWAR:** No. It is the one I have.

[The ash settles between them. The player may ask one final question.]

**PLAYER OPTION — "Did you believe in the Republic?"**

**BRIJESHWAR:** I did. I still believe a country is worth protecting. I no longer know how to separate that belief from the men who told me they were the only ones capable of protecting it.

**PLAYER OPTION — "Would you do it again?"**

**BRIJESHWAR:** I want to tell you no. I would like that answer to be true. I cannot prove it to you now.

**PLAYER OPTION — "Did you use me?"**

**BRIJESHWAR:** Yes. And you used me. I was older, I had more influence and I should have known better. That does not make your choice disappear.

[Return to the main conversation.]

**BRIJESHWAR:** I am not asking you to forgive me. I am asking you not to make me the only author of what you chose.

**DEV:** I wanted you to be right.

**BRIJESHWAR:** I wanted that too.

[Brijeshwar looks toward the falling ash.]

**BRIJESHWAR:** I loved the Republic. Then I loved the idea of being the man who could save it. There is a difference. It took me too long to notice.

**DEV:** What do you do with that now?

**BRIJESHWAR:** I stop pretending the distinction was invisible.

[The player may leave immediately or wait. Brijeshwar cannot be rescued or defeated.]

**Progression:** Set `brijeshwar_confrontation_seen`. If Dev accepts his own part without shifting all blame, set `owned_dev_harm`. Continue to Bhitar Kot.

---

## INF-06 — Bhitar Kot

**Level Design:** [INF-06 — Bhitar Kot](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)  
**Location:** Bhitar Kot, including Rangrez Chowk, Bhadra Kothi, Ravayat Daptar, Kalbeli Kacheri, Manak Mahal, Dohra Bhandar, Vag Dalan, Janjal Gali, Sanad Kothi and Janmela Chowk  
**When:** Sixth Inferno chapter  
**Cast:** Dev, Virgil, Mahant Bhanudaas, Daftari, Woman with the Petition, Young Convenor, Lawyer from the Cattle Road, former records assistant  
**Mode:** Connected exploration, investigation, record-routing puzzle and optional archive encounters  
**State:** Set `opened_unredacted_archive`, `took_page_privately` or `destroyed_archive`; record optional encounters and discoveries.

### INF-06-S01 — Entering the machine

**Scene ID:** `INF-06-S01` · **Target time:** 2 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[Bhitar Kot is a subterranean city of offices, studios, tribunals, studios and administrative corridors. Every space appears to lead to another office that claims not to control the previous one.]

**DEV:** How many offices are there?

**VIRGIL:** Enough to make the question expensive.

**DEV:** Who runs them?

**VIRGIL:** Each office will tell you another one does.

**DEV:** And if I keep asking?

**VIRGIL:** You will eventually become a file.

[The Daftari voice comes through a ceiling speaker.]

**DAFTARI:** Your concern has been received.

**DEV:** By whom?

**DAFTARI:** By the relevant office.

**DEV:** Which office?

**DAFTARI:** The office responsible for determining relevance.

**DEV:** I want to see the evidence.

**DAFTARI:** Evidence is available to authorised persons.

**DEV:** Who authorises them?

**DAFTARI:** The authorised authority.

**VIRGIL:** We have arrived.

### INF-06-S02 — Rangrez Chowk

**Scene ID:** `INF-06-S02` · **Target time:** 2 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[At Rangrez Chowk, pitchmen sell outrage and praise according to the current buyer. The player may inspect a series of rotating display boards. Praise and condemnation use the same phrases with different names inserted.]

**PITCHMAN:** A good word is worth more when it is scarce.

**DEV:** And a bad word?

**PITCHMAN:** The same price, if the buyer is anxious enough.

**VIRGIL:** You have heard this market before.

**DEV:** I have written for it.

**PITCHMAN:** Then you know the customer is never the person being described.

[The player may collect one discarded sheet. It contains no mandatory clue.]

### INF-06-S03 — Bhadra Kothi and Mahant Bhanudaas

**Scene ID:** `INF-06-S03` · **Target time:** 4 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[Bhadra Kothi is lined with inverted stone shafts. Ceremonial seals hang above appointment ledgers and contract registers. Mahant Bhanudaas stands beside a table, his robes immaculate and his books of account carefully closed.]

**MAHANT BHANUDAAS:** You have mistaken the office for the bargain.

**DEV:** Then explain the bargain.

**MAHANT BHANUDAAS:** The institution needed protection. The Republic offered it.

**DEV:** In exchange for appointments, contracts and your blessing.

**MAHANT BHANUDAAS:** In exchange for the doors remaining open.

**DEV:** Who was kept outside?

**MAHANT BHANUDAAS:** Every institution has a threshold.

**DEV:** You made the threshold a market.

**MAHANT BHANUDAAS:** I kept the institution alive.

**DEV:** And what did it become?

**MAHANT BHANUDAAS:** Something that could still speak.

**DEV:** That isn't the same as something that tells the truth.

[Bhanudaas looks at the ceremonial seal. He does not raise his voice.]

**MAHANT BHANUDAAS:** People wanted certainty. I gave them a ceremony.

**DEV:** They wanted you to tell them what was right.

**MAHANT BHANUDAAS:** They wanted someone to say it with authority.

**DEV:** And you wanted them to keep listening.

**MAHANT BHANUDAAS:** You speak as though an institution survives on purity.

**DEV:** I speak as though a sacred office should not be sold.

**MAHANT BHANUDAAS:** There were people at the door. There were threats against the institution. There were contracts that kept its schools and kitchens open. There were appointments that kept the doors from being sealed.

**DEV:** And the price?

**MAHANT BHANUDAAS:** Access. Influence. A blessing when it was needed.

**DEV:** You could have refused.

**MAHANT BHANUDAAS:** And closed the doors?

**DEV:** Perhaps.

**MAHANT BHANUDAAS:** You have never been responsible for keeping a door open.

**DEV:** I have been responsible for what came through it.

**MAHANT BHANUDAAS:** Then you understand the arithmetic.

**DEV:** I understand why you wrote it down.

[The player may inspect the appointment ledger, copy the contract register or leave both untouched. The ledger documents exchanges between fictional offices and fictional commercial houses. It does not implicate a real institution or religious community.]

**PLAYER OPTION — Inspect the appointment ledger.**

**DEV:** These appointments were made before the applications were opened.

**MAHANT BHANUDAAS:** The public process was observed.

**DEV:** The decision was already made.

**MAHANT BHANUDAAS:** The decision was prepared.

**DEV:** That is not the same thing.

**MAHANT BHANUDAAS:** No. It is not.

[Return to exploration.]

### INF-06-S04 — Ravayat Daptar and the backward record

**Scene ID:** `INF-06-S04` · **Target time:** 3 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[The records in Ravayat Daptar are physically written from right to left, then reversed again in the archive machinery. The player rotates a reading frame to align dates and entries.]

**DAFTARI:** The record is filed according to the approved sequence.

**DEV:** The dates are reversed.

**DAFTARI:** The sequence is approved.

**DEV:** The sequence makes the decision look earlier than the evidence.

**DAFTARI:** The record is internally consistent.

**VIRGIL:** Consistency is not the same as accuracy.

**DAFTARI:** The distinction has been noted.

[The player aligns the records. A reference to the first public archive of Dev's dossier appears.]

### INF-06-S05 — Kalbeli Kacheri and Manak Mahal

**Scene ID:** `INF-06-S05` · **Target time:** 3 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[Kalbeli Kacheri is a black-tar tribunal. Frozen account books and sealed hearing notices are embedded in the tar. Manak Mahal contains magistrates in gilded robes lined with lead. Each holds a sealed envelope.]

**DEV:** Why can't they open the evidence?

**VIRGIL:** Perhaps the envelope is not meant to be opened.

**DEV:** Then why carry it?

**VIRGIL:** Because an object can be used to prove that a procedure happened, even when the procedure revealed nothing.

[A magistrate holds out an envelope.]

**MAGISTRATE:** The material is confidential.

**DEV:** To whom?

**MAGISTRATE:** The person named in the file.

**DEV:** And the person named cannot read it?

**MAGISTRATE:** Correct.

**DEV:** How can they answer it?

**MAGISTRATE:** The response period has expired.

[The player places a counterweight on the tribunal mechanism to release a sealed register. This is a physical interaction, not a dialogue riddle.]

### INF-06-S06 — Dohra Bhandar, Vag Dalan and Janjal Gali

**Scene ID:** `INF-06-S06` · **Target time:** 3 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[At Dohra Bhandar, brokers exchange identities between shell-house ledgers. At Vag Dalan, strategists speak in persuasive flames. At Janjal Gali, rumour-makers carry their own severed slogans as lanterns.]

**STRATEGIST:** The golden age is close.

**DEV:** How close?

**STRATEGIST:** Close enough that you must not stop now.

**DEV:** What happens if it never arrives?

**STRATEGIST:** Then you will know who failed to believe.

**DEV:** And if the people asking for proof are right?

**STRATEGIST:** Proof is what people ask for when they have lost the courage to imagine.

[The flame flares. The player moves onward.]

### INF-06-S07 — The Woman with the Petition

**Scene ID:** `INF-06-S07` · **Target time:** 5 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[A narrow archive chamber is lined with petitions, address changes, relief registers, hearing notices and copies of public statements. A woman sits beside a bundle of letters tied with cloth. Her identity is fictional and composite. She is not a puzzle-giver.]

**WOMAN WITH THE PETITION:** You are reading the dates in order.

**DEV:** Is that wrong?

**WOMAN WITH THE PETITION:** It is how the office arranged them.

**DEV:** What order would you use?

**WOMAN WITH THE PETITION:** By the days I had to return. By the windows that were closed. By the people who told me to come back with a different paper.

**DEV:** How long did it take?

**WOMAN WITH THE PETITION:** Long enough that I learned which clerk changed shifts on which day.

**DEV:** Did anyone help?

**WOMAN WITH THE PETITION:** Some people did. Some signed a copy. Some carried a bundle. Some were afraid to put their name on anything.

**DEV:** And the office?

**WOMAN WITH THE PETITION:** It kept asking for the previous paper.

**DEV:** Did you get an answer?

**WOMAN WITH THE PETITION:** I got decisions. I got dates. I got a page that said the matter had been examined. Do not confuse a document with an answer.

**DEV:** I am sorry.

**WOMAN WITH THE PETITION:** You are not the person I came here to speak to.

**DEV:** I know.

**WOMAN WITH THE PETITION:** Then do not make my years into a lesson about your conscience.

[The player may inspect a petition, but the game does not expose private details beyond what the fictional character has chosen to place in the public archive.]

**PLAYER OPTION — "What should the record show?"**

**WOMAN WITH THE PETITION:** Who came. Who left. Who asked for help. Which door was closed. Which office said it had no responsibility. Do not make the file cleaner than the day was.

**PLAYER OPTION — "Did you ever stop?"**

**WOMAN WITH THE PETITION:** I stopped for months. I had to earn money. I had to take care of people. A case does not feed a family.

**PLAYER OPTION — "Was it worth it?"**

**WOMAN WITH THE PETITION:** You are asking me to put a price on being heard. I have spent enough years doing that.

[Return to exploration. Do not set a generic compassion point. The player has heard the testimony.]

### INF-06-S08 — The Young Convenor and the Lawyer from the Cattle Road

**Scene ID:** `INF-06-S08` · **Target time:** 4 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[The next archive wall is made of protest notices, folded cloth banners, a reservation memorandum, photographs of a large youth gathering and a later protest march. Two fictional people appear as recorded witnesses. They are composites, not the real public figures who inspired the references.]

**YOUNG CONVENOR:** They asked us to be patient.

**DEV:** For what?

**YOUNG CONVENOR:** For the next committee. The next report. The next announcement. We had already waited.

**DEV:** You brought people into the streets.

**YOUNG CONVENOR:** We brought people who were already there. They had been waiting in separate rooms.

**DEV:** Did they all want the same thing?

**YOUNG CONVENOR:** No. Some wanted reservation. Some wanted a job. Some wanted their parents to stop asking why their degree had not changed anything. Some wanted to be seen. A crowd can carry more than one demand.

**DEV:** Did you know where it would lead?

**YOUNG CONVENOR:** We knew what we were asking for. We did not know what everyone would do with it.

[The Young Convenor's record ends. The second witness appears beside a march route and a court notice.]

**LAWYER FROM THE CATTLE ROAD:** They called it an isolated incident.

**DEV:** Was it?

**LAWYER FROM THE CATTLE ROAD:** It was a particular assault on particular people. The response to it became much larger than the road where it happened.

**DEV:** What did people ask for?

**LAWYER FROM THE CATTLE ROAD:** Dignity. Safety. That their bodies should not become a message for somebody else's politics.

**DEV:** Did the protest change anything?

**LAWYER FROM THE CATTLE ROAD:** It changed what could be ignored in public. That is not the same as changing everything that happens in private.

**DEV:** You sound tired.

**LAWYER FROM THE CATTLE ROAD:** I am. The file is not.

[The player may inspect both records. No dialogue is attributed to any real activist, organiser or survivor.]

### INF-06-S09 — Sanad Kothi and the missing page

**Scene ID:** `INF-06-S09` · **Target time:** 3 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[Sanad Kothi is bright, sterile and almost silent. Every uncomfortable fact is stamped COUNTERFEIT and sent toward an incinerator. A copy of Dev's dossier sits on a table. The third page is missing.]

**DAFTARI:** Your concern has been received.

**DEV:** I want to see the complete dossier.

**DAFTARI:** The dossier is complete.

**DEV:** It is missing a page.

**DAFTARI:** The page is not part of the record.

**DEV:** It was part of the event.

**DAFTARI:** The event is not the record.

**DEV:** Then the record is a lie.

**DAFTARI:** The record is complete.

[Dev examines the binding. The player must trace the document's routing path through the archive mechanism. Three physical record trays must be rotated and aligned. The clue is a sequence of dates and stamps, not a hidden code.]

[The missing page is recovered. It does not prove Giridhar's son was innocent of everything. It proves that the evidence was more uncertain than Dev represented.]

**DEV:** I saw this.

**VIRGIL:** Yes.

**DEV:** I saw that the page was missing.

**VIRGIL:** Yes.

**DEV:** I told myself it did not change the larger story.

**VIRGIL:** Did it change this person's life?

**DEV:** I don't know.

**VIRGIL:** Then do not pretend the answer was yours to decide.

[Optional note on a nearby desk.]

**FORMER RECORDS ASSISTANT — WRITTEN NOTE:** "The first copy was incomplete. The second was marked complete. The third was the only one anyone was allowed to see."

### INF-06-S10 — Janmela Chowk and the public tally wall

**Scene ID:** `INF-06-S10` · **Target time:** 2 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[Janmela Chowk is an echoing ceremonial voting hall. The result is written on the wall before the doors open. A recorded blessing by Mahant Bhanudaas plays above the hall. The player may inspect dated election boards.]

**DAFTARI:** The public tally will begin when all eligible entries have been received.

**DEV:** The result is already on the wall.

**DAFTARI:** The result is a projection of the completed process.

**DEV:** The doors are still closed.

**DAFTARI:** The doors are part of the process.

[The player inspects the first tally board. It is dated 2017.]

**DEV:** Ninety-nine. Seventy-seven.

**VIRGIL:** A close result.

**DEV:** People will say it proved the state was divided.

**VIRGIL:** Some will. Others will say it proved the contest remained open. A number cannot tell you why every person voted.

[The player inspects the later board. It is dated 2022.]

**DEV:** One hundred and fifty-six. Seventeen. Five.

**VIRGIL:** A very different distribution.

**DEV:** People will say it proved the argument was settled.

**VIRGIL:** People often confuse a result with an ending.

[The player may inspect a public office banner dated 2014. It records the departure of a long-serving provincial chief executive for national office. The banner contains only dated public career information and no invented private statement.]

**DEV:** A province became a national story.

**VIRGIL:** It was already a story to the people living there.

[The player inspects a fiscal report.]

**DEV:** Twenty-six lakh crore.

**VIRGIL:** Nominal state output in the report's accounting year.

**DEV:** And the next sheet?

**VIRGIL:** A projection. Not an achieved result.

**DEV:** Eleven per cent.

**VIRGIL:** A budget estimate. It tells you what the budget expects, not what every household has experienced.

**DEV:** You have become very careful with numbers.

**VIRGIL:** You taught me what happens when people stop being careful with them.

[The recorded voice of Mahant Bhanudaas plays again.]

**RECORDED BHANUDAAS:** May the chosen order preserve the harmony of the whole.

[The recording cuts out. No additional speech is added.]

### INF-06-S11 — The archive choice

**Scene ID:** `INF-06-S11` · **Target time:** 1 minutes · **Level Design:** [INF-06 sequence](04-LEVEL-DESIGN.md#87-inf-06-bhitar-kot)


[The player stands before three physical controls. One opens the complete archive to all waiting figures. One allows the page to be taken privately. One destroys the file.]

**DEV:** If I open it, they will read the page.

**VIRGIL:** Some will.

**DEV:** If I take it, I can keep it safe.

**VIRGIL:** You can.

**DEV:** If I destroy it, no one can use it again.

**VIRGIL:** No one can use this copy again.

**DEV:** None of those choices repairs what happened.

**VIRGIL:** No.

**DEV:** Then what is the point?

**VIRGIL:** You are not choosing what makes the past disappear. You are choosing what you do with the record now.

[Player choice:]

1. **Open the archive.** Dev places the complete record on the public reading table. Set `opened_unredacted_archive`.
2. **Take the page.** Dev places it in his inventory. Set `took_page_privately`.
3. **Destroy the file.** Dev feeds the dossier into the incinerator. Set `destroyed_archive`.

[No option is praised. The archive room continues to exist after the choice.]

**Progression:** The lift descends to Neel Sar.

---

## INF-07 — Neel Sar

**Level Design:** [INF-07 — Neel Sar](04-LEVEL-DESIGN.md#88-inf-07-neel-sar)  
**Location:** Neel Sar and Madh Kothar  
**When:** Final Inferno chapter, immediately after Bhitar Kot  
**Cast:** Dev, Virgil, Daftari  
**Mode:** Quiet traversal and physical carry-object sequence  
**State:** Set `carried_the_record` if the player carries the page across the lake. Preserve archive-choice flags.

### INF-07-S01 — The descent to the lake

**Scene ID:** `INF-07-S01` · **Target time:** 3 minutes · **Level Design:** [INF-07 sequence](04-LEVEL-DESIGN.md#88-inf-07-neel-sar)


[The lift opens onto a vast white lake. The air is silent. There are no flames and no voices from the city above. At the centre, a frozen mirror-statue has three brass wings. Its faces distort the reflected sky.]

**DEV:** Is this the end?

**VIRGIL:** Of this descent.

**DEV:** It looks empty.

**VIRGIL:** You have spent the entire journey asking for less noise.

**DEV:** I didn't ask for this.

**VIRGIL:** No.

[The player steps onto the ice. Movement is slow and deliberate. The three faces of the statue reflect distorted versions of the player character.]

### INF-07-S02 — The three reflections

**Scene ID:** `INF-07-S02` · **Target time:** 2 minutes · **Level Design:** [INF-07 sequence](04-LEVEL-DESIGN.md#88-inf-07-neel-sar)


**DEV:** What are the faces?

**VIRGIL:** What do you see?

**DEV:** One changes every time I move.

**VIRGIL:** Truth.

**DEV:** The second does not look at me.

**VIRGIL:** Mercy.

**DEV:** The third has my face.

**VIRGIL:** Agency.

**DEV:** That's not a face.

**VIRGIL:** It is the one you keep trying not to see.

[The player approaches the central chamber. The Daftari voice comes from beneath the ice.]

**DAFTARI:** Betrayal is an exception. Exceptions require no explanation.

**DEV:** You have an explanation for everything else.

**DAFTARI:** The applicable procedure has concluded.

**DEV:** The person has not.

**DAFTARI:** The person is not the record.

**DEV:** You keep saying that.

**DAFTARI:** Repetition confirms continuity.

**DEV:** Repetition confirms nothing.

[The voice stops. A copy of the missing dossier page lies embedded in the ice.]

### INF-07-S03 — Carrying the record

**Scene ID:** `INF-07-S03` · **Target time:** 10 minutes · **Level Design:** [INF-07 sequence](04-LEVEL-DESIGN.md#88-inf-07-neel-sar)


[The player frees the page. It is now a physical inventory object. The route requires carrying it across the lake, placing it on a low stone ledge and retrieving it after the ice shifts. If the player drops the page, it remains recoverable. Do not use a fail state that permanently destroys the object.]

**DEV:** I didn't know what would happen.

**VIRGIL:** You knew enough to stop.

**DEV:** I thought the cause mattered more.

**VIRGIL:** It did matter.

**DEV:** Then why—

**VIRGIL:** Because a thing can matter and still not excuse what you do for it.

**DEV:** I did not make the machine.

**VIRGIL:** No.

**DEV:** I did not arrest Giridhar's son.

**VIRGIL:** No.

**DEV:** I did not tell the offices to bury the page.

**VIRGIL:** No.

**DEV:** Then what is mine?

**VIRGIL:** Your sentence. Your signature. Your silence afterward.

[Dev looks down at the page.]

**DEV:** I thought if I could name the people responsible, I would know what to do with myself.

**VIRGIL:** Names are useful. They are not a cure.

**DEV:** I wanted the machine to be the whole explanation.

**VIRGIL:** It explains much.

**DEV:** Not this.

**VIRGIL:** Not this.

[The player carries the page to the far ledge. The ice opens beneath the route.]

**DEV:** What happens when we reach the other side?

**VIRGIL:** We begin climbing.

**DEV:** And will I be better?

**VIRGIL:** You will be somewhere else.

**DEV:** That is a very small promise.

**VIRGIL:** It is the one I can keep.

[The camera follows Dev toward the opening below the mountain.]

**Progression:** Set `carried_the_record` if the page reaches the far ledge. Transition to Khar Pat.

---

**End of Screenplay Chunk 2.**


---

# PART III — PURGATORIO

## PUR-01 — Khar Pat

**Level Design:** [PUR-01 — Khar Pat](04-LEVEL-DESIGN.md#89-pur-01-khar-pat)  
**Location:** Khar Pat, salt shore and the broken landing  
**When:** First chapter after Neel Sar  
**Cast:** Dev, Virgil, Former Editor, Court Poet, Singer of the Western Province  
**Historical literary references:** Amir Khusrau and Narsinh Mehta  
**Mode:** Walk-and-talk, physical letter-carrying, two poetic encounters and the western-province lament  
**State:** Record `carried_khar_pat_letters`, `heard_western_province_lament`, and discoveries from the regional memory installation.

### PUR-01-S01 — The shore and the Former Editor

**Scene ID:** `PUR-01-S01` · **Target time:** 4 minutes · **Level Design:** [PUR-01 sequence](04-LEVEL-DESIGN.md#89-pur-01-khar-pat)


[Dev and Virgil emerge from a narrow passage beneath the mountain. Khar Pat is a long salt shore with tide pools, broken landing stones and wind-worn buildings. A woman sits beside several bundles of letters wrapped in oilcloth. She is the Former Editor. A narrow footbridge has collapsed. The letters must be carried across in two trips.]

**FORMER EDITOR:** You are late.

**DEV:** I didn't know there was a meeting.

**FORMER EDITOR:** There wasn't. I have been waiting for the tide to turn.

**DEV:** What are the letters?

**FORMER EDITOR:** Things people wanted someone to read.

**DEV:** Appeals?

**FORMER EDITOR:** Some. Statements. Corrections. A few apologies. One man wrote to say his name had been spelt incorrectly on a notice that had already ruined his life.

**DEV:** Did anyone answer?

**FORMER EDITOR:** Sometimes. Sometimes the answer was a new form.

**DEV:** Why keep them?

**FORMER EDITOR:** Because the office kept the file number and lost the person.

**DEV:** You could have published them.

**FORMER EDITOR:** I could have. I waited.

**DEV:** Why?

**FORMER EDITOR:** My children were in the house. My husband was away. Someone had left a note under the door. I had two copies and one working lock. You can call that cowardice if you like. You had a column and a name people recognised.

**DEV:** I thought silence protected the powerful.

**FORMER EDITOR:** Sometimes it does.

**DEV:** And sometimes?

**FORMER EDITOR:** Sometimes a woman has two children and a door that can be kicked in. I did not become brave because you named cowardice in a column.

**DEV:** I didn't know what you were afraid of.

**FORMER EDITOR:** You didn't ask.

[The player lifts the first oilcloth bundle. It is heavy but manageable. The Former Editor takes the second. They move across the shore.]

**DEV:** Did you ever publish them?

**FORMER EDITOR:** Some. Not all. Some people changed their minds. Some were dead before I could find them. Some asked me not to use their names.

**DEV:** Do you regret waiting?

**FORMER EDITOR:** Every time I read the dates. Not every time I remember the night.

**DEV:** I don't know what I would have done.

**FORMER EDITOR:** You keep asking what you would have done in someone else's room. You have enough to answer for in your own.

[They reach the far side. The player places the letters on a low stone table.]

**DEV:** There.

**FORMER EDITOR:** Keep the oilcloth dry. It is the only thing in this bundle that still works.

**DEV:** Are you coming?

**FORMER EDITOR:** I have carried them this far. The rest is not yours to finish.

[The Former Editor remains by the table. If the player helped carry both bundles, set `carried_khar_pat_letters`. There is no applause or reward animation.]

### PUR-01-S02 — The Court Poet

**Scene ID:** `PUR-01-S02` · **Target time:** 3 minutes · **Level Design:** [PUR-01 sequence](04-LEVEL-DESIGN.md#89-pur-01-khar-pat)


[Near the old landing, a man sits with a narrow manuscript and a small stringed instrument. His clothing suggests a courtly world, but his posture is relaxed. He watches Dev speak to Virgil before greeting them.]

**COURT POET:** Your companion walks as though the road has offended him.

**DEV:** It usually has.

**VIRGIL:** I have been told this is a shore for poetry.

**COURT POET:** Every shore is a shore for poetry. Some simply have better listeners.

**DEV:** Are you a court poet?

**COURT POET:** I have eaten at courts. I have also eaten outside them. The food differs. The hunger does not.

**DEV:** You served rulers?

**COURT POET:** More than one. A court changes its banners. A poet must learn which words survive the change.

**DEV:** Does that make the poet a servant?

**COURT POET:** Sometimes. Sometimes a witness. Sometimes a man who has mistaken the sound of a patron's applause for the sound of the world.

[The Court Poet opens his manuscript.]

**COURT POET:** I wrote in the language of the court. I listened in the lanes. Neither language belonged to me alone.

**DEV:** Can a language belong to a ruler?

**COURT POET:** A ruler can pay for a manuscript. He cannot command every meaning a listener will find in it.

[He recites a short original Persian couplet. This is newly written for the game and is not an authentic Amir Khusrau quotation.]

**COURT POET — ORIGINAL GAME VERSE, NOT A HISTORICAL QUOTATION (PERSIAN-INSPIRED COURTLY REGISTER):**

> به نام شاه، سخن بر لبان ماست هنوز  
> ولی صدای زمین در نهان ماست هنوز

**Plain Romanised reading:**

> Be naam-e shah, sokhan bar labaan-e maast hanooz  
> Vali sedaaye zamin dar nehaan-e maast hanooz

**English gloss:** In the king's name, words still rest upon our lips; yet the voice of the earth remains hidden within us.

**DEV:** You wrote that for a king?

**COURT POET:** I wrote it where a king could hear it. That is not always the same thing.

**DEV:** And what did he hear?

**COURT POET:** What he was prepared to hear.

**VIRGIL:** A familiar difficulty.

**COURT POET:** Then perhaps your friend has already met my subject.

**DEV:** I have met plenty of people who knew what I meant before I did.

**COURT POET:** That is the danger of being understood too quickly.

[The Court Poet returns the manuscript to its cloth cover.]

**DEV:** Were you happy at court?

**COURT POET:** I was fed. I was heard. I was watched. A man can be all three and still not know whether he is free.

**DEV:** Did you ever write something you regretted?

**COURT POET:** Of course. A poem can outlive the hour in which a man thought he understood it. A ruler may want one thing from it. A child may learn another. A lover may use it to say what the poet never dared to say.

**DEV:** Then what is the poet responsible for?

**COURT POET:** The word he chose. Not every mouth that later carries it. But he must not pretend he did not release it.

[Dev looks toward the Singer of the Western Province, who has been listening from the other end of the landing.]

**COURT POET:** You have come from the west.

**DEV:** Yes.

**COURT POET:** Then go and speak with the one who knows its morning songs. I can tell you how a court remembers a province. He may tell you how a province remembers itself.

### PUR-01-S03 — The Singer of the Western Province

**Scene ID:** `PUR-01-S03` · **Target time:** 3 minutes · **Level Design:** [PUR-01 sequence](04-LEVEL-DESIGN.md#89-pur-01-khar-pat)


[The Singer sits beside a low stone platform. A small hand drum rests at his side. He recognises a word Dev uses while speaking to the Court Poet. The Singer answers in Gujarati.]

**SINGER:** You say that word as though you left it behind.

**DEV:** I grew up with it.

**SINGER:** Then it has not left you.

**DEV:** You know the western province?

**SINGER:** I know some of its mornings. Some of its roads. Some of its songs. No one knows a whole province.

**DEV:** I thought I would find someone who could tell me what happened to it.

**SINGER:** You have found someone who can listen while you ask.

**DEV:** I have been away.

**SINGER:** So have many. They return with maps. The people who stayed have different maps.

[The Singer taps the drum softly.]

**SINGER — ORIGINAL GAME VERSE, NOT A HISTORICAL QUOTATION (GUJARATI BHAKTI-INSPIRED REGISTER):**

> એક વાટ પર પગલાં અનેક, ધૂળ બધાની એક;  
> કોણે ઘર ગુમાવ્યું પૂછ, પછી કરજે વિવેક.

**Plain Romanised reading:**

> Ek vaat par pagla anek, dhool badhaani ek;  
> kone ghar gumavyu poochh, pachhi karje vivek.

**English gloss:** Many footsteps travel one road, and the dust settles on all; first ask who lost a home, then begin to judge.

[This verse is an original game composition in a Gujarati devotional register. It is not an authenticated Narsinh Mehta poem.]

**DEV:** You speak as though the place is still one place.

**SINGER:** It is. That does not mean everyone has been allowed to feel at home in it.

**DEV:** I want to ask you about the last twenty-four years.

**SINGER:** Then ask about the people, not only the years.

### PUR-01-S04 — Dev's lament for the western province

**Scene ID:** `PUR-01-S04` · **Target time:** 8 minutes · **Level Design:** [PUR-01 sequence](04-LEVEL-DESIGN.md#89-pur-01-khar-pat)


[The player may walk between the Singer and a line of seven memory objects. Each object activates a short exchange. The sequence is not a linear lecture. Dev asks questions; the Singer, Court Poet and Virgil respond from their different kinds of knowledge.]

**DEV:** The first date I cannot get past is the twenty-seventh day of the second month in 2002.

**SINGER:** A train burned at a station. Then the violence spread.

**DEV:** I have read the reports.

**SINGER:** Reports are necessary. They are not the same as the houses.

**DEV:** Muslim neighbourhoods were attacked. Families fled. People were killed. The dead were counted, but the living had to keep asking where they could sleep.

**SINGER:** Yes.

**DEV:** There were people who tried to help. There were people who looked away. There were people who joined the mobs. There were offices that failed people. There were accounts that contradicted one another.

**SINGER:** Do not use the contradictions to make the hurt disappear.

**DEV:** I am not.

**SINGER:** Then do not use the hurt to make every other fact disappear either.

**DEV:** I don't know how to hold all of it.

**COURT POET:** A record can hold dates. A song can hold the sound of a name. Neither can contain the whole person.

[The player approaches the next object, a trade-summit invitation and an industrial map.]

**DEV:** A year later, the invitations began to speak of investment. New roads, new power lines, ports, factories, summits. The province was being introduced to people who had never visited it.

**SINGER:** Some of those roads were built. Some of those factories opened. Some people found work. Some villages watched the lorries pass and waited for the promised work to arrive.

**DEV:** The numbers grew.

**SINGER:** Numbers matter. Ask what they count.

**DEV:** And what they leave out?

**SINGER:** Ask who can afford to wait for the answer.

[The player approaches a pair of public banners dated 2014. One shows the end of a long provincial administration; the other shows a national office.]

**DEV:** Then the man who had led the province left for the capital. A state story became a national story.

**COURT POET:** A court may change its city and keep its habits.

**DEV:** People who had argued over the province began arguing over the whole country.

**SINGER:** The people here were still here. They still needed water, work, schools, roads and a place where a dispute could be heard.

**DEV:** But the province had become an example.

**SINGER:** An example is a difficult thing to live inside. Everyone wants it to prove something.

[The player approaches a reservation memorandum and a faded youth rally notice dated 2015.]

**DEV:** In 2015, young people came into the streets asking for reservation and opportunity. They came from a community that had often been described as secure. They said their own future was uncertain.

**SINGER:** A community is not one household. A public description does not pay every child's fees.

**DEV:** The movement became large. It also became contested. Other communities worried about what the demand would mean for them.

**SINGER:** When a door opens for one group, people who have been standing outside for generations may ask why the door was built so narrowly.

**DEV:** And then there was the road in 2016.

[The player approaches a protest route and a court notice. No image of the assault is shown.]

**DEV:** Men were beaten in public because they were Dalit. People protested. Some refused the work and status that had been assigned to them. They marched. They spoke.

**SINGER:** A body should not have to become a demonstration before people agree that it belongs to itself.

**DEV:** I remember the photographs.

**SINGER:** Remember the people too. The photograph is not the person.

**VIRGIL:** You are listening differently now.

**DEV:** I don't know what I am listening for.

**SINGER:** That is not a failure.

[The player reaches two electoral tally boards.]

**DEV:** In 2017 the tally read ninety-nine and seventy-seven.

**COURT POET:** Two numbers. Many houses.

**DEV:** A close contest. People called it a warning. Others called it a recovery. Some said the province had changed its mind. Others said it had not.

**SINGER:** Did every person vote for the same reason?

**DEV:** No.

**SINGER:** Then do not make the tally answer for them.

[The player approaches the 2022 board.]

**DEV:** In 2022 the numbers were one hundred and fifty-six, seventeen and five.

**DEV:** A different result. A different map of representation.

**SINGER:** A result can tell you who won the seats. It cannot tell you what each person feared, hoped, remembered or expected.

**DEV:** People called it a final answer.

**COURT POET:** A poet should distrust any sentence that calls itself final.

[The player approaches a 2026 budget sheet and an industrial proposal.]

**DEV:** And now, in 2026, the public reports speak of a state economy measured in tens of lakh crores. The latest budget projects another eleven per cent rise in nominal output.

**SINGER:** A projection is not a harvest.

**DEV:** The factories are real. The roads are real. The power lines are real.

**SINGER:** So are the people who cannot tell you whether the new road brought them closer to work or farther from the field they lost.

**DEV:** You make every achievement sound uncertain.

**SINGER:** I make every achievement answerable.

**DEV:** What would satisfy you?

**SINGER:** Nothing that can be written in one number. Ask who has water. Ask who has work. Ask who can study. Ask whose complaint is heard. Ask who feels safe returning home. Ask who can disagree without becoming a stranger in their own street.

**DEV:** And if the answer changes from district to district?

**SINGER:** Then your answer must change too.

### PUR-01-S05 — The province as memory, not verdict

**Scene ID:** `PUR-01-S05` · **Target time:** 2 minutes · **Level Design:** [PUR-01 sequence](04-LEVEL-DESIGN.md#89-pur-01-khar-pat)


[The Singer rests his hand on the drum. The Court Poet stands beside the old landing. Dev looks across the tide flats.]

**DEV:** I have heard people call this place a success story.

**SINGER:** It has successes.

**DEV:** I have heard people call it a warning.

**SINGER:** It has warnings.

**DEV:** I have heard people say the old wound explains everything.

**SINGER:** It explains much. It does not explain every school, every factory, every protest, every election or every person who was born after it.

**DEV:** I have heard people say the development explains everything.

**SINGER:** It explains much. It does not make the wound disappear.

**DEV:** Then what is the province?

**SINGER:** A place where people have to live after the argument ends.

**DEV:** And what do I owe it?

**SINGER:** You are asking the wrong person for a debt.

**DEV:** You are the one who asked me to speak.

**SINGER:** I asked you to remember that the place is made of people. What you owe them is not mine to price.

**COURT POET:** A song can travel farther than the singer. A sentence can travel farther than the writer. Both should fear the distance.

**DEV:** I used to think if I could explain the place, I could protect it.

**SINGER:** Did you?

**DEV:** No.

**SINGER:** Then begin with that.

**DEV:** I don't know how to write about it without choosing a side.

**SINGER:** You may have to choose what you stand against. You do not have to choose which people are allowed to matter.

[The Singer plays a short instrumental phrase. No additional verse is added.]

**DEV:** Will I see you again?

**SINGER:** You may hear the song again. That is not the same thing.

[The tide turns. The route toward Savan Dungar becomes visible.]

**Progression:** Set `heard_western_province_lament`. The player may have found all, some or none of the seven memory objects. The main path continues in every case.

---

## PUR-02 — Savan Dungar

**Level Design:** [PUR-02 — Savan Dungar](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)  
**Location:** Savan Dungar and its seven terraces: Rudrai, Nimri Ghat, Dhuvar, Baval Dhaar, Kansari Kot, Amrai and Sanjh Dari  
**When:** Main Purgatorio climb  
**Cast:** Dev, Virgil, Terrace Essayist, Neral, Sovin, Manish Lodhi, Runner, Broker, Critic, other climbers  
**Mode:** Seven short encounters integrated with traversal and physical repair  
**State:** Record `completed_rudrai_repair`, `shared_nimri_objects`, `accepted_personal_agency` and optional terrace discoveries.

### PUR-02-S01 — Rudrai — Pride

**Scene ID:** `PUR-02-S01` · **Target time:** 6 minutes · **Level Design:** [PUR-02 sequence](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)


[The first terrace is a steep shelf of stone. Essayists and commentators carry slabs engraved with their own celebrated sentences. A broken bridge lies ahead. One slab must be moved from a platform to a lower socket without preserving the engraved name.]

**TERRACE ESSAYIST:** I used to think the weight proved the words mattered.

**DEV:** And now?

**TERRACE ESSAYIST:** Now I know I liked seeing my name carved larger than the person I was writing about.

**DEV:** Did the words help anyone?

**TERRACE ESSAYIST:** Some did. That is what made it difficult to stop.

**DEV:** You could have kept writing without the name.

**TERRACE ESSAYIST:** Could you?

**DEV:** I thought the name made people listen.

**TERRACE ESSAYIST:** It did. Then you began writing for the people who knew the name.

[The player moves the stone slab into place. The engraved name faces the wall.]

**TERRACE ESSAYIST:** You can put it down. The sentence will still be there.

**DEV:** And if nobody remembers who wrote it?

**TERRACE ESSAYIST:** Then perhaps someone else can finally read it.

[If the player completes the repair without turning the inscription toward the path, set `completed_rudrai_repair`.]

### PUR-02-S02 — Nimri Ghat — Envy

**Scene ID:** `PUR-02-S02` · **Target time:** 6 minutes · **Level Design:** [PUR-02 sequence](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)


[Two former rivals sit on opposite sides of a narrow ledge. Their eyes are covered with coarse cloth. Two objects with different faction marks lie on separate platforms. They must be carried to a shared resting place. The marks can be removed with a physical tool.]

**NERAL:** I knew his arguments before I knew his face.

**SOVIN:** I knew his face from the posters. I never read the arguments.

**DEV:** You hated each other?

**NERAL:** We needed each other to stay wrong.

**SOVIN:** If he was right, I had to become someone else. I preferred him to be a monster.

**DEV:** And now?

**NERAL:** Now I can hear him breathing.

**SOVIN:** It is irritating.

**NERAL:** You used to say I was incapable of listening.

**SOVIN:** You used to say I was incapable of thinking.

**DEV:** Were either of you right?

**NERAL:** Often enough to make it dangerous.

**SOVIN:** Not often enough to make it useful.

[The player removes the faction marks and places both objects in the shared socket. The bridge forms.]

**DEV:** You can disagree and still share a road.

**NERAL:** We can share a road because we are tired of carrying the other person's face everywhere.

[If the player completes the puzzle without restoring either mark, set `shared_nimri_objects`.]

### PUR-02-S03 — Dhuvar — Wrath

**Scene ID:** `PUR-02-S03` · **Target time:** 7 minutes · **Level Design:** [PUR-02 sequence](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)


[Thick smoke obscures the terrace. Manish Lodhi stands by a low wall. The route ahead is partially visible.]

**DEV:** They built the machine to make people afraid.

**MANISH:** Yes.

**DEV:** They taught people who to hate.

**MANISH:** Yes.

**DEV:** They made the truth difficult to find.

**MANISH:** Yes.

**DEV:** Then what could anyone have done?

**MANISH:** You have described the walls. You have not described the hands.

**DEV:** The hands were trained.

**MANISH:** Training is not a chain around every finger.

**DEV:** You make it sound simple.

**MANISH:** It is not simple. It is still a choice. A rigged room is not an empty room. Someone still decides whether to lock the door behind them.

**DEV:** So everyone is responsible?

**MANISH:** Everyone is responsible for what they can choose. Not everyone has the same choices. If you erase the difference, you become cruel. If you erase choice, you become comfortable.

**DEV:** I told myself the larger truth mattered more.

**MANISH:** That is a very large blanket. It covers a great deal.

**DEV:** What if the person making the choice is afraid?

**MANISH:** Then ask what they were afraid of. Ask what it would have cost them. Ask who else was in danger. Do not make the answer before you have listened.

**DEV:** And if they still chose to hurt someone?

**MANISH:** Then do not pretend the fear did it with their hands.

[Manish points to the wall. The player must open a low ventilation panel and move through the clearing smoke.]

**DEV:** You never sound angry.

**MANISH:** I have been angry. It did not always make me wise.

**DEV:** What did?

**MANISH:** Having to live beside the people I was angry with.

[If Dev acknowledges that systems shaped his choices but did not make every decision inevitable, set `accepted_personal_agency`.]

### PUR-02-S04 — Baval Dhaar — Sloth

**Scene ID:** `PUR-02-S04` · **Target time:** 4 minutes · **Level Design:** [PUR-02 sequence](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)


[A narrow ridge follows the mountain. Runners repeatedly approach a bridge, stop, retreat and begin again. One Runner stands by a marker.]

**RUNNER:** There was always another meeting. Another appeal. Another reason not to be the first name on the page.

**DEV:** Were you afraid?

**RUNNER:** Of course.

**DEV:** Then what should you have done?

**RUNNER:** I should have stopped pretending that fear was a philosophy.

**DEV:** What if speaking had made it worse?

**RUNNER:** It might have. Some people were right to be careful. I was careful long after the danger had changed.

**DEV:** How were you supposed to know?

**RUNNER:** I wasn't. That is why I should have asked someone outside my own fear.

[The player opens a gate by moving a counterweight while the runners continue their loop.]

**DEV:** They never cross.

**VIRGIL:** They are still waiting for certainty.

**DEV:** Perhaps certainty would help.

**VIRGIL:** It would help many things. It is rarely available before the choice.

### PUR-02-S05 — Kansari Kot — Avarice and Prodigality

**Scene ID:** `PUR-02-S05` · **Target time:** 6 minutes · **Level Design:** [PUR-02 sequence](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)


[The terrace is filled with containers, contract boxes and decorative gifts. Brokers and ambitious reformers lie face-down in dust. A Broker sits beside a scale whose weights never settle.]

**BROKER:** I bought access. Then I bought a reputation for giving it away.

**DEV:** Did it satisfy you?

**BROKER:** For a while. Then the room got larger.

**DEV:** What did you want?

**BROKER:** To stop being afraid that I was ordinary.

**DEV:** You could have given the money away.

**BROKER:** I did.

**DEV:** Then what was wrong?

**BROKER:** I made sure everyone knew. I wanted the receipt to be larger than the gift.

**DEV:** And the people who received it?

**BROKER:** Some were helped. Some were made grateful. Some were photographed. I told myself the help mattered more than the arrangement.

**DEV:** Did it?

**BROKER:** To the person who needed it, perhaps. To me, the arrangement mattered more than I admitted.

[The player redistributes weights from an overloaded chest into several smaller containers. The scale balances only when no single container holds all the weight.]

**VIRGIL:** You are looking for the correct amount.

**DEV:** Isn't that what a scale is for?

**VIRGIL:** Sometimes it tells you that the question is too small.

### PUR-02-S06 — Amrai — Gluttony

**Scene ID:** `PUR-02-S06` · **Target time:** 5 minutes · **Level Design:** [PUR-02 sequence](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)


[An orchard appears beyond a dry channel. Fruit hangs just beyond reach. A Critic sits under a tree with a stack of notes, each listing the faults of a different person.]

**CRITIC:** I could tell you what everyone had done wrong.

**DEV:** Could you tell them what they needed?

**CRITIC:** I was busy being right.

**DEV:** Were you?

**CRITIC:** Often enough to become unbearable.

**DEV:** Did you listen to anyone?

**CRITIC:** I listened for the part I could correct.

**DEV:** That isn't listening.

**CRITIC:** I know.

**DEV:** When did you stop?

**CRITIC:** When the people I wrote about stopped coming to me. I told myself they were afraid of the truth. It took longer to understand that they were tired of being consumed by it.

[The player observes a dry channel, follows a small water line and moves a stone gate. The irrigation route reaches the orchard. Fruit falls within reach.]

**CRITIC:** You found the water.

**DEV:** It was there.

**CRITIC:** Most things are there before we learn to look.

### PUR-02-S07 — Sanjh Dari — Borrowed Identity

**Scene ID:** `PUR-02-S07` · **Target time:** 5 minutes · **Level Design:** [PUR-02 sequence](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)


[A wall of fire cuts across the path. The flames do not burn the body. They consume banners, badges, printed labels and public titles carried by travellers. Dev sees fragments of words from his old essays disappear.]

**DEV:** What if I come out with nothing?

**VIRGIL:** You will come out with what you carried honestly.

**DEV:** And if that is not enough?

**VIRGIL:** Then you will know it was yours.

[Dev steps toward the fire. His old public labels begin to fall away.]

**DEV:** I used to know what to call myself.

**VIRGIL:** You still do.

**DEV:** Essayist. Dissenter. Patriot. Critic.

**VIRGIL:** Those are things you did. They are not the whole person who did them.

**DEV:** What am I supposed to leave here?

**VIRGIL:** Whatever you cannot carry without making it someone else's burden.

[Dev crosses. Virgil remains just beyond the flames.]

### PUR-02-S08 — Virgil's farewell

**Scene ID:** `PUR-02-S08` · **Target time:** 5 minutes · **Level Design:** [PUR-02 sequence](04-LEVEL-DESIGN.md#810-pur-02-savan-dungar)


[The path opens onto a quiet summit threshold. Virgil has brought Dev as far as his sight can reach. No grand orchestral cue. The mountain wind is audible.]

**DEV:** You knew where every path led.

**VIRGIL:** No.

**DEV:** You brought me here.

**VIRGIL:** I brought you to the edge of what I can explain.

**DEV:** What happens now?

**VIRGIL:** Someone else will walk with you.

**DEV:** Will I see you again?

**VIRGIL:** You will remember the road. That is not the same thing.

**DEV:** I thought you would have an answer.

**VIRGIL:** I have several. They are not all useful.

**DEV:** You have been with me since the forest.

**VIRGIL:** I have walked beside you.

**DEV:** Is that not the same?

**VIRGIL:** It is close enough to hurt when it ends.

[Dev looks toward the path above.]

**DEV:** I don't know what I would have done without you.

**VIRGIL:** You would have done something. I do not know whether it would have helped.

**DEV:** You make even a goodbye sound like an argument.

**VIRGIL:** It is the only form you have consistently listened to.

[For the first time, Virgil allows a small smile.]

**DEV:** Thank you.

**VIRGIL:** Do not make me responsible for what you do next.

**DEV:** I won't.

**VIRGIL:** You say that now.

[Virgil steps back. He does not vanish. Dev walks up the final slope alone.]

**Progression:** Set `virgil_departed`. Trigger PUR-03 at the garden threshold.

---

## PUR-03 — Vasantara

**Level Design:** [PUR-03 — Vasantara](04-LEVEL-DESIGN.md#811-pur-03-vasantara)  
**Location:** Vasantara, Nirjari and Smarai  
**When:** Summit of Savan Dungar  
**Cast:** Dev, Beatrice (player-customisable), Gayatri as a memory echo  
**Mode:** Quiet exploration, guide customisation, stream choice and memory sequence  
**State:** Record `chose_nirjari`, `chose_smarai`, `chose_both_memories` as applicable. No choice erases accountability.

### PUR-03-S01 — Beatrice at the garden threshold

**Scene ID:** `PUR-03-S01` · **Target time:** 4 minutes · **Level Design:** [PUR-03 sequence](04-LEVEL-DESIGN.md#811-pur-03-vasantara)


[Vasantara is a wind-swept courtyard, neither a palace nor a reward chamber. Water moves across stone channels. Beatrice stands at the far edge of the garden.]

**BEATRICE:** You expected a gate.

**DEV:** I expected a verdict.

**BEATRICE:** You have spent a long time asking for one.

**DEV:** Is this the end?

**BEATRICE:** It is the end of this climb.

**DEV:** Where is Virgil?

**BEATRICE:** Where his road ends.

**DEV:** Is he gone?

**BEATRICE:** He has not failed you. A guide can only take you as far as the guide's sight reaches.

**DEV:** And yours?

**BEATRICE:** We will find out.

[The player customises Beatrice by selecting a photograph, cropping the portrait surface and choosing a displayed name. The image remains local and cosmetic.]

**BEATRICE:** You have chosen a face.

**DEV:** I thought it would make this easier.

**BEATRICE:** Does it?

**DEV:** Not particularly.

**BEATRICE:** Then it has not made anything worse.

### PUR-03-S02 — The two streams

**Scene ID:** `PUR-03-S02` · **Target time:** 7 minutes · **Level Design:** [PUR-03 sequence](04-LEVEL-DESIGN.md#811-pur-03-vasantara)


[The player approaches Nirjari. The water is clear and slow. It catches the light but does not reflect the player's face.]

**DEV:** Is this the river that makes you forget?

**BEATRICE:** It softens the grip of the worst memory.

**DEV:** Does it remove the event?

**BEATRICE:** No.

**DEV:** Does it make the person I hurt less hurt?

**BEATRICE:** No.

**DEV:** Then what does it do?

**BEATRICE:** It lets memory become something you can carry without pressing it against the wound every moment.

[The player approaches Smarai. This water is clear and bright, moving over small stones.]

**DEV:** And this one?

**BEATRICE:** It restores the memory of good actions.

**DEV:** So one erases the bad and the other adds the good.

**BEATRICE:** You are still trying to balance a ledger.

**DEV:** How else do you judge a life?

**BEATRICE:** Carefully. And with less confidence than you want.

**DEV:** If I remember the good, does it balance the bad?

**BEATRICE:** No. A good action is not a payment. A bad action is not the whole of a person.

**DEV:** Then why remember either?

**BEATRICE:** Because you have been living as though the worst thing you did were the only thing that ever happened.

[Player choice: drink from Nirjari, Smarai or both. The sequence is quiet, with no score change.]

If the player drinks from Nirjari:

**DEV:** I don't want to forget what happened.

**BEATRICE:** Then don't. Forgetting the grip is not the same as erasing the fact.

If the player drinks from Smarai:

**DEV:** I have been afraid that remembering anything good would make me dishonest.

**BEATRICE:** It would be dishonest only if you used it to hide what happened.

If the player drinks from both:

**DEV:** I thought remembering one would betray the other.

**BEATRICE:** Memory is not a courtroom. It can hold more than one truth.

[Record the selected stream flags. The player may revisit the channels, but no further dialogue is required.]

### PUR-03-S03 — Gayatri's memory

**Scene ID:** `PUR-03-S03` · **Target time:** 7 minutes · **Level Design:** [PUR-03 sequence](04-LEVEL-DESIGN.md#811-pur-03-vasantara)


[In a sheltered part of the garden, a brief image of Gayatri appears. It is a memory, not a second physical meeting. She is arranging books in the reading room.]

**GAYATRI — MEMORY:** You used to leave the hard books open on the table.

**DEV:** I thought someone might pick them up.

**GAYATRI — MEMORY:** Someone did. Then they had to move your cup before they could read.

**DEV:** I was going to put it away.

**GAYATRI — MEMORY:** You were going to do many things.

[The memory fades. Beatrice has not been watching Dev's private memory.]

**DEV:** I thought I would find her here.

**BEATRICE:** You found a memory of her.

**DEV:** Is that supposed to be enough?

**BEATRICE:** It is what happened.

**DEV:** I am still going to see her?

**BEATRICE:** That is the road you have chosen.

**DEV:** And if I am not allowed to stay?

**BEATRICE:** You have arrived at a place where you are still asking for a verdict.

**DEV:** You keep saying that.

**BEATRICE:** You keep asking for one.

[The upper path opens. Beatrice waits until Dev begins walking, then follows.]

**Progression:** Set the stream-selection flags. Transition to Taraval.

---

**End of Screenplay Chunk 3.**


---

# PART IV — PARADISO

## PAR-01 — Taraval

**Level Design:** [PAR-01 — Taraval](04-LEVEL-DESIGN.md#812-par-01-taraval)  
**Location:** Taraval, Spheres 1 to 3: Moon, Mercury and Venus  
**When:** First Paradiso chapter, after Vasantara  
**Cast:** Dev, Beatrice, Moon Clerk, Teacher Poet, Small Administrator, Princess Singer, two former firebrands  
**Historical literary references:** Savitribai Phule and Mirabai  
**Mode:** Three connected encounters, optional reading and short environmental interactions  
**State:** Record `heard_teacher_poet`, `heard_princess_singer`, and `saw_small_repairs`.

### PAR-01-S01 — Sphere 1 — The Moon: Imperfect Courage

**Scene ID:** `PAR-01-S01` · **Target time:** 5 minutes · **Level Design:** [PAR-01 sequence](04-LEVEL-DESIGN.md#812-par-01-taraval)


[Taraval opens into a silver-lit courtyard. Translucent figures stand near a classroom and a row of filing desks. A Moon Clerk sits beside a form with two signatures. She is not hiding the paper.]

**DEV:** You signed it.

**MOON CLERK:** I did.

**DEV:** You knew what it meant.

**MOON CLERK:** I knew what the first page meant. I did not know what the second office would do with it.

**DEV:** You could have refused.

**MOON CLERK:** Yes.

**DEV:** Then why didn't you?

**MOON CLERK:** Because a child was behind the door. I chose the danger I could see. I have spent a long time asking whether I should have seen further.

**DEV:** Do you regret it?

**MOON CLERK:** I regret the harm. I do not regret keeping the child alive.

**DEV:** Those two things can both be true?

**MOON CLERK:** They were true before you arrived.

**DEV:** Did you ever tell anyone what happened?

**MOON CLERK:** I wrote it down. The office asked me to use the approved form. The approved form had no space for the second office.

**DEV:** So you left it blank?

**MOON CLERK:** I wrote in the margin.

**DEV:** Did they read it?

**MOON CLERK:** They read it well enough to ask me to submit a clean copy.

**DEV:** And did you?

**MOON CLERK:** I kept both.

[The player may inspect the two versions of the form. The second has a margin note that changes the meaning of the first. No object is destroyed or hidden.]

**BEATRICE:** You used to ask whether a person was innocent or guilty.

**DEV:** I still need to know.

**BEATRICE:** Sometimes you need to know what happened first.

### PAR-01-S02 — The Teacher Poet

**Scene ID:** `PAR-01-S02` · **Target time:** 7 minutes · **Level Design:** [PAR-01 sequence](04-LEVEL-DESIGN.md#812-par-01-taraval)


[The classroom is simple. It contains low desks, chalk, a wall map, a water pot and books that have been repaired many times. A woman teacher is helping a girl sound out a word. She finishes the lesson before turning to Dev.]

**TEACHER POET:** You have come to ask about the school.

**DEV:** I thought I would ask about you.

**TEACHER POET:** Then you will have to wait until the child has finished reading.

[The girl completes the word. The teacher gives her the book, not praise.]

**TEACHER POET:** Take it home. Bring it back with the page turned.

**CHILD:** What if I cannot read the next one?

**TEACHER POET:** Then bring that page too.

[The child leaves.]

**DEV:** You opened a school for girls.

**TEACHER POET:** We opened a place where girls could learn.

**DEV:** People opposed you.

**TEACHER POET:** People opposed the idea. Some opposed the sight of us walking to the classroom. Some threw things. Some told the families that education would make their daughters disobedient.

**DEV:** Did it?

**TEACHER POET:** It made them able to read the rules they were expected to obey.

**DEV:** Did you think education would change the whole society?

**TEACHER POET:** I thought a child should not have to wait for society to become good before being taught.

**DEV:** What did the books give them?

**TEACHER POET:** A way to ask who had written the book.

[She takes a folded page from the desk.]

**TEACHER POET:** I wrote for people who were told that learning was not meant for them. The words should be plain enough to enter a home.

[She recites.]

**TEACHER POET — ORIGINAL GAME VERSE, NOT A HISTORICAL QUOTATION (MARATHI-INSPIRED PUBLIC POETRY):**

> उघड दार हे ज्ञानाचे, वाट न पाहू कुणाची;  
> अक्षर ज्याच्या हाती नाही, दुनिया त्याची कुणाची?

**Plain Romanised reading:**

> Ughad daar he dnyanache, vaat na pahu kunachi;  
> akshar jyachya haati nahi, duniya tyachi kunachi?

**English gloss:** Open the door of knowledge; do not wait for anyone. If a person is denied letters, whose world is it that they are expected to live in?

[The verse is newly written for the game. It is not a Savitribai Phule quotation.]

**DEV:** You make it sound like a door.

**TEACHER POET:** It is a door. Someone has to open it. Someone has to keep it open. Someone has to make sure the next child can find it.

**DEV:** What if the school is small?

**TEACHER POET:** Then it is a small school. Do not ask the school to become a kingdom before you let a child enter.

**DEV:** I have spent years writing about systems.

**TEACHER POET:** Then write about the classroom too.

**DEV:** A classroom is not a system.

**TEACHER POET:** It is a room where a system decides who may sit.

[The teacher returns the folded page to the desk.]

**BEATRICE:** You were drawn to actions large enough to be remembered. Most lives are kept alive by smaller ones.

**DEV:** A school can still be used to teach the wrong things.

**TEACHER POET:** Of course. That is why the child must learn to read, not merely repeat.

[The player may inspect the school register. The entries record attendance, books borrowed and names that were once missing from the roll.]

### PAR-01-S03 — Sphere 2 — Mercury: Measured Ambition

**Scene ID:** `PAR-01-S03` · **Target time:** 4 minutes · **Level Design:** [PAR-01 sequence](04-LEVEL-DESIGN.md#812-par-01-taraval)


[A quiet civic repair site surrounds a working water line. A Small Administrator checks a pipe joint while two workers move tools. There are no banners or inauguration platform.]

**ADMINISTRATOR:** We repaired the water line. We kept the school open. We stopped one eviction. None of it changed the Republic.

**DEV:** Then what was it worth?

**ADMINISTRATOR:** Ask the people who drank the water.

**DEV:** You had no larger ambition?

**ADMINISTRATOR:** I had several. They were all larger than the budget.

**DEV:** Did you compromise?

**ADMINISTRATOR:** Every day. The pipe needed a part we could not buy. The school needed a teacher we could not appoint. The family needed a week before the notice took effect. I decided which thing could wait and then had to see the people who waited.

**DEV:** How do you know whether you chose correctly?

**ADMINISTRATOR:** Sometimes I don't. Sometimes I go back and ask what happened.

**DEV:** What if you cannot repair it?

**ADMINISTRATOR:** Then I say what I tried, what failed and who has to decide next. A small repair is not a promise that nothing else is broken.

[The player may inspect the water valve and help turn it. The pipe begins to flow. No triumphal music.]

**DEV:** It does not look like much.

**ADMINISTRATOR:** It is enough to fill a pot.

### PAR-01-S04 — Sphere 3 — Venus: Transformed Passion

**Scene ID:** `PAR-01-S04` · **Target time:** 6 minutes · **Level Design:** [PAR-01 sequence](04-LEVEL-DESIGN.md#812-par-01-taraval)


[The light becomes warm and rose-coloured. A woman sings in a small courtyard. Her clothes suggest a courtly upbringing, but she stands without a court around her. Two former firebrands sit nearby, now sharing a task.]

**PRINCESS SINGER:** You have come a long way to ask whether a person may choose what they love.

**DEV:** I have met people who used love to excuse what they did.

**PRINCESS SINGER:** Then you have met people who were afraid to name their hunger.

**DEV:** Is devotion different?

**PRINCESS SINGER:** It can be. It can also become another cage if someone else claims the right to define it.

**DEV:** You left a life that had been chosen for you.

**PRINCESS SINGER:** I left a place where every door had already been named mine.

**DEV:** Did you not feel afraid?

**PRINCESS SINGER:** Fear came with me. It did not get to choose my direction.

[She begins a short original song. The meter is loose and devotional, drawing on Rajasthani and Braj registers. This is not an authentic Mirabai composition.]

**PRINCESS SINGER — ORIGINAL GAME VERSE, NOT A HISTORICAL QUOTATION (RAJASTHANI/BRAJ-INSPIRED PADA):**

> म्हारो मन श्याम संग लाग्यो, राज री रीत न भावे;  
> पग पग रोकै जग सारा, प्रीत कहाँ रुक पावे?

**Plain Romanised reading:**

> Mhaaro man Shyam sang laagyo, raaj ri reet na bhaave;  
> pag pag rokai jag saara, preet kahaan ruk paave?

**English gloss:** My heart has joined itself to Shyam; the customs of the palace no longer please it. The world may block each step, but where can love be made to stop?

[The Princess Singer lets the final note fall without ornament.]

**DEV:** Did you ever wish you had stayed?

**PRINCESS SINGER:** I have missed people. I have missed rooms. I have missed the sound of a place that no longer holds me. That is not the same as wishing I had surrendered my life.

**DEV:** And the people who loved you?

**PRINCESS SINGER:** Some loved the person. Some loved the role. Some could not tell the difference.

[One of the former firebrands speaks while tying a bundle.]

**FORMER FIREBRAND:** I thought intensity was proof of sincerity.

**DEV:** Wasn't it?

**FORMER FIREBRAND:** Sometimes. Sometimes it was only noise that made me feel alive.

**SECOND FIREBRAND:** We used to think if the other person stopped being our enemy, we would have nothing left to say.

**DEV:** And now?

**SECOND FIREBRAND:** Now we have to learn how to talk about something else.

**PRINCESS SINGER:** Passion is not made smaller when it becomes kind.

[The player may remain and listen to the song's instrumental refrain. The path opens toward Sukhavan.]

**Progression:** Set `heard_teacher_poet` and `heard_princess_singer` when the encounters are completed. Transition to Sphere 4.

---

## PAR-02 — Sukhavan

**Level Design:** [PAR-02 — Sukhavan](04-LEVEL-DESIGN.md#813-par-02-sukhavan)  
**Location:** Sukhavan, Spheres 4 to 8: Sun, Mars, Jupiter, Saturn and Fixed Stars  
**When:** Second Paradiso chapter  
**Cast:** Dev, Beatrice, Reforming Lexicographer, Inner Scholar, Outer Scholar, Ancestor, Manish Lodhi, Piuba, the Just, Three Quiet Voices  
**Historical literary references:** Narmad and the Cacciaguida / Jayaprakash Narayan functions  
**Mode:** Rotating-ring puzzle, archive notebook, regional inheritance conversation, character returns and three quiet questions  
**State:** Record `aligned_two_garlands`, `heard_ancestor_history`, `rejected_false_certainty` and selected answers to the Three Quiet Tests.

### PAR-02-S01 — Sphere 4 — The Sun: The Two Garlands

**Scene ID:** `PAR-02-S01` · **Target time:** 6 minutes · **Level Design:** [PAR-02 sequence](04-LEVEL-DESIGN.md#813-par-02-sukhavan)


[Two concentric garlands of light rotate slowly. One is made of old manuscripts, oral histories and inherited forms. The other is made of scientific instruments, public records and critical essays. Neither has a throne. The player must rotate each ring until both retain their own pattern while sharing a common centre.]

**INNER SCHOLAR:** We preserved memory and sometimes mistook age for truth.

**OUTER SCHOLAR:** We challenged superstition and sometimes mistook suspicion for intelligence.

**INNER SCHOLAR:** We protected belonging and sometimes made belonging conditional.

**OUTER SCHOLAR:** We defended independence and sometimes forgot that people need one another.

**DEV:** Which of you is right?

**BOTH:** Often, neither alone.

**BEATRICE:** They have not stopped disagreeing. They have stopped treating disagreement as proof of corruption.

**DEV:** You speak as though both traditions have equal claims.

**INNER SCHOLAR:** They do not make equal claims about every question.

**OUTER SCHOLAR:** Some claims are better supported than others. We are not asking you to pretend otherwise.

**DEV:** Then what are you asking?

**INNER SCHOLAR:** To know what your tradition has taught you.

**OUTER SCHOLAR:** And to know when it has taught you something false.

**DEV:** What if the truth embarrasses the people who gave me my language?

**INNER SCHOLAR:** Then it is still the truth.

**OUTER SCHOLAR:** And if your criticism becomes contempt, it is still contempt.

[The player rotates the two rings. The mechanism opens only when each ring keeps its own alignment while sharing a central axis.]

**DEV:** I used to think one side had to be defeated before anything could be built.

**BEATRICE:** You were looking for a victory where a relationship was required.

### PAR-02-S02 — The Reforming Lexicographer

**Scene ID:** `PAR-02-S02` · **Target time:** 4 minutes · **Level Design:** [PAR-02 sequence](04-LEVEL-DESIGN.md#813-par-02-sukhavan)


[An alcove contains word lists, a handwritten dictionary, pages of essays and a map of the western province. A man sits among the papers. His clothes and tools suggest a nineteenth-century writer and reformer. He is known in the creator's private reference as the Reforming Lexicographer.]

**LEXICOGRAPHER:** You have been looking at the map.

**DEV:** The names changed.

**LEXICOGRAPHER:** Names always change. Sometimes the people notice. Sometimes the map notices first.

**DEV:** You tried to give a language a dictionary.

**LEXICOGRAPHER:** I tried to write down the words people were already using. A dictionary is not a fence. It is a record of what a language has carried.

**DEV:** Did you want people to be proud of their language?

**LEXICOGRAPHER:** I wanted them to know it could do more than repeat the words of a court.

**DEV:** And the province?

**LEXICOGRAPHER:** A people may love the place they come from. But pride becomes a prison when it demands that everyone speak with one mouth.

[He opens a notebook.]

**LEXICOGRAPHER:** A language needs words for its own failures too.

[He recites a short original Gujarati verse. It is not taken from Narmad's published work.]

**LEXICOGRAPHER — ORIGINAL GAME VERSE, NOT A HISTORICAL QUOTATION (NINETEENTH-CENTURY GUJARATI PUBLIC-POETRY PASTICHE):**

> નામ લખું તો નગર જાગે, નામ મિટે તો કોણ?  
> શબ્દ જો કામે ના આવે, શાને આ લેખન?

**Plain Romanised reading:**

> Naam lakhun to nagar jaage, naam mite to kon?  
> Shabd jo kaame na aave, shaane aa lekhan?

**English gloss:** When I write a name, the town wakes; when the name is erased, who remains? If a word cannot serve a life, why do I write at all?

**DEV:** You wanted to define the people.

**LEXICOGRAPHER:** I wanted to give them tools to describe themselves.

**DEV:** Is there a difference?

**LEXICOGRAPHER:** There must be. Otherwise the dictionary becomes another authority.

**DEV:** What happens when a word becomes a slogan?

**LEXICOGRAPHER:** It can gather people. It can also narrow what they are allowed to mean.

**DEV:** I have done that with sentences.

**LEXICOGRAPHER:** Then keep a record of the people who had to live beneath them.

[Dev closes the notebook carefully.]

### PAR-02-S03 — Sphere 5 — Mars: The Ancestor

**Scene ID:** `PAR-02-S03` · **Target time:** 13 minutes · **Level Design:** [PAR-02 sequence](04-LEVEL-DESIGN.md#813-par-02-sukhavan)


[A cross-shaped constellation appears against a deep blue field. An old man stands on a low stone platform. He is the Ancestor, a fictional composite. He does not wear a crown or insignia. Manish Lodhi stands nearby.]

**MANISH:** You look smaller from here.

**DEV:** So does everything.

**MANISH:** That is not the same as meaning less.

[The Ancestor approaches. He looks at Dev without ceremony.]

**ANCESTOR:** You have come from the western province.

**DEV:** Yes.

**ANCESTOR:** Your speech carries it.

**DEV:** So I have been told.

**ANCESTOR:** You sound as though you are apologising for it.

**DEV:** I have spent a long time hearing people use it as proof.

**ANCESTOR:** Proof of what?

**DEV:** That the province is the future. That it is the past. That it is a warning. That it is a model. That it is an answer.

**ANCESTOR:** A place is a poor answer to a question asked by people who do not live there.

**DEV:** You remember what it was like before the rupture?

**ANCESTOR:** I remember a great many things. Do not mistake my memory for a complete history.

**DEV:** People tell stories about a better past when they want the present to obey them.

**ANCESTOR:** Yes. Nostalgia is a convenient historian. But a lie about the past does not make every good thing in it false.

**DEV:** What was worth keeping?

**ANCESTOR:** A guest could enter a house before his politics were known. A neighbour could disagree with you over a cup and still help carry water the next morning. A teacher could give a child a book without asking which family had sent her. People argued. People excluded. People were cruel. There were little kings in every lane. But there were also habits of care that no ruler invented.

**DEV:** You make it sound like a story.

**ANCESTOR:** It was a life. Stories came afterwards.

**DEV:** What do you remember about 2002?

[The Ancestor does not answer immediately. The constellation turns slowly.]

**ANCESTOR:** I remember the names that stopped being spoken in public. I remember the houses that remained empty. I remember people who crossed a street because they did not know which neighbour would recognise them. I remember others who carried food, opened doors or tried to get a frightened family somewhere safe. I remember that the same date did not mean the same thing to every person who survived it.

**DEV:** Did the province recover?

**ANCESTOR:** A road can be repaired while a family is still waiting for an answer. A shop can open while a neighbour does not return. Recovery is not one thing.

**DEV:** Then came the investment story. The factories. The summits. The infrastructure. The promise that the province could show the rest of the country what was possible.

**ANCESTOR:** Some promises became roads and plants and work. Some became documents. Some became expectations that were never equally shared.

**DEV:** Was it wrong to want those things?

**ANCESTOR:** No. A child needs a school and a household needs a wage. A road can save a journey. An industry can give a village work. But a new building does not answer every old question.

**DEV:** In 2014, the man who led the province became the leader of the country.

**ANCESTOR:** A public office changed hands. The province became part of a national argument.

**DEV:** And people began to speak as though every achievement and every failure belonged to one man.

**ANCESTOR:** That is what happens when a whole place is made to wear one face.

**DEV:** Then the young came into the streets in 2015. They asked for reservation, opportunity, a future. A year later, others marched after men were beaten because they were Dalit.

**ANCESTOR:** Two different struggles. Do not make them identical because they happened near one another in time.

**DEV:** They both asked whether the promise of the province reached everyone.

**ANCESTOR:** Yes. But each group carried its own history, its own language and its own demand. If you turn them into one symbol, you will not have understood either.

**DEV:** Then the elections. One result close. Another enormous. People tried to read the whole future from the numbers.

**ANCESTOR:** A vote is an act. A tally is the record of acts. Neither is the private diary of a whole population.

**DEV:** How do you know what people wanted?

**ANCESTOR:** You ask them. And then you ask again when the circumstances change.

**DEV:** The reports now speak of tens of lakh crores. Roads, ports, factories, power, new projects. The budget projects more growth.

**ANCESTOR:** Those numbers matter. So do the assumptions beneath them. A projection is a promise made by arithmetic. A household lives in time.

**DEV:** You keep returning to the household.

**ANCESTOR:** Because that is where the country is eaten, washed, taught, argued over and repaired.

**DEV:** What should I say about the province when I return?

**ANCESTOR:** Say what you know. Say what you do not know. Keep the date beside the claim. Do not turn a person into a statistic because the statistic fits your sentence. Do not turn a tragedy into the whole identity of a place. Do not turn a new road into proof that every old wound has closed.

**DEV:** What if people demand that I choose a side?

**ANCESTOR:** You will have to choose what you stand against. You do not have to choose which people are allowed to matter.

**DEV:** And if I speak against the throne and the crowd?

**ANCESTOR:** You will be called a traitor by one and a coward by the other.

**DEV:** You sound certain.

**ANCESTOR:** I am warning you, not predicting the weather.

**DEV:** Is that what happened to you?

**ANCESTOR:** I was not always brave. I was not always right. I was sometimes welcomed, sometimes ignored and sometimes punished for the wrong reason. Do not use my life as proof that your own path is correct.

**DEV:** Then what do I do?

**ANCESTOR:** You will speak without a tribe. You will disappoint the throne and the crowd. You will be lonely.

**DEV:** Is that a prophecy?

**ANCESTOR:** It is a warning. Do not mistake loneliness for proof that you are right.

[Manish steps closer.]

**MANISH:** You look smaller from here.

**DEV:** You said that already.

**MANISH:** I know. I wanted to see whether you would answer differently.

**DEV:** I don't think I have.

**MANISH:** Then keep walking until you do.

[The Ancestor steps back. He does not disappear; the constellation carries the scene onward.]

### PAR-02-S04 — Sphere 6 — Jupiter: The Unlikely Just

**Scene ID:** `PAR-02-S04` · **Target time:** 5 minutes · **Level Design:** [PAR-02 sequence](04-LEVEL-DESIGN.md#813-par-02-sukhavan)


[Ordinary, unlabeled souls form a vast balance of light. There are no banners, categories or visible ranks. Piuba stands among them.]

**DEV:** You are here.

**PIUBA:** You sound surprised.

**DEV:** I thought I understood your place.

**PIUBA:** You understood the bag.

**DEV:** I thought taking it meant accepting the story printed on it.

**PIUBA:** I took the food. I did not give them my mind.

**DEV:** I wrote about people like you.

**PIUBA:** You wrote about a crowd. I was trying to get home before the rain.

**DEV:** I made you into an argument.

**PIUBA:** You made many people into arguments. That is what a page can do when the writer forgets it is full of people.

**DEV:** I am sorry.

**PIUBA:** I heard you the first time.

**DEV:** I don't know what else to say.

**PIUBA:** Then maybe listen for a while.

[A wider voice gathers from the surrounding lights.]

**THE JUST:** You have been measuring justice from a distance. You have mistaken the part you can see for the whole.

**DEV:** Then how am I supposed to judge?

**THE JUST:** With care. With evidence. With humility. And with the knowledge that your sight remains finite.

**DEV:** What if I get it wrong?

**THE JUST:** Then correct what you can. Do not make certainty the price of beginning.

[Piuba turns back toward the other souls. She does not offer a private reconciliation.]

### PAR-02-S05 — Sphere 7 — Saturn: The Contemplatives

**Scene ID:** `PAR-02-S05` · **Target time:** 3 minutes · **Level Design:** [PAR-02 sequence](04-LEVEL-DESIGN.md#813-par-02-sukhavan)


[A ladder of quiet glass rises into darkness. The player climbs slowly. Looking down, Avarta becomes a tiny blue-grey shape, then a point.]

**DEV:** All of it.

**BEATRICE:** Yes.

**DEV:** The banners. The towers. The broadcasts. The borders. The whole fight.

**BEATRICE:** It mattered to the people living in it.

**DEV:** It looks so small.

**BEATRICE:** Scale is not a verdict either.

**DEV:** I thought if I could understand the whole thing, I could explain why people did what they did.

**BEATRICE:** You wanted the whole thing to fit inside an argument.

**DEV:** Doesn't it?

**BEATRICE:** No.

[The camera holds. Do not add explanatory music or another speech.]

### PAR-02-S06 — Sphere 8 — The Fixed Stars: The Three Quiet Tests

**Scene ID:** `PAR-02-S06` · **Target time:** 4 minutes · **Level Design:** [PAR-02 sequence](04-LEVEL-DESIGN.md#813-par-02-sukhavan)


[Three points of light appear. Each voice speaks from a different direction. They are not judges and do not grade answers.]

**FIRST VOICE:** What do you still believe, now that your heroes have fallen?

[Player response options:]
- "That people deserve dignity even when I disagree with them."
- "That truth matters, even when it embarrasses my side."
- "I don't know what I believe without someone to argue against."

[The answer is recorded as a spoken belief, not a moral score.]

**SECOND VOICE:** What do you still hope for, knowing no perfect republic waits below?

[Player response options:]
- "That people can make something kinder without making it pure."
- "That I can repair one thing I once helped break."
- "I don't know how to hope without expecting to be disappointed."

[The answer is recorded.]

**THIRD VOICE:** Who do you love, once the arguments end?

[Player response options:]
- "Gayatri."
- "My answer has always been Gayatri."
- "I never stopped."

[The voices do not react. The lights remain where they are.]

**Progression:** If Dev gives an answer that leaves room for uncertainty rather than claiming complete knowledge, set `rejected_false_certainty`. The route opens toward Antar Pol.

---

## PAR-03 — Antar Pol and Anant Aangan

**Level Design:** [PAR-03 — Antar Pol and Anant Aangan](04-LEVEL-DESIGN.md#814-par-03-antar-pol-and-anant-aangan)  
**Location:** Antar Pol, the Primum Mobile and Anant Aangan  
**When:** Final chapter  
**Cast:** Dev, Beatrice, Gayatri  
**Mode:** Observational sequence followed by an uninterrupted reunion cinematic and ending branch  
**State:** Ending state is evaluated from authored accountability, repair and other event flags. The player may accept Gayatri's hand only if the difficult embrace ending is available.

### PAR-03-S01 — The Primum Mobile

**Scene ID:** `PAR-03-S01` · **Target time:** 3 minutes · **Level Design:** [PAR-03 sequence](04-LEVEL-DESIGN.md#814-par-03-antar-pol-and-anant-aangan)


[The path narrows into Antar Pol. No seal, throne or gatekeeper is visible. Beyond it, nine rings of light turn around a tiny, blinding centre. The player can move slowly around the point. No conventional puzzle is required.]

**DEV:** I want to understand it.

**BEATRICE:** Of course.

**DEV:** I want to know what makes it fair.

**BEATRICE:** I know.

**DEV:** I want to know why some people get more than others.

**BEATRICE:** I know.

**DEV:** And?

**BEATRICE:** You do not have to turn every mystery into a case you can win.

**DEV:** I have spent my whole life looking for the thing beneath the thing.

**BEATRICE:** Sometimes there is another thing. Sometimes there is a person.

**DEV:** I thought if I reached the centre, I would finally know where I stood.

**BEATRICE:** You have been standing somewhere this entire time.

**DEV:** That is not enough.

**BEATRICE:** It may have to be.

[The camera approaches the point. The rings become sound, then light, then silence. Beatrice remains behind. The architecture dissolves.]

### PAR-03-S02 — Anant Aangan — The reunion

**Scene ID:** `PAR-03-S02` · **Target time:** 15 minutes · **Level Design:** [PAR-03 sequence](04-LEVEL-DESIGN.md#814-par-03-antar-pol-and-anant-aangan)


[Anant Aangan resembles the prologue room but is not an exact copy. No throne, tribunal, scales or official verdict are visible. Gayatri stands in the room. Dev enters slowly. There are no UI prompts.]

**GAYATRI:** You came.

**DEV:** I did.

**GAYATRI:** You look tired.

**DEV:** I went a long way.

**GAYATRI:** I know.

**DEV:** I saw people I thought I understood.

**GAYATRI:** And?

**DEV:** I didn't.

**GAYATRI:** That sounds like a start.

**DEV:** I saw Brijeshwar.

**GAYATRI:** I wondered if you would.

**DEV:** He was still trying to explain himself.

**GAYATRI:** And you?

**DEV:** I kept waiting for someone to explain me.

**GAYATRI:** Did they?

**DEV:** No. They asked me what I had done.

**GAYATRI:** Did you answer?

**DEV:** Eventually.

**GAYATRI:** That is not the same as answering honestly.

**DEV:** I know.

**GAYATRI:** Tell me what you want to tell me. Not what you think will make the story end properly.

[Dev looks at her. He does not reach for her yet.]

**DEV:** I hurt people. I made them carry sentences I wrote about them. I made you live beside a man who could dismantle an argument and still not hear the person speaking to him.

**GAYATRI:** Yes.

**DEV:** I am sorry.

**GAYATRI:** I know.

**DEV:** I wanted to say it properly. I wanted to say it without making it another argument.

**GAYATRI:** You are doing that now.

**DEV:** I used to think if I could make the world understand what was wrong, I would have done something useful.

**GAYATRI:** Sometimes you did something useful.

**DEV:** Sometimes I made things worse.

**GAYATRI:** Yes.

**DEV:** I kept thinking the cause would protect the people I hurt while I was serving it.

**GAYATRI:** Causes do not hold people when they are frightened.

**DEV:** I know that now.

**GAYATRI:** Do you?

**DEV:** I am trying to.

**GAYATRI:** That is different.

[Dev looks around the room.]

**DEV:** I kept thinking about the things we did not finish. The books. The plans. The arguments about the kitchen. The reading room.

**GAYATRI:** You never did fix that shelf.

**DEV:** I know.

**GAYATRI:** It was leaning for years.

**DEV:** I was going to fix it.

**GAYATRI:** You were going to do many things.

[They share a small, familiar smile. It does not resolve the conversation.]

**DEV:** I love you. I loved you when I was being difficult. I loved you when I made everything harder than it needed to be. I love you now. I wanted one more chance to tell you where you could hear it from me.

**GAYATRI:** I heard it in the ordinary things too.

**DEV:** I don't know if I can stay.

**GAYATRI:** You have not asked me what I want.

**DEV:** I know what you want.

**GAYATRI:** You know what you fear I will ask.

**DEV:** You offered to come with me.

**GAYATRI:** I did.

**DEV:** I thought I was sparing you.

**GAYATRI:** You were deciding for me.

**DEV:** I know.

**GAYATRI:** You have said that several times.

**DEV:** I don't know how to stop being that person.

**GAYATRI:** You stopped being that person in some moments. You returned to it in others. That is what change looks like when it is not a story written after the fact.

**DEV:** I wanted you to say I was better.

**GAYATRI:** I am not a certificate.

**DEV:** I know.

**GAYATRI:** And I am not everyone you hurt.

**DEV:** I know that too.

**GAYATRI:** Then stop asking me to speak for them.

**DEV:** I want to kiss you.

**GAYATRI:** Then come here.

[Dev approaches. Gayatri does not move first. He waits until she reaches for him. They kiss. Hold the shot. No score, no commentary, no additional character enters.]

[The ending branches only after the kiss ends.]

## END-FALL — The Fall

**Level Design:** [END-FALL — The Fall](04-LEVEL-DESIGN.md#814-par-03-antar-pol-and-anant-aangan)  
**Trigger:** Default and more likely ending, or rare-ending requirements not met  
**State:** End the game after the fall and fade to black.

[The kiss ends. Dev's hands loosen. Gayatri notices before he steps back.]

**GAYATRI:** Dev?

[He cannot answer. He releases the embrace first. The space behind him opens into the dark. Gayatri reaches for his hand.]

**GAYATRI:** Dev—

[He falls. Gayatri remains at the edge, arm extended. The sound disappears before the screen fades to black.]

[Do not show a verdict, judge, gate, sin count or explanatory voice. Do not clarify whether the fall is cosmic judgement, self-rejection or something else.]

## END-EMBRACE — The Embrace

**Level Design:** [END-EMBRACE — The Embrace](04-LEVEL-DESIGN.md#814-par-03-antar-pol-and-anant-aangan)  
**Trigger:** Difficult ending available only when accountability and repair conditions are met and Dev accepts Gayatri's hand  
**State:** Set `accepted_gayatris_hand`. End after the white fade.

[The kiss ends. Dev expects the fall. His body begins to pull away. Gayatri keeps holding him.]

**DEV:** I can't stay.

**GAYATRI:** You keep saying what you cannot do.

**DEV:** I don't deserve—

**GAYATRI:** I know what you are about to say.

**DEV:** You know what I did.

**GAYATRI:** I do.

**DEV:** Then why are you holding me?

**GAYATRI:** Because I love you. You were never the only person allowed to decide what that means.

**DEV:** I don't know how to believe you.

**GAYATRI:** Then don't make belief the price of being held.

[Dev looks at her. There is no sudden understanding, no declaration of innocence. He has to decide whether to keep holding on.]

**DEV:** I don't know how to stay.

**GAYATRI:** You do not have to know everything before you choose.

[Player action: accept Gayatri's hand. This is not a second dialogue tree. The player either allows the embrace to continue or pulls away.]

[If the player accepts, Gayatri holds him. Dev does not look toward the void again. The camera remains with them as the room begins to brighten.]

**DEV:** I love you.

**GAYATRI:** I know.

[The world fades to white. No narrator explains what has happened.]

---

**End of Screenplay. Version 1.0, complete story draft.**
