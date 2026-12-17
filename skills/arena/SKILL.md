---
name: arena
description: "Run several independent attempts at one hard task in parallel, pick the best as a base, and graft the strongest parts of the others into it. Expensive: use only when the user asks for /arena or 'arena this'."
disable-model-invocation: true
---

# Arena

Use this when one attempt would likely lock in the wrong shape: a tricky design, an algorithm, a hard bug fix. Not for routine work; it costs several full attempts.

## 1. Frame

- State the artifact each candidate produces.
- Write a rubric of 3–6 concrete, gradeable criteria. Keep it to yourself; candidates see only the task.
- Pick N, usually 3. If the user wants different directions, give each candidate a different direction; otherwise give all the same prompt.
- Give each candidate its own workspace: `isolation: "worktree"` on the Agent call when the work changes code, otherwise a separate scratch directory.

## 2. Fan out

Spawn all N subagents in one message, in the background. Each gets the task, the relevant files, its own output location, and an instruction to return the artifact plus a short rationale: the alternatives it considered and why it rejected them. If one produces nothing, continue with the rest and note it.

## 3. Judge

Spawn one fresh read-only subagent as judge. It scores each candidate against the rubric, criterion by criterion, and recommends a base. Meanwhile, read every candidate yourself, end to end, and score them the same way.

If you and the judge agree, that confirms the pick. If not, read both rationales and decide; the disagreement usually means the rubric was ambiguous.

Pick the base a future maintainer can extend most easily. When two are tied, prefer the smaller interface.

## 4. Graft

Go through each losing candidate for what's worth porting, usually one or two things. Rewrite each graft by hand so the result reads as one design; don't paste.

If the candidates converged, that's strong agreement: ship the shared shape. If they diverged wildly, the framing was underspecified: reframe and rerun rather than averaging.

## 5. Verify

Verify the result like any other change: run it. If verification finds a problem, either the framing was wrong (rerun) or a candidate had it right and you missed the graft (go back to step 4).

**Report:** the base and why, the judge's verdict, each graft and its source, what was rejected, and the verification result.

Adapted from pstack's `arena` (Lauren Tan, MIT).
