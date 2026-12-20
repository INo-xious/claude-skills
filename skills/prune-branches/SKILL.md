---
name: prune-branches
description: "Clean up a repo with too many local branches and worktrees: sort them into safe-to-delete and needs-a-decision, show the list, and delete only what the user approves. Use for /prune-branches, 'clean up branches', or 'too many branches'."
disable-model-invocation: true
---

# Prune branches

Never delete anything before the user approves the list.

## 1. Inventory

Run `git fetch --prune` first if the repo has a remote, so upstream status is current. Find the default branch (`git symbolic-ref refs/remotes/origin/HEAD`, else `main` or `master`).

For each local branch other than the default and the one checked out, collect: last commit date, commits not in the default branch (`git rev-list --count <default>..<branch>`), whether its upstream is gone (`git branch -vv` shows `: gone]`), and whether a worktree has it checked out (`git worktree list`).

## 2. Sort

- **Safe to delete:** fully merged into the default branch, or zero commits of its own. `git branch -d` will accept these.
- **Upstream gone:** the remote branch was deleted, usually after its PR merged. Check whether the work landed (a squash merge leaves the branch looking unmerged): compare `git diff <default>...<branch>` against the default branch, or find the PR.
- **Needs a decision:** unmerged commits and no sign they landed. Show the commit subjects.
- **Worktree branches:** checked out in a worktree, including the app's `claude/...` session branches. Removing the worktree comes first (`git worktree remove <path>`); refuse if it has uncommitted changes, and report them.

## 3. Confirm and delete

Show the four groups as a table: branch, last commit date, unmerged commits, and the proposed action. Ask the user to approve by group or by branch.

Delete approved branches with `git branch -d`. Use `-D` only for a branch the user approved after seeing its unmerged commits. Never delete remote branches unless the user asks for that separately. Run `git worktree prune` at the end.

Report what was deleted, and the SHA of each deleted branch's tip so it can be restored with `git branch <name> <sha>`.
