# The Weight of Heaven
## Screenplay: Dialogue, Performance and Scene Timing

**Document:** WH-SC-001  
**Version:** 1.0  
**Status:** Screenplay in staged production draft  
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
**State:** Set `guide_lower_customised`; set `refused_crowd_dehumanisation` if the player takes the optional action at Saankri Pol.

### A. The guide in Kajalvan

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

### B. The three shapes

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

### C. Saankri Pol and the Banner-Chasers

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

### D. Aakhri Deorhi and the Ferryman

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

### E. Nirvar Aangan and the Weaver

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

### A. The Wind of Spectacle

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

### B. The Lovers of Rangmahal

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

### C. Chulha Bazaar and Piuba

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

### A. The Twin Wheels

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

### B. Kansar Nala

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
