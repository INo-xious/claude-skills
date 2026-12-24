---
name: claude-setup
description: "Diagnose why Claude Code sessions in this project go wrong, and fix the setup using Anthropic's Claude Code best practices: what to put in CLAUDE.md, what to turn into a check, what to enforce with a hook or deny rule, and which default to change. Use for /claude-setup, 'Claude keeps doing X', 'Claude said it was done and it wasn't', 'this costs too much', or before leaving Claude to run unattended."
disable-model-invocation: true
---

# Claude setup

Most sessions need no setup: a specific prompt in a fresh session usually works. Change the setup only for a problem that has actually happened, and change it at the right layer.

## The two layers

- **Claude decides** (not guaranteed): the prompt, CLAUDE.md, skills Claude can invoke, auto mode's classifier, effort level.
- **Claude Code enforces** (every time): hooks, permission deny rules, the sandbox, manual-only skills, tests, CI, branch protection.

Use the second layer only for rules with zero exceptions. A rule with exceptions ("prefer named exports") stays as prose. A rule that keeps being ignored even when written plainly ("never edit `src/gen/`") becomes a hook or deny rule. Keep the enforced set small; each hook needs upkeep and sometimes fires wrongly.

## 1. Find the symptom

Ask the user what went wrong if they haven't said, then match it to one row. Don't run the whole audit when one row explains the problem.

| Symptom | Cause | Go to |
|---|---|---|
| Built the wrong thing, or rediscovers the same fact every session | Missing information Claude can't get from the repo | 2 |
| Said it was done and it wasn't | Nothing runnable that returns pass or fail | 3 |
| Did something that must never happen, or skipped a step that must always happen | A prompt or CLAUDE.md line can't guarantee it | 4 |
| Right result, but too slow, too many tokens or too many permission prompts | A default doesn't fit this work | 5 |
| Replies are clipped or hard to read | A blanket brevity or style rule, followed literally | 2 |
| About to run without anyone watching | Needs a definition of done, a check, limits and a sign-off | 6 |

## 2. Tell Claude what it can't see

Read the project's CLAUDE.md (and `CLAUDE.local.md`, `.claude/rules/`). For each line, and for each fact the user wants added, apply two questions: could Claude find this by reading the code, and would it actually go and look? If both answers are yes, the line doesn't belong.

What belongs:
- the exact commands to check work: test, a single test file, typecheck, lint;
- places where the code misleads: a legacy pattern not to copy, a directory that looks dead but isn't;
- decisions that live outside the repo: which helper the team chose, how deploys work, what needs review;
- anything the user has corrected twice.

What to cut: architecture and file-layout descriptions, general coding advice, "think hard" or "be thorough", "keep going until done", and IMPORTANT or capitals added for emphasis. Also cut blanket style rules such as "sacrifice grammar for concision", "drop articles" or a bare "be concise": Opus 5.6 is already concise and follows them literally, which makes replies hard to read. A style rule limited to one kind of text, such as commit messages, is fine. If a line is ignored, the file is too long or the rule belongs in a hook.

Move rules that apply to one area into `.claude/rules/<name>.md` with a `paths:` filter. Move procedures (release, incident runbook) into a skill in `.claude/skills/`, manual-only if it has side effects. Personal preferences go in `CLAUDE.local.md`, gitignored. If there's no CLAUDE.md, run `project-bootstrap`. Suggest the user check the result with `/context all`. To find rules and skills written for older models, use `/claude-api prompt-audit`, and run it again after each model release.

For a task Claude keeps getting wrong, suggest the user ask Claude to interview them into a `SPEC.md` (the `grill-me` skill), then build from it in a fresh session.

## 3. Give Claude a check to run

Find what returns pass or fail in this project: tests, build exit code, typecheck, lint, a script that diffs output against a fixture, a screenshot compared to a mockup. Make sure the command is in CLAUDE.md.

Then pick how strict, from weakest to strongest:
1. In the prompt: "run the auth tests and keep going until they pass".
2. `/goal <condition>`: checked after every turn, for long or background runs.
3. A Stop hook in `.claude/settings.json` that runs the check and exits 2 on failure, sending stderr back to Claude:
   ```json
   { "hooks": { "Stop": [ { "hooks": [ { "type": "command", "command": "pnpm tsc --noEmit 1>&2 || exit 2" } ] } ] } }
   ```
   Claude Code stops honoring the block after 8 in a row with no tool call between them (`CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` changes that).
4. A reviewer that didn't write the code: `/code-review`, or a read-only subagent (`tools: Read, Grep, Glob`) told to compare the diff to the spec, report only gaps that affect correctness, and skip style.

If the project has no way to drive the real app, run `verify-setup`. Whatever the level, the report of "done" must include the command run and its output, or the screenshot.

## 4. Enforce the rules that can't have exceptions

For each rule that must always or never happen:
- **Never read or touch a path:** a `deny` permission rule, such as `"Read(./.env)"` or `"Edit(./migrations/**)"`. Deny rules hold in every permission mode. They match tool calls, not intent: a Read rule also catches `cat .env`, but not a script that opens the file. For OS-level limits, suggest the user turn on `/sandbox`.
- **Always do a step after an edit:** a `PostToolUse` hook on `Edit|Write`, for example running the formatter on `tool_input.file_path`.
- **Block an action:** a `PreToolUse` hook that exits 2 with the reason on stderr. Add `"onFailure": "block"` when a crashed hook must not let the action through.
- **Must pass before finishing:** a Stop hook (section 3).

Use `command` hooks for enforcement; `prompt` and `agent` hooks are another model deciding. Project rules go in `.claude/settings.json` (shared once committed); personal ones in `.claude/settings.local.json` or `~/.claude/settings.json`. When a mistake is about the code rather than how the agent works, prefer `correct`, which fixes it with architecture, types or lint first.

Prove each new hook or rule: ask for the forbidden action in a test and show it being blocked.

## 5. Change a default

Ask the user to run `/usage` first; it shows where tokens went by skill, subagent, plugin and MCP server. Then:
- **Long or mixed sessions:** `/clear` between unrelated tasks; `/compact <what to keep>` when continuing. Background work (`/loop`, `/goal`, subagents) keeps spending while idle.
- **Effort:** on Opus 5.6, start at `medium`, the default, and try `low` for routine work. Don't carry over a setting tuned for an earlier model. `/effort high` or `xhigh` for bugs in unfamiliar code, flaky tests and schema changes. `max` only for hard problems worked on alone. `ultrathink` for one hard question inside routine work.
- **Subagents:** they buy parallelism, isolation of noisy output, and an independent reviewer, not a smarter answer. Use `model: haiku` for simple subagent jobs and ask for short summaries.
- **Permission prompts:** in auto mode, routine actions the classifier keeps blocking go in `autoMode.allow` in `~/.claude/settings.json` (never project settings), keeping `"$defaults"` in every list. In manual mode, `/fewer-permission-prompts` builds an allowlist from past sessions.
- **MCP servers** add context even when unused; disable the ones this project doesn't need.
- **Parallel sessions:** list small gitignored files new worktrees need (such as `.env`) in `.worktreeinclude`.

## 6. Before an unattended run

Confirm all five, and fix what's missing before starting:
1. **Done is defined:** a `/goal`, a spec file, or a failing test to turn green.
2. **It can check itself:** a test suite, a Stop hook, or a review step.
3. **Access is limited:** permission rules, `--permission-mode dontAsk` with `--allowedTools`, the sandbox, a worktree, one branch it may push to, and branch protection on `main` it can't bypass.
4. **Something stops it:** `--max-turns`, `--max-budget-usd`, or a spend limit.
5. **A person signs off:** the result lands as a PR or summary, and a person approves merge, deploy and anything irreversible.

For a batch of runs, try two or three first and fix the prompt before running the rest.

## Report

The symptom, the cause, each change made and its file, the proof that each check or rule works, and any change left for the user (settings they own, `/sandbox`, effort, branch protection). Don't change anything outside the project without asking.

Based on Anthropic's "Best practices for Claude Code" (code.claude.com/docs/en/best-practices).
