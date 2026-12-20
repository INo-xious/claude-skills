#!/usr/bin/env bash
# Stop: before Claude ends its turn, find local branches created during this
# session that aren't checked out. Branches with no commits of their own must be
# deleted; branches with unmerged commits must be named to the user. Each branch
# is raised once per session.
set -u
. "$(dirname "$0")/lib.sh"
[ "$(printf '%s' "$INPUT" | jq -r '.stop_hook_active // false')" = "true" ] && exit 0
in_git_repo || exit 0
[ -f "$STATE_DIR/branches" ] && [ -f "$STATE_DIR/start-commit" ] || exit 0
ROOT=$(cat "$STATE_DIR/root")
START=$(cat "$STATE_DIR/start-commit")
touch "$STATE_DIR/branches-reported"

# Branches checked out here or in any worktree are in use, not strays.
IN_USE=$(git -C "$ROOT" worktree list --porcelain | sed -n 's|^branch refs/heads/||p')

EMPTY=""; UNMERGED=""
while IFS= read -r b; do
  [ -n "$b" ] || continue
  grep -qxF -- "$b" "$STATE_DIR/branches" && continue          # existed at start
  grep -qxF -- "$b" "$STATE_DIR/branches-reported" && continue # already raised
  printf '%s\n' "$IN_USE" | grep -qxF -- "$b" && continue
  N=$(git -C "$ROOT" rev-list --count "$START..refs/heads/$b" 2>/dev/null || echo 0)
  if [ "$N" -eq 0 ]; then EMPTY="$EMPTY $b"; else UNMERGED="$UNMERGED $b ($N commit(s))"; fi
  printf '%s\n' "$b" >> "$STATE_DIR/branches-reported"
done < <(git -C "$ROOT" for-each-ref --format='%(refname:short)' refs/heads)

[ -n "$EMPTY$UNMERGED" ] || exit 0
REASON="devkit branch-hygiene: this session created branches that aren't checked out."
[ -n "$EMPTY" ] && REASON="$REASON No commits of their own, so delete them now with git branch -d:$EMPTY."
[ -n "$UNMERGED" ] && REASON="$REASON Unmerged work:$UNMERGED. Don't delete these. Name each one in your reply to the user, with what it holds, so they can merge or delete it."
jq -n --arg r "$REASON" '{decision:"block",reason:$r}'
exit 0
