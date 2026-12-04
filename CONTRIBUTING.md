# Contributing to openbell

Thanks for contributing to openbell. We follow concise, review-friendly engineering practices inspired by [Google Engineering Practices](https://google.github.io/eng-practices/).

## Before You Start

- For non-trivial changes, open an issue first to align on scope and behavior.
- Keep pull requests small, focused on one logical change, and free of unrelated formatting churn.

## Development Workflow

1. Fork the repository and create a topic branch from `main` (`feat/...`, `fix/...`, `docs/...`).
2. Make minimal, well-tested changes matching existing project style and security boundaries.
3. Run the repository's local build, lint, and test suites before opening a PR.
4. Use [Conventional Commits](https://www.conventionalcommits.org/) for commit and PR titles:
   - `feat(scope): add ...`
   - `fix(scope): resolve ...`
   - `docs: clarify ...`
   - `ci: pin workflow action SHAs`

## Pull Request Checklist

- Tests and linters pass locally with no skipped assertions.
- Public docs and examples match the implemented behavior.
- No secrets, credentials, `.env` files, or local machine paths are committed.
