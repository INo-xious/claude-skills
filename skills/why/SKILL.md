---
name: why
description: "Explain why code is the way it is from the project's record: commits, PRs, issues and ADRs. Use for 'why does X work this way', 'why did we pick Y', a regression's origin, or before changing code whose purpose is unclear."
---

# Why

Answer from the record, not from reading the current code.

1. Find the lines in question, then run `git log -L` or `git blame` on them to find the commit that introduced each part, and every later commit that changed it.
2. Read those commits in full: message, diff, and any linked PR, issue or review discussion. Check `docs/`, ADRs and `CHANGELOG` entries from the same time.
3. If the trail is thin (squashed history, no PR), say so and widen the search: related commits by the same author in the same week, tests added in the same change, comments near the code.

Report:
- **The decision.** What was chosen, and when, with the commit SHA or PR link.
- **The stated reason.** What the authors wrote, cited. Keep their words short and attributed.
- **Your inferences.** Anything you concluded that nobody wrote down, labeled as an inference.
- **What the record doesn't answer.** The open question, and who or what could answer it.

Use `blast-radius` next if the user plans to change the code.
