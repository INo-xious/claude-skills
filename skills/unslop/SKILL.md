---
name: unslop
description: "Remove the signs of AI writing from prose: inflated vocabulary, puffed-up significance, negative parallelisms, rule-of-three lists, chatbot phrases, decorative formatting. Use when writing or editing docs, READMEs, PR descriptions, commit messages, release notes, or any text a person will read, and when the user says 'unslop', 'de-AI this' or 'make this sound human'."
---

# Unslop

Edit text so it reads as written by a careful person. Keep the meaning and the intended tone. Don't add facts. This applies to prose only: leave code, commands and quoted material alone.

Scan for the patterns below, then rewrite. Fixing a pattern means rewriting the sentence, not swapping one word for a synonym.

## Content

1. **Puffed-up significance.** Cut claims that something is pivotal, a testament, a cornerstone, "plays a vital role", "sets the stage", or leaves "a lasting mark". State what it does.
2. **Empty "-ing" tails.** Delete trailing phrases that add no fact: "…, highlighting its importance", "…, ensuring reliability", "…, reflecting a commitment to".
3. **Vague attribution.** "Experts say", "many developers find", "it is widely considered". Name the source or delete the claim.
4. **Generic conclusions.** No "Overall,", "In summary,", "Despite these challenges, the future looks bright". End on a specific fact, decision or next step.
5. **Sentences that fit any project.** If a sentence could be pasted unchanged into another project's docs, cut it or make it specific: name the mechanism, the number, the file.
6. **Inventing to fill a template.** No placeholder stats, quotes, testimonials or links.

## Language

7. **AI vocabulary.** Replace or cut: delve, crucial, pivotal, robust, seamless, leverage, utilize, foster, enhance, empower, streamline, showcase, underscore, highlight (as a verb for significance), landscape, realm, tapestry, testament, vibrant, comprehensive, cutting-edge, game-changer, unlock, elevate, embark, navigate (figuratively), additionally, furthermore, moreover, notably.
8. **Avoided copulas.** Say "is" or "has", not "serves as", "stands as", "boasts", "features", "represents".
9. **Negative parallelisms.** No "not just X, but Y", "it's not X, it's Y", "X rather than Y" set up against a claim nobody made. State the point.
10. **Rule of three.** Don't group ideas in threes for rhythm. Use the real number of items.
11. **Elegant variation.** One name per thing. Repeat the noun instead of rotating synonyms.
12. **False ranges.** No "from X to Y" unless X and Y sit on a real scale.
13. **Filler.** "In order to" becomes "to". Delete "it is important to note that", "it's worth mentioning", "simply", "basically", "essentially".
14. **Stacked hedges.** At most one hedge per claim. Prefer stating the condition: "fails if the file is missing", not "may potentially fail in some cases".
15. **Figurative language.** No metaphor, personified code or aphorism where a literal phrase exists. "The cache stores", not "the cache remembers"; "a parameter to vary", not "a dial to turn".
16. **Adverbs instead of facts.** "Significantly faster" becomes "40% faster" or "faster". Give the number if you have it.
17. **Fragments.** Write whole sentences with articles and verbs. Spell out arrows (`→`) and abbreviations in prose.

## Formatting

18. **Em dashes.** Use a period, comma, colon or parentheses instead.
19. **Bold.** Don't bold every term or proper noun. No bold label that restates its line ("**Performance:** Performance improved…").
20. **Headings.** Sentence case. No heading over a single short paragraph. No emoji in headings or list items.
21. **Lists.** Use a list only for parallel items. Connected reasoning stays as prose.
22. **Quotes.** Straight quotes and apostrophes.

## Chatbot residue

23. **Openers and closers.** No "Great question", "Certainly!", "I hope this helps", "Let me know if you have any questions", "Feel free to".
24. **Disclaimers.** No "based on available information", "as of my knowledge cutoff", "it's important to consult a professional", unless the uncertainty is real and specific; then state it once, concretely.
25. **Narrating the edit.** In commit messages and PR text, don't announce that you "ensured", "preserved", "carefully reviewed" or "improved readability". Say what changed.

## Check

Reread the result once. Every sentence should carry a fact, a decision or a reason. If a sentence survives only because it sounds good, cut it.

Rules adapted from pstack's `unslop` (Lauren Tan, MIT), with categories informed by Wikipedia's "Signs of AI writing" guide, rewritten in this skill's own words.
