---
name: code-review
description: "Check a branch, PR or work in progress against its spec and this repo's documented standards. Use when the user asks whether a change does what the issue, plan or spec asked for, or follows the project's conventions. For a general bug hunt, use Claude Code's built-in /code-review."
---

# Spec and standards review

Review a diff on two questions, and report them separately so that one can't hide the other:

- **Spec:** does the change do what was asked, all of it, and nothing else?
- **Standards:** does it follow what this repo documents?

## Inputs

- **The diff.** Compare against the point the user names, else the merge-base with the default branch: `git diff <base>...HEAD`, plus uncommitted changes when reviewing work in progress. Check that the base resolves and the diff isn't empty before going on.
- **The spec.** The path or issue the user names, else issues referenced in the commits, `plan.md`, a spec file matching the branch, or this conversation. If you find none, say so and review standards only.
- **The standards.** `CLAUDE.md`, `CONTRIBUTING.md`, `CODING_STANDARDS.md`, ADRs and similar.

Review it yourself. If you wrote the change in this session, hand the review to one fresh read-only subagent with the diff command, the spec and the standards files, since it won't share your assumptions.

## Spec

Report requirements that are missing or partial, behavior nobody asked for, and requirements that look done but are wrong. Quote the spec line for each.

## Standards

Report each breach with the file and the rule it breaks. Skip anything a linter or formatter already enforces.

Then note design problems the diff introduces, labeled as judgment calls: duplicated logic, one change scattered across many files, abstraction the spec doesn't need, logic living far from the data it uses. A documented repo standard overrides these.

## Report

A `## Spec` section and a `## Standards` section, each finding with `file:line`, worst first within its section. An empty section says so in one line. Don't rank across the two.

Adapted from Matt Pocock's `code-review` (MIT).
