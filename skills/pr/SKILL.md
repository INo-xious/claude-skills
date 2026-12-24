---
name: pr
description: "Write a pull request body: a small visual summary, before/after evidence, and the risk of merging. Use when creating a PR or writing or updating its description."
---

# PR body

```markdown
## Summary

<one or two sentences, then the smallest visual that makes the change clear>

## Evidence

- **Before:** <screenshot, output or failing test>
- **After:** <screenshot, output or passing test>

## Merge danger

**Door:** <one-way or two-way>
**Blast radius:** <who or what is affected if this is wrong>
```

If the repo has its own PR template, use that and fit these parts into it.

**Summary.** Choose the visual by what changed: pseudocode for logic, a call tree for control flow, a component tree for UI, a file tree for a move or split, Mermaid for interaction between parts. Use a `diff` block when the surrounding shape already exists. For example:

```diff
 submitForm
   createSession
     persistPrompt
+    expandSkillMention
     launchAgent
```

Keep only the parts a reviewer needs. One visual is usually enough, and a small change needs none.

**Evidence.** Use real output from this change. Screenshots for anything visual; otherwise the test or command and its result. If something wasn't checked, say so.

**Merge danger.** A two-way door can be rolled back cheaply. Data migrations, deletions, published APIs and anything others will build on are one-way doors; say what makes it so and how to recover.

Adapted from Matt Pocock's `pr` (MIT); see [CREDITS.md](CREDITS.md) for the visual summary's source.
