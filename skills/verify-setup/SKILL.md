---
name: verify-setup
description: "Create or update a project-local `verify` skill that launches this app, drives it the way a user does, and captures evidence. Use when a project has no scripted way to prove UI, CLI or service behavior, when the user asks to 'set up verification', or when an existing verify skill has drifted from the app."
---

# Verify setup

A change Claude can check is a change Claude gets right. This skill writes `.claude/skills/verify/` for the current project: how to launch the real app, drive it, and capture proof. In a monorepo, write it in the package you're working in.

The output is read later by an agent that has never seen this app, mid-task. Write for that reader: exact commands, real selectors, no placeholders.

If `.claude/skills/verify/` already exists, skip to **Maintain**.

## Create

### 1. Learn the project from the repo

Answer from the code; ask the user only what you can't observe.

- **Surface:** what a user touches: web UI, CLI, TUI, API, desktop or mobile app, library. Pick the primary one; note the rest.
- **Run:** the project's own dev command (package scripts, Makefile, README), ports, env vars, seed data, auth.
- **Drive:** existing harnesses first (Playwright or Cypress specs, test clients, curl-able endpoints). Otherwise: a browser for web apps, a PTY or tmux session for CLIs and TUIs, HTTP for services.
- **Observe:** screenshots, terminal output, response bodies, logs, exit codes, database state.
- **Isolate:** can a second instance run beside the user's (ports, data dirs)? If not, the skill must say so and refuse to drive a shared instance.

If the project doesn't build or start as is, fix that or report exactly why before writing anything.

### 2. Write the skill

`.claude/skills/verify/SKILL.md`, with frontmatter `name: verify` and a description that names the app, its surface and when to use it. Sections:

- **Launch:** the exact start command, how to tell it's ready (usable, not just "process is up"), from an empty data dir including migrations and seed data.
- **Doctor:** one read-only check that this instance is worth driving: process up, right build, port owned by us, auth valid. Run it first whenever something looks wrong.
- **Drive:** real commands and selectors from this repo. Prefer stable handles (ARIA labels, data attributes, routes, prompt strings) over coordinates.
- **Evidence:** what to capture and where it's saved. Drive the real user path, not internal setters or test-only endpoints. Check side effects (files, rows, messages) as well as what's on screen.
- **Cleanup:** stop only what this run started, never by process name. Evidence survives cleanup.

Any helper script must be executable, and its invocation shown in the skill.

### 3. Seed a feature map

`.claude/skills/verify/features/README.md` as an index, plus one file for each of the top 3–5 user-facing features. Each file covers: what the feature is, how a user reaches it, how to drive it, the end state that proves it works, and gotchas. If seed data lacks a precondition, record that as a gotcha; never weaken the check to make it pass.

### 4. Prove it

Run the new skill end to end once: launch, doctor, drive one feature, capture evidence, clean up, then confirm the evidence still exists. Fix whatever fails. A verify skill that was never run is a draft.

## Maintain

When the app has changed or a drive failed:

1. Fix the feature index: missing, extra or dead entries.
2. For each feature, read the source that implements it and note where the map no longer matches. Use parallel read-only subagents for many features.
3. Drive every feature live at least once, running doctor before the first drive and after any failure.
4. Sort what you find: the map is wrong (fix the map), the harness can't drive working behavior (fix the harness), or the app is broken (report it to the user; don't paper over it in the map).
5. Only edit files inside `.claude/skills/verify/`. Never change product code during this pass.

Report the outcome as **clean**, **changed** (what you fixed, with proof), or **blocked** (exactly what stopped you).

Adapted from pstack's `create-verification-skill` and `maintain-verification-skill` (Lauren Tan, MIT).
