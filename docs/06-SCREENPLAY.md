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


---

## INF-04 — Rakhkot ke Garbh

**Level Design:** [INF-04 — Rakhkot ke Garbh](04-LEVEL-DESIGN.md#85-inf-04-rakhkot-ke-garbh)  
**Location:** Rakhkot, the Lower Citadel; Rakhkot ke Garbh, the Burning Vaults  
**When:** Fourth Inferno chapter, after Kansar Nala  
**Cast:** Dev, Virgil, Giridhar Lakshmipati, distant vault voices  
**Mode:** Playable conversation in a contained chamber, optional questions and dossier inspection  
**State:** Record `giridhar_confrontation_seen`; classify response as `acknowledged`, `deflected` or `defensive`. No response grants forgiveness or reveals the son's location.

### A. Arrival at the Lower Citadel

[The passage narrows. The sound of the canal disappears. A wall of iron gates opens into Rakhkot. Beyond it, the stone vaults glow from within. There are no flames on the floor. The fire sits inside the tombs, as though each chamber has swallowed a furnace.]

**DEV:** Is this where they put everyone they couldn't persuade?

**VIRGIL:** It is where the gate put them.

**DEV:** You always make the place sound innocent.

**VIRGIL:** A place can hold a consequence without having chosen it.

**DEV:** And the people inside?

**VIRGIL:** Some were wrong. Some were dangerous. Some were neither. You will have to look.

[Dev sees a familiar profile through the heat shimmer.]

**DEV:** Giridhar.

### B. Main confrontation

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

### C. Optional questions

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

### D. Exit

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

### A. Lohit Ghat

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

### B. Kantar Van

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

### C. Rakhpaat and Brijeshwar Lahiri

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

### A. Entering the machine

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

### B. Rangrez Chowk

[At Rangrez Chowk, pitchmen sell outrage and praise according to the current buyer. The player may inspect a series of rotating display boards. Praise and condemnation use the same phrases with different names inserted.]

**PITCHMAN:** A good word is worth more when it is scarce.

**DEV:** And a bad word?

**PITCHMAN:** The same price, if the buyer is anxious enough.

**VIRGIL:** You have heard this market before.

**DEV:** I have written for it.

**PITCHMAN:** Then you know the customer is never the person being described.

[The player may collect one discarded sheet. It contains no mandatory clue.]

### C. Bhadra Kothi and Mahant Bhanudaas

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

### D. Ravayat Daptar and the backward record

[The records in Ravayat Daptar are physically written from right to left, then reversed again in the archive machinery. The player rotates a reading frame to align dates and entries.]

**DAFTARI:** The record is filed according to the approved sequence.

**DEV:** The dates are reversed.

**DAFTARI:** The sequence is approved.

**DEV:** The sequence makes the decision look earlier than the evidence.

**DAFTARI:** The record is internally consistent.

**VIRGIL:** Consistency is not the same as accuracy.

**DAFTARI:** The distinction has been noted.

[The player aligns the records. A reference to the first public archive of Dev's dossier appears.]

### E. Kalbeli Kacheri and Manak Mahal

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

### F. Dohra Bhandar, Vag Dalan and Janjal Gali

[At Dohra Bhandar, brokers exchange identities between shell-house ledgers. At Vag Dalan, strategists speak in persuasive flames. At Janjal Gali, rumour-makers carry their own severed slogans as lanterns.]

**STRATEGIST:** The golden age is close.

**DEV:** How close?

**STRATEGIST:** Close enough that you must not stop now.

**DEV:** What happens if it never arrives?

**STRATEGIST:** Then you will know who failed to believe.

**DEV:** And if the people asking for proof are right?

**STRATEGIST:** Proof is what people ask for when they have lost the courage to imagine.

[The flame flares. The player moves onward.]

### G. The Woman with the Petition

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

### H. The Young Convenor and the Lawyer from the Cattle Road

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

### I. Sanad Kothi and the missing page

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

### J. Janmela Chowk and the public tally wall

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

### K. The archive choice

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

### A. The descent to the lake

[The lift opens onto a vast white lake. The air is silent. There are no flames and no voices from the city above. At the centre, a frozen mirror-statue has three brass wings. Its faces distort the reflected sky.]

**DEV:** Is this the end?

**VIRGIL:** Of this descent.

**DEV:** It looks empty.

**VIRGIL:** You have spent the entire journey asking for less noise.

**DEV:** I didn't ask for this.

**VIRGIL:** No.

[The player steps onto the ice. Movement is slow and deliberate. The three faces of the statue reflect distorted versions of the player character.]

### B. The three reflections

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

### C. Carrying the record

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
