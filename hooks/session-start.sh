#!/usr/bin/env bash
# SessionStart: record the repo state at the start of the session, so
# diff-budget.sh measures only what this session changed.
set -u
. "$(dirname "$0")/lib.sh"
in_git_repo || exit 0
[ -f "$STATE_DIR/base" ] && exit 0   # keep the first baseline across resume/compact
ROOT=$(git -C "$CWD" rev-parse --show-toplevel)
# A commit object for the current tracked state, including uncommitted edits.
BASE=$(git -C "$ROOT" stash create 2>/dev/null)
[ -n "$BASE" ] || BASE=$(git -C "$ROOT" rev-parse HEAD 2>/dev/null) || exit 0
printf '%s\n' "$BASE" > "$STATE_DIR/base"
printf '%s\n' "$ROOT" > "$STATE_DIR/root"
git -C "$ROOT" ls-files --others --exclude-standard > "$STATE_DIR/untracked"
git -C "$ROOT" for-each-ref --format='%(refname:short)' refs/heads > "$STATE_DIR/branches"
git -C "$ROOT" rev-parse HEAD > "$STATE_DIR/start-commit"
exit 0
