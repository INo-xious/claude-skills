---
name: project-bootstrap
description: "Write or refresh a project's CLAUDE.md from the repo itself: the real build, test, lint and run commands, layout, conventions and pitfalls. Use when a project has no CLAUDE.md, when the user asks to 'set up Claude for this repo', or when the existing CLAUDE.md has wrong commands."
disable-model-invocation: true
---

# Project bootstrap

Give every session in this repo the context it would otherwise guess. Everything in the file must be checked against the repo; a wrong command in CLAUDE.md is worse than none.

## 1. Gather

- **Commands:** from `package.json` scripts, `Makefile`, `justfile`, `pyproject.toml`, `Cargo.toml`, CI workflows and the README. CI shows what actually gates a merge.
- **Toolchain:** language and runtime versions (`.nvmrc`, `.tool-versions`, lockfiles), package manager.
- **Misleading code:** legacy patterns new code must not copy, directories that look unused but aren't.
- **Conventions:** formatter and linter config, test file location and naming, how existing tests are sized, commit message style from `git log`.
- **Pitfalls:** generated files not to edit, env vars needed, services that must be running, slow or flaky commands.

## 2. Verify

Run each command you'll list: build, test (a single test file is enough if the suite is slow), lint, typecheck, dev server start. Record which ones pass. If one fails on a clean checkout, note it as a known issue instead of listing it as working.

## 3. Write

If CLAUDE.md exists, read it, keep what's still correct, and change only what's wrong or missing. Otherwise create it. Keep it under about 80 lines, and include only what an agent couldn't infer quickly by itself:

```markdown
# <project>

<one sentence: what it is>

## Commands
- Install: `...`
- Dev: `...`
- Test: `...`  (single file: `...`)
- Lint / typecheck: `...`

## Conventions
- ...

## Gotchas
- ...
```

For each line, ask: could Claude find this by reading the code, and would it actually look? If both answers are yes, leave it out. That rules out architecture and file-layout descriptions. Don't add general coding advice; the user's global CLAUDE.md covers that. Don't add a section with nothing specific to say. Rules that apply to one area go in `.claude/rules/<name>.md` with a `paths:` filter instead.

## 4. Report

The commands you verified and their results, anything that failed, and the diff to CLAUDE.md. Suggest `verify-setup` next if the project has no `.claude/skills/verify/`.
