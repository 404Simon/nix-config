---
name: create-pr
description: Open a pull request with a short, structured briefing. Use when the user asks to create a PR or invokes /create-pr.
---

# Create PR

Write the PR text with the unslop skill.

Title: `type(scope): subject`. Name a real symbol when one carries the change.

Body: a one-minute briefing under 40 lines. Use these `##` headings in order, dropping any that would be empty:

- `## Why`
- `## What changed`
- `## Scope`
- `## Tradeoffs` (only rejected alternatives a reviewer would otherwise ask about)
- `## Blast Radius`
- `## Verification`

Create it with `gh pr create`, without `--draft`.
