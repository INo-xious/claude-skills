---
name: blast-radius
description: "Find what a change could break outside its diff, and prove the fact its safety depends on by running real code. Use for 'what could this break', 'blast radius of X', reviewing a small diff you don't trust, or before designing against a claim about existing code ('X already handles Y')."
---

# Blast radius

Listing callers is not the job; grep does that in a second. The job is finding the breakage grep won't show, and proving the one fact that makes the change safe.

## Steps

1. **Read the change.** The diff, the symbols it adds, changes or deletes, and what now behaves differently, including what the diff doesn't spell out.
2. **Find the fact it's safe because of.** Most risky-looking changes are safe because of one fact, such as "this function is only called after the cache is cleared." Find it. If it holds, most of the risks are cleared at once.
3. **Look where grep stops.** Library source at the pinned version, and any local patches. Execution order: async callbacks, teardown, retries. Things a symbol search misses: JSON shapes returned by an API, database columns, wire formats, feature flags, config, other languages reading the same data, code several calls downstream.
4. **Rate each risk.** How likely, how costly, and the `file:line` where it would break. Never invent a caller or an API. A search that finds nothing is a valid answer; say what you searched.
5. **Prove the fact.** Write a small script or test that calls the real code and fails loudly if the fact is false. Run it and paste the output.

How sure you are, from weakest to strongest: you said so; you cited the line; you walked the failure path and it can't be reached; you ran code that proves it; you reproduced it in the running app. Say which level each claim reached.

## Report

- **What changed**, including the non-obvious part.
- **The safety fact**, the level it reached, and the proof. If it isn't proven, say "unproven."
- **Risks**: how each breaks, `file:line`, likelihood and cost, and how to check it.
- **Cleared**: what you checked and why it's fine.
- **Before merging**: the cheapest test or repro that would catch the real bug, with the script you wrote.

Adapted from pstack's `blast-radius` (Lauren Tan, MIT).
