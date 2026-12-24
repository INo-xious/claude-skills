# claude-skills

A Claude Code plugin marketplace with one plugin, `devkit`: development skills plus hooks that keep diffs small.

## Install

```bash
/plugin marketplace add INo-xious/claude-skills
/plugin install devkit@claude-skills
```

Third-party marketplaces don't auto-update by default. Run `/plugin marketplace update claude-skills` to pull changes.

For local development, add the checkout instead: `/plugin marketplace add /path/to/claude-skills`.

## Skills

Written for Claude Opus 5.6. To check them against a later model, run `/claude-api prompt-audit` in this repo.

Skills are namespaced, for example `/devkit:grill-me`. Skills marked *manual* only run when you type them.

| Stage | Skill | What it does |
|---|---|---|
| Align | `grill-me` | Interview you about a plan, in rounds of questions with recommended answers, until every decision is made |
| Align | `plan-eng-review` | Review a plan before coding: scope, architecture, failure modes, a minimal test plan |
| Context | `project-bootstrap` (manual) | Write a project's CLAUDE.md from verified commands and conventions |
| Build | `tdd` (manual) | Test-first loop with few tests, at boundaries you agree |
| Build | `diagnosing-bugs` | Disciplined loop for hard bugs and performance regressions |
| Build | `prototype` | Throwaway prototype to answer a design question |
| Build | `arena` (manual) | Parallel attempts at a hard task, judged and merged |
| Verify | `verify-setup` | Create or maintain a project-local `verify` skill that drives the real app |
| Verify | `blast-radius` | Find what a change breaks outside its diff, and prove the safety fact |
| Review | `code-review` | Check a change against its spec and the repo's documented standards |
| Ship | `pr` | PR body shape |
| Write | `unslop` | Remove the signs of AI writing |
| Design | `taste` | Avoid the signs of AI design; deliberate type, color and layout |
| Improve | `correct` (manual) | Turn repeated agent mistakes into enforced checks |
| Improve | `reflect` (manual) | Turn lessons from a session into skill edits |
| Git | `prune-branches` (manual) | Sort local branches and worktrees, delete only what you approve |
| Meta | `claude-setup` (manual) | Diagnose a session problem and fix it at the right layer (CLAUDE.md, check, hook, default), per Anthropic's best practices |

## Hooks

| Hook | Event | Behavior |
|---|---|---|
| `no-rewrite.sh` | PreToolUse (Write) | Denies overwriting a git-tracked file over 30 lines; Claude is told to use Edit. A prompt containing "rewrite" lifts the block until your next prompt. |
| `diff-budget.sh` | Stop | If the session changed more than 300 lines (lockfiles excluded) or added more than 1 test file, Claude must trim the diff or explain the size before finishing. Once explained, it only triggers again if the diff grows by another full budget. |
| `branch-hygiene.sh` | Stop | Finds branches created during the session that aren't checked out. Claude deletes the ones with no commits of their own (`git branch -d`) and names the ones with unmerged work in its reply. Each branch is raised once. |
| `session-start.sh` | SessionStart | Records the repo state and branch list at session start, so earlier changes and branches aren't counted. |
| `prompt-flag.sh` | UserPromptSubmit | Detects "rewrite" in your prompt for `no-rewrite.sh`. |

Tune with environment variables (for example in `~/.claude/settings.json` under `env`): `DEVKIT_REWRITE_MIN_LINES`, `DEVKIT_DIFF_MAX_LINES`, `DEVKIT_MAX_NEW_TEST_FILES`. The hooks need `bash`, `git` and `jq`.

## Credits

See [NOTICE.md](NOTICE.md).
