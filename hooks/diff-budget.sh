#!/usr/bin/env bash
# Stop: before Claude ends its turn, measure what this session changed.
# If the diff exceeds DEVKIT_DIFF_MAX_LINES (default 300) changed lines, or adds
# more than DEVKIT_MAX_NEW_TEST_FILES (default 1) new test files, Claude must
# shrink the change or justify it. Each block raises the bar to the size already
# justified, so a justified change isn't flagged again every turn.
set -u
. "$(dirname "$0")/lib.sh"
[ "$(printf '%s' "$INPUT" | jq -r '.stop_hook_active // false')" = "true" ] && exit 0
in_git_repo || exit 0
ROOT=$(cat "$STATE_DIR/root" 2>/dev/null || git -C "$CWD" rev-parse --show-toplevel)
BASE=$(cat "$STATE_DIR/base" 2>/dev/null || git -C "$ROOT" rev-parse HEAD 2>/dev/null) || exit 0
[ -n "$BASE" ] || exit 0
touch "$STATE_DIR/untracked"

MAX_LINES=${DEVKIT_DIFF_MAX_LINES:-300}
MAX_TESTS=${DEVKIT_MAX_NEW_TEST_FILES:-1}
LOCKFILES='(^|/)(package-lock\.json|yarn\.lock|pnpm-lock\.yaml|bun\.lockb?|Cargo\.lock|poetry\.lock|uv\.lock|Gemfile\.lock|composer\.lock|go\.sum)$'
TESTS='(^|/)(tests?|__tests__|spec)/|\.(test|spec)\.[A-Za-z]+$|_test\.[A-Za-z]+$|(^|/)test_[^/]*\.py$'

# Changed lines in tracked files since the baseline (binary files count as 0).
TRACKED=$(git -C "$ROOT" diff --numstat "$BASE" -- 2>/dev/null \
  | grep -vE "$LOCKFILES" | awk '$1 != "-" { s += $1 + $2 } END { print s + 0 }')
# Untracked files created during the session.
NEW_UNTRACKED=$(git -C "$ROOT" ls-files --others --exclude-standard | grep -vxFf "$STATE_DIR/untracked" || true)
UNTRACKED=0
while IFS= read -r f; do
  [ -n "$f" ] && [ -f "$ROOT/$f" ] || continue
  printf '%s' "$f" | grep -qE "$LOCKFILES" && continue
  grep -Iq . "$ROOT/$f" 2>/dev/null || continue   # skip binary/empty
  UNTRACKED=$((UNTRACKED + $(wc -l < "$ROOT/$f" | tr -d ' ')))
done <<< "$NEW_UNTRACKED"
LINES=$((TRACKED + UNTRACKED))

ADDED=$( { git -C "$ROOT" diff --name-only --diff-filter=A "$BASE" -- 2>/dev/null; printf '%s\n' "$NEW_UNTRACKED"; } | grep -E "$TESTS" | sort -u)
NEW_TESTS=$(printf '%s' "$ADDED" | grep -c . || true)

ACK_LINES=$(cat "$STATE_DIR/ack-lines" 2>/dev/null || echo 0)
ACK_TESTS=$(cat "$STATE_DIR/ack-tests" 2>/dev/null || echo "$MAX_TESTS")
[ "$ACK_TESTS" -lt "$MAX_TESTS" ] && ACK_TESTS=$MAX_TESTS

PROBLEMS=""
if [ "$LINES" -gt $((ACK_LINES + MAX_LINES)) ]; then
  PROBLEMS="$PROBLEMS This session changed $LINES lines (budget $MAX_LINES, lockfiles excluded)."
fi
if [ "$NEW_TESTS" -gt "$ACK_TESTS" ]; then
  PROBLEMS="$PROBLEMS This session added $NEW_TESTS new test files (budget $MAX_TESTS): $(printf '%s' "$ADDED" | tr '\n' ' ')."
fi
[ -n "$PROBLEMS" ] || exit 0

printf '%s\n' "$LINES" > "$STATE_DIR/ack-lines"
printf '%s\n' "$NEW_TESTS" > "$STATE_DIR/ack-tests"
REASON="devkit diff-budget:$PROBLEMS Before finishing, review the diff (git diff --stat). Revert changes the task didn't require, such as rewritten code, reformatting, renames and speculative additions. Fold new tests into existing test files where they fit, and delete tests that catch no realistic regression. If the size is genuinely needed, tell the user in one or two sentences why."
jq -n --arg r "$REASON" '{decision:"block",reason:$r}'
exit 0
