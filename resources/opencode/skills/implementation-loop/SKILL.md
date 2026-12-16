---
name: implementation-loop
description: Implement a spec with subagents in small workpackages. Every package gets an adversarial review, then a fixer and another review until clean. Use when the user asks to use subagents for implementation, run implement/review/fix loops, orchestrate a feature, or split work into workpackages.
---

# Implementation Loop

One agent writes code, a second tries to break it, a third fixes only what was
found. Repeat until the review is clean, then move to the next package. You are
the orchestrator: you slice, brief, integrate and verify.

## 1. Slice

- Read the spec and the code it touches. List callers, tests, fixtures, config
  and data the change must reach.
- Ask the user about real uncertainties before writing code. Fix shared
  contracts yourself: interfaces, file formats, names, schemas.
- Cut workpackages that own disjoint files. Order them by dependency.
- Run independent packages in parallel. Never run two agents on the same files.
- Keep one package small enough for a reviewer to read in one pass.

## 2. Implement

One subagent per package. Brief it with:

- Scope. The exact files it owns, and the files it must not touch.
- Contract. Signatures, formats, behaviour, edge cases, error types.
- Environment. Test and build commands, installed tools, language version.
- Constraints. Minimal diff, no new dependencies, no commits, work in `/tmp`
  when the task is exploratory.
- Report. Files changed, exact outputs, test result, open questions.

Tell it to run the real checks before reporting.

## 3. Review

Give a fresh agent the same contract, not the implementer's reasoning. The
review must be adversarial:

- Read the code and tests. Reproduce critical paths with real commands, builds
  or compiles. Probe edge cases and failure modes.
- Check that tests fail when the fix is reverted. Call out vacuous tests.
- Look for data loss, silent corruption, broken callers, doc drift and
  over-engineering.
- Classify each finding as BLOCKER, MAJOR or MINOR with file:line, a concrete
  failure, and the smallest fix.
- End with `CLEAN` if there is no blocker or major, otherwise `NEEDS_FIXES`.

No praise. No padding. A reviewer that edits files is not a reviewer.

## 4. Fix and re-review

Send only the accepted findings to a fixer:

- Apply the smallest fix. No redesign, no new features, no unrelated cleanup.
- Rerun the checks and report the exact evidence.
- Re-review the changed behaviour, not the whole package. Loop until `CLEAN`.
- If the same class of defect repeats, fix the contract or the design.

Minors are optional. Decide explicitly which ones to take.

## 5. Integrate

When all packages are clean:

- Run the whole suite. Build and install from a clean environment.
- Test on the real data or document, ideally a copy. Back up user files before
  touching a real repo. Preserve uncommitted edits.
- Use a worktree or branch when another agent may work in the same repo.
- Run one final whole-repo review. Report what changed, what was verified, what
  was skipped, and the risks.
- Commit only when the user asks.

## Loop

```
slice -> implement -> review -> clean? -> next package -> final review
                         | no
                         v
                      fix -> review
```

## Anti-patterns

- One agent for the whole feature.
- A reviewer with no reproduction, no build and no failing test.
- A fixer that ignores findings or starts a refactor.
- Parallel agents editing the same files.
- Accepting `CLEAN` without evidence.
- Committing on the agent's own initiative.
