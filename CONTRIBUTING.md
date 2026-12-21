# Contributing Guide

##  Branch Naming

Use the following format for branch names: `<type>/<short-description>`

- `feature/` — for new functionality (e.g., `feature/add-version-flag`)
- `fix/` — for bug fixes (e.g., `fix/memory-leak-in-parser`)
- `docs/` — for documentation changes (e.g., `docs/update-readme-build`)
- `chore/` — for project maintenance (e.g., `chore/update-gitignore`)

##  Commit Requirements

A commit message must look like: `<type>(<scope>): <description>`

- `feat:` — new feature
- `fix:` — bug fix
- `docs:` — documentation changes
- `test:` — adding or updating tests
- `refactor:` — code refactoring
- `chore:` — routine tasks that do not affect application code

**Example:** `feat(cli): add --version flag to print application version`

##  Pull Request (PR) Workflow

1. Make sure your branch is created from the up-to-date `main`.
2. Make your changes and commits.
3. Push the branch to GitHub (`git push`).
4. Open a Pull Request into `main`.
5. Fill in the PR template that is inserted automatically.
6. Link the PR to the related Issue using keywords (e.g., `Closes #123`).

##  Review and Addressing Feedback

- Every PR must be reviewed by at least one other contributor.
- If the reviewer requests changes, make fixes **in the same branch**. Do not open a new PR.
- After making fixes, request a re-review.
- All comments and discussions in the PR must be resolved before merging.

##  Running Tests

Before pushing your changes, make sure all tests pass:

```bash
make test
```
