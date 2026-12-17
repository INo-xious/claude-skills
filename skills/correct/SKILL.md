---
name: correct
description: "Find the mistakes agents keep repeating in this repo and make each one impossible, enforced by architecture, types, lint, or tests before prose. Use for /correct, 'stop making this mistake', or when the user corrects the same thing a second time."
disable-model-invocation: true
---

# Correct

The user keeps correcting agents in this repo for the same mistakes. Change the repo so the next agent can't make them.

Assume every contributor is an agent that sees only the files it opened, copies the nearest example, and takes the shortest path that compiles.

## Find the mistake classes

Read recent commits, reverts, review comments, the repo's CLAUDE.md or AGENTS.md, and comments explaining workarounds. Include the corrections the user made in this conversation. Group the mistakes into classes. A class counts once it has happened twice.

## Fix each class at the highest level that works

1. **Architecture.** One owner per piece of state, one supported way per task. Hide internals so the wrong import fails. Delete old ways and dead code an agent would copy.
2. **Types**, so the bad state can't be written.
3. **A lint or CI check** whose error message names the right file, type or function to use. If the bad pattern is already common, fail only when a change adds more of it.
4. **A test of the behavior.**
5. **A hook** in `.claude/settings.json`, when the mistake is about how the agent works (which tool it uses, what it runs) rather than about the code.
6. **Prose in CLAUDE.md, last**, and only for judgment calls. Nothing fails when an agent ignores prose.

## Prove it

Fix the most frequent classes, one commit each if the user wants commits. Prove each new check fails on a real past mistake: check out or recreate the bad code, run the check, and show it failing.

## Keep the rule table

Keep a short table in the repo's CLAUDE.md that pairs each rule with what enforces it. When a rule exists and the mistake still happened, nothing enforces it: move it up a level.

**Report:** each class with its evidence, the level you chose, why a higher level didn't work, and the proof that the check fails on the old mistake.

Adapted from pstack's `correct` (Lauren Tan, MIT).
