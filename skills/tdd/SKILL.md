---
name: tdd
description: Build a feature or fix a bug test-first, with few tests that are worth keeping.
disable-model-invocation: true
---

# Test-driven development

## Agree where to test

Test at a public boundary: the interface a caller uses. Before writing any test, list the boundaries you'd test, with what each catches and misses, and confirm them with the user. This is what keeps the number of tests small.

Follow the repo's existing test files for location, naming and size. Add to an existing file when one covers the area.

## The loop

One behavior at a time:
1. Write one test for it and see it fail for the expected reason.
2. Write only enough code to pass.
3. Repeat, letting what you learned shape the next test.

Don't write all the tests first; they end up testing a design you haven't tried yet. Leave refactoring until the loop is finished.

## What makes a test worth keeping

- It checks behavior through the interface, so it survives a refactor. A test that breaks when behavior hasn't changed is testing the implementation.
- Its expected value comes from somewhere other than the code: a known literal, a worked example, the spec. `expect(total(items)).toBe(items.reduce(...))` can never fail.
- It mocks only what you don't control: external APIs, time, randomness. Use the real thing for your own modules, and a test database where the repo has one.
- It verifies through the interface too: create a user, then fetch it, rather than querying the table.

Adapted from Matt Pocock's `tdd` (MIT).
