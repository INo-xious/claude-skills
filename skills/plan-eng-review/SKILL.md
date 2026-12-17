---
name: plan-eng-review
description: "Review an implementation plan before code is written: scope, architecture, failure modes, and a minimal test plan. Use when the user asks to review a plan, check a design before building, or after plan mode produces plan.md for a non-trivial change."
---

# Plan engineering review

Review the plan, not the code. Don't start building. The target is the plan the user names, else `plan.md`, else the plan just written in this conversation. If none exists, ask which plan to review.

## 1. Scope

- **What already exists?** For each sub-problem, find code, helpers or libraries in the repo that already solve it. Cite `file:line`.
- **What's the smallest change that reaches the goal?** Flag work that can be deferred without blocking it, and anything that rewrites code the goal doesn't require.
- **Count the moving parts:** files the plan changes, and new modules, services or dependencies. Look for a version with fewer.

Put deferred work in a **Not in scope** list, one sentence of reason each.

## 2. Architecture

- Boundaries, dependencies, data flow. Draw non-trivial flows as small ASCII diagrams.
- Security only where there's a concrete harm: auth, data exposure, injection, destructive actions, leaked secrets.
- **If the plan adds a module or public interface:** sketch a second, structurally different shape (a different owner for the state, or a different place for the boundary) in a few lines of signatures. Compare the two on how much behavior each hides behind how small an interface, and recommend one.
- Screen the chosen shape for these problems, each a finding with a file or symbol:
  - a shallow module: a big interface over little behavior;
  - one decision (a format, a policy) living in more than one module;
  - modules split by execution order (load, validate, save) instead of by what they know;
  - two modules writing the same state;
  - two ways to do the same task;
  - the same list maintained by hand in two places.

## 3. Failure modes

For each new path or integration, name one realistic production failure and whether the plan handles it. A failure with no handling, no test, and no visible error is a **critical gap**.

## 4. Tests

Only tests that would catch a real regression. For each proposed test, name the regression it catches; drop tests that catch none. Prefer one test at the public seam over several against internals. Match the size and style of the repo's existing tests. Don't plan new test files when an existing one covers the area.

## 5. Performance

Only for code on a hot path: queries in loops, unbounded queries or caches, whole-file loads, blocking calls without timeouts. Give the scale (rows, requests per second) or say it's unknown. Never invent benchmark numbers.

## Report

Findings in order of severity, each with a recommended fix, then: **Not in scope**, **What already exists**, **Critical gaps**, **Test plan**, and **Open decisions** for the user. One question per open decision, with your recommendation.

Draws on gstack's `plan-eng-review` (Garry Tan, MIT), whose design-twice check derives from pstack's `architect` (Lauren Tan, MIT).
