---
name: test-behavior-not-implementation
description: Test what users of the code can observe, not its internals. Use when writing, changing, or reviewing a test.
---

# Test behavior, not implementation

Judge each test against two imagined edits:

- **Break the behavior.** The test must fail.
- **Change only the internals.** The test must still pass.

Rewrite or delete a test that fails either check.

- Call the public interface with concrete inputs.
- Take expected values from the requirement, never from the code under test.
- Assert what an external service receives, not calls to internal helpers.
- Pair "this never happens" with a case where it does happen.
- Assert the error type, not the message.
