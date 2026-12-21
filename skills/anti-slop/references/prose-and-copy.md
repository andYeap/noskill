# Prose & Copywriting Reference (English / General)

Read together with `SKILL.md` when writing, rewriting, or auditing English prose, marketing copy, landing-page text, UX copy, PR descriptions, or commit messages. *(For Indonesian prose, use [`prose-indonesia.md`](prose-indonesia.md) instead.)*

Based on Wikipedia's *Signs of AI writing*, combined with product-copywriting rules (R-02, R-15, R-16, R-17, R-18, R-36, R-38).

---

## 1. Workflow & Return Modes

1. **Mark tells:** scan the whole text once (paragraph shape and sentence level) and mark clusters, strongest first (§A–§F below).
2. **Draft the rewrite:** keep every supported claim, number, name, date, quote, citation, and ranking. **Never invent facts** (C-5 / R-17 / R-36 / R-38). If a sentence needs missing detail, ask or write the plain version without it. Fiction is exempt.
3. **Audit aloud:** read aloud and ask two questions:
   - *What still sounds AI-generated?* (re-check survivors: §1 contrasts, §2 closers, §6 triads, §8 dashes, §19 bold labels)
   - *Did I add any unsupported fact or drop any supported claim?*
4. **Final version:** rewrite awkward sentences naturally around their main point, varying sentence length. Double-check for `—` / `–` (Unified Dash Rule in `SKILL.md`).

**Return format:**
- **Pasted text (default):** draft, short list of remaining tells, and final rewrite.
- **File mode:** write **only** the final prose to the file (preserve code blocks, inline code, commands, paths, YAML metadata, data, and link targets), then give a short summary.
- **Embedded mode (PR/commit/doc):** return **only** the final text.

**Voice calibration:** if the user provides a writing sample, match its sentence lengths, vocabulary, openings, punctuation, and quirks first (surface em dashes under the Unified Dash Rule). Otherwise match the document type (opinions/blogs keep personality & uncertainty; technical/reference stays neutral and plain). Removing tells is half the job; do not over-sterilize into lifeless prose.

---

## 2. Patterns to Catch (Strongest First)

Act on **one sighting** in Group A; look for **clusters** on weaker items marked *weak alone*.

### A. Staging Instead of Stating
1. **Not X but Y / negative parallelism / tailing negations:** *"not just X, it's Y"*, *"not merely X, but Y"*, *"X rather than Y"*, split across sentences (*"This does not mean X. It means Y."*), or clipped tails (*"..., no guessing"*). State the claim directly; keep contrast only when correcting a real belief or carrying info in both halves.
2. **One-line closers & dramatic fragments:** standalone restatement paragraphs (*"That is the real win."*, *"Let that sink in."*), post-example morals (*"This shows the importance of..."*), rows of fragments (*"No templates. No defaults. No safety."*), or `every. single. day.` Cut repeating closers; merge fragments into a concrete sentence.
3. **Sayings & aphorism formulas:** *"at its core"*, *"the real question is"*, *"what really matters"*, *"fundamentally"*, *"the heart of the matter"*, *"X is the language/currency of Y"*, *"X becomes a trap"*, *"not a tool but a mirror"*. Replace with the specific claim.
4. **Staged run-ups & fake-candid openers:** *"Let's dive in"*, *"Here's what you need to know"*, *"Without further ado"*, *"Honestly?"*, *"Here's the thing"*, *"Real talk"*. Delete the run-up; start with the fact.
5. **Arguing with no one:** *"I'm not saying..."*, *"To be clear"*, *"Don't get me wrong"*, *"A tempting approach would be..."* rejecting unraised objections or fake alternatives. Cut the defense or state the real point directly.

### B. Rhythm by Rule
6. **Forced triads (Rule of Three):** ideas/examples forced into threes (*"innovation, inspiration, and insights"*). Keep three only when meaning truly has three distinct parts.
7. **Repeated sentence openings:** several consecutive sentences starting with the same subject. Merge, vary subjects, or lead with the action.
8. **Dashes as universal connector:** enforce the Unified Dash Rule (`SKILL.md`). Replace `—`, `–`, and ` -- ` with `,`, `.`, `:`, `()`, or restructure.
9. **Stacked qualifiers / excessive hedging *(weak alone)*:** *"could potentially possibly"*, *"might arguably"*. Keep one honest qualifier when doubt is real.
10. **Hyphenated pairs everywhere *(weak alone)*:** keep hyphen before nouns (`a high-quality report`), drop after nouns (`the report is high quality`); preserve dictionary hyphens (`third-party`, `cross-functional`).
11. **Actorless passive & inanimate subjects with human verbs *(weak alone)*:** *"the decision was made"*, *"the dashboard understands what your team needs"*. Name the real actor and use accurate verbs (`opens on`, `shows`, `filters`). Keep passive when actor is unknown/irrelevant.

### C. Inflation, Sales Language & Borrowed Authority
12. **Overused AI vocabulary (R-16):** *unlock, elevate, empower, delve, deep dive, showcase, testament, landscape (abstract), journey, robust (figurative), game-changer, next-level, seamless, cutting-edge, revolutionary, crucial, pivotal, interplay, intricate, tapestry, underscore (verb), highlight (verb), garner, bolster, align with, additionally, actually, quietly, valuable, vibrant, effortless, ultimate, intelligent, powerful*. Replace with plain specific words.
13. **Inflated significance & generic conclusions:** *"marking a pivotal moment"*, *"enduring legacy"*, *"Challenges and Legacy"*, *"the future looks bright"*, *"exciting times lie ahead"*. End on the last concrete fact or real plan.
14. **Vague connection:** *"associated with"*, *"connected to"*, *"tied to"*. Name the actual role/relationship from the source (never invent it).
15. **Shallow `-ing` riders:** bolted-on *"highlighting..."*, *"underscoring..."*, *"ensuring..."*, *"reflecting..."*, *"symbolizing..."*, *"fostering..."*. Cut unless source-supported.
16. **Sales language & generic CTAs (R-15):** *rich (figurative), profound, nestled, in the heart of, groundbreaking, renowned, diverse array, breathtaking, must-visit, stunning*; generic CTAs (*"Get Started"*, *"Learn More"*, *"Try Now"*, *"Explore"*, *"Discover"*). State what the product is and make CTAs action-specific.
17. **Borrowed authority & weasel attributions (R-17, R-18, R-36):** *"Experts say"*, *"industry-leading"*, *"trusted by thousands"*, unnamed prestige outlet lists, fabricated follower counts. Name real sources/customers or cut the claim.
18. **Avoiding *is / are / has*:** *"serves as"*, *"stands as"*, *"functions as"*, *"boasts"*, *"features"*, *"offers"*. Prefer *is*, *are*, *has*.

### D. Formatting & Hygiene
19. **Boldface overuse & inline-header lists:** mechanically bolding key terms or `- **User Experience:** The UX improved...`. Remove decorative bold; turn redundant labeled lists into prose.
20. **Decorative headings, emojis & all-caps emphasis:** Title Case everywhere, emojis in headings/bullets (`🚀 Launch`), arrows (`→`), horizontal rules between every section, or ALL-CAPS shouting inside paragraphs. Use sentence case and let words carry emphasis.
21. **Curly quotes *(weak alone)* & excessive quotation marks:** match straight/curly convention; stop wrapping ordinary words in scare quotes. Keep real dialogue, citations, and titles.
22. **Filler phrases:** *"in order to"* → *"to"*, *"due to the fact that"* → *"because"*, *"at this point in time"* → *"now"*, *"it is important to note that"* → cut.

### E. Chat & Draft Leftovers (Delete Outright)
23. **Chatbot residue:** *"Great question!"*, *"Certainly!"*, *"I hope this helps!"*, *"Let me know if..."*, *"Would you like me to..."*.
24. **Knowledge-limit disclaimers & speculative gap-filling:** *"as of my last update"*, *"while specific details are limited... likely grew up..."*. State only what sources show, or omit.
25. **Heading repeated in first sentence:** delete the restating line and start with substance.
26. **Writing about the document instead of its subject:** *"was added to replace"*, *"compiled from... anything unconfirmed is flagged"*, *"the table below compares"*. State the fact directly (release notes/changelogs excepted).

### F. Wrong Reader (Replies & Threads)
27. **Re-explaining what the reader already knows:** lead with the decision/answer in replies; cut repeated diagnosis and proof already in context, keeping only the new fact and link needed to act.

---

## 3. What NOT to Flag & Human Signs to Preserve

Do **not** flag isolated items: clean grammar, mixed casual/formal registers, dry reference prose, a single transition (`however`), auto-curled quotes, one emphatic short sentence, or text inside quotations/titles/proper names/pre-Nov 2022 sources.

**Preserve human signals:** unusual hard-to-fabricate specifics, mixed feelings/unresolved tension, era-bound slang/in-jokes, varied sentence lengths, and genuine parenthetical asides or self-corrections.

---

## 4. Copy & Prose Checklist

- [ ] No fabricated numbers, testimonials, names, dates, citations, or claims (C-5, R-17, R-18, R-36, R-38)
- [ ] No Group A tells (not-X-but-Y, repeating closers, aphorisms, staged run-ups, arguing with no one)
- [ ] No AI rhythm tells (forced triads, repeated openers, stacked qualifiers, staccato drama)
- [ ] Zero em/en dashes outside numeric ranges and approved voice samples (`SKILL.md` Dash Rule)
- [ ] No buzzwords, sales puffery, vague `-ing` riders, or generic CTAs (R-15, R-16)
- [ ] No chatbot residue, gap-filling guesses, or bold-label/emoji clutter
- [ ] Active actors named where available; `is/are/has` used plainly
- [ ] Distinct, natural voice matched to sample or document genre; reads cleanly aloud
