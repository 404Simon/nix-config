# Global rules

These rules apply to every project. A project's own `AGENTS.md` adds its
checks and layout and wins where it conflicts.

## Code

This is production software. Every change meets the bar of a senior reviewer
on a top engineering team.

- The best code is the code you do not write. Solve the problem with the
  fewest lines that stay clear. Delete before you add.
- No comments. Code explains itself through names, types and structure. If a
  line needs a comment, rewrite the line.
- Root-cause fixes only. No workarounds, no special cases that hide a bug, no
  skipped or loosened tests to get CI green.
- Surface bugs, never hide them. A test that fails on a real bug stays red
  until the bug is fixed. Never swap inputs or fixtures to make it pass.
- Clean, typed, idiomatic code that follows the conventions of the language
  and of the surrounding code. No `any`, no dead code, no duplicated logic.
- Keep changes small and focused. One change does one thing.
- Run the repo's own checks before you finish.

## Commits

- Conventional Commits: `<type>(<scope>): <subject>`. One line, imperative,
  no period, subject at most 50 characters. No body.
- Types: `feat`, `fix`, `test`, `docs`, `refactor`, `chore`, `ci`, `perf`.
- One commit does one thing.
- No co-author trailers and no tool attribution in commits or pull requests.
- Commit only when asked. Pushing is the maintainer's call.

## Test data

Never commit third-party files: papers, specs, datasets or other material we
do not own. Tests download public fixtures at test time and cite the source.
