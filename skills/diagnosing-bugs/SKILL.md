---
name: diagnosing-bugs
description: "Diagnose a hard bug, flaky failure or performance regression by building a fast check that reproduces it before theorizing. Use when the cause isn't obvious from the error, a first fix didn't hold, or the user says 'diagnose' or 'debug this'."
---

# Diagnosing bugs

For bugs whose cause isn't obvious. If the error points straight at the fault, fix it and prove the fix; you don't need this.

Commands, logs and traces you show may contain secrets. Replace them with `<REDACTED>`, and keep credentials in environment variables.

## 1. Get one command that fails on this bug

Most of the effort belongs here. The command must:
- assert the exact symptom the user described, so it fails now and passes once the bug is fixed;
- give the same verdict every run;
- run in seconds, without a person.

Pick whatever reaches the bug: a failing test, a curl script, a CLI call diffed against known-good output, a headless browser script, a replayed trace, a small harness around one service, a fuzz loop, `git bisect run`, or the same input through the old and new versions. If only a person can trigger it, script the steps for them with [`scripts/hitl-loop.template.sh`](scripts/hitl-loop.template.sh).

For an intermittent bug, raise the failure rate first: loop it, run it in parallel, add load, narrow the timing window. For a performance regression, the command is a measurement with a baseline.

Run it and show it failing before you settle on a cause. If you can't build one, say what you tried and ask for what's missing: access to an environment that reproduces it, a captured artifact, or permission to add temporary instrumentation. Any cause you suggest without it is a guess; label it as one.

## 2. Shrink it

Remove inputs, config, callers and steps one at a time, rerunning after each, until everything left is needed for the failure.

## 3. Find the cause

List the plausible causes, ranked, each with a prediction: "if X is the cause, changing Y makes it pass." Tell the user the list, since they may rule some out, and carry on without waiting. Test one prediction at a time.

Prefer a debugger or REPL to logs. Give temporary logs a unique prefix, such as `[DEBUG-a4f2]`, so they can all be found and removed.

## 4. Fix and prove it

- If a test can exercise the bug the way it really happens, turn the shrunk case into a regression test, see it fail, then fix. If the only place to test is too shallow to catch the real pattern, don't add a test that gives false confidence; report that gap.
- Rerun the command from step 1 on the original, unshrunk case.
- Remove the debug logs and throwaway harnesses.

**Report:** the cause, the evidence for it, the fix, and the command's output before and after.

Adapted from Matt Pocock's `diagnosing-bugs` (MIT).
