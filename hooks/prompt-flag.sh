#!/usr/bin/env bash
# UserPromptSubmit: if the user's prompt asks for a rewrite, allow full-file
# rewrites until the next prompt. Otherwise clear the permission.
set -u
. "$(dirname "$0")/lib.sh"
PROMPT=$(printf '%s' "$INPUT" | jq -r '.prompt // ""')
if printf '%s' "$PROMPT" | grep -qiE '\brewrit(e|es|ing|ten)\b'; then
  touch "$STATE_DIR/allow-rewrite"
else
  rm -f "$STATE_DIR/allow-rewrite"
fi
exit 0
