# Shared helpers for devkit hooks. Sourced, not executed.
# Reads the hook's JSON input from stdin into $INPUT.
INPUT=$(cat)
SESSION_ID=$(printf '%s' "$INPUT" | jq -r '.session_id // "unknown"')
CWD=$(printf '%s' "$INPUT" | jq -r '.cwd // empty')
[ -n "$CWD" ] || CWD=$PWD
STATE_DIR="${TMPDIR:-/tmp}/devkit-hooks/$SESSION_ID"
mkdir -p "$STATE_DIR"

in_git_repo() { git -C "$CWD" rev-parse --is-inside-work-tree >/dev/null 2>&1; }
