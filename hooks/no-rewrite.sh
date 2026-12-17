#!/usr/bin/env bash
# PreToolUse (Write): refuse to overwrite an existing, git-tracked file longer
# than DEVKIT_REWRITE_MIN_LINES lines (default 30). Claude is told to use Edit.
# Allowed when the user's latest prompt asked for a rewrite.
set -u
. "$(dirname "$0")/lib.sh"
FILE=$(printf '%s' "$INPUT" | jq -r '.tool_input.file_path // empty')
[ -n "$FILE" ] && [ -f "$FILE" ] || exit 0
[ -f "$STATE_DIR/allow-rewrite" ] && exit 0
DIR=$(dirname "$FILE")
git -C "$DIR" ls-files --error-unmatch -- "$FILE" >/dev/null 2>&1 || exit 0
LINES=$(wc -l < "$FILE" | tr -d ' ')
MIN=${DEVKIT_REWRITE_MIN_LINES:-30}
[ "$LINES" -gt "$MIN" ] || exit 0
REASON="devkit no-rewrite: $FILE is tracked by git and has $LINES lines. Don't overwrite it with Write. Use Edit to change only the lines the task needs. If a full rewrite is really needed, ask the user; a prompt from them that says \"rewrite\" lifts this block."
jq -n --arg r "$REASON" '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:$r}}'
exit 0
