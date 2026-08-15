# Contributing

## Setup

```bash
git clone https://github.com/mustafashaik7/enterprise-agent-platform.git
cd enterprise-agent-platform
make setup
```

## Workflow

1. Branch from `main`: `git checkout -b feat/short-description`.
2. Make changes. Run `make check` before committing.
3. `pre-commit` runs automatically on `git commit`; fix anything it flags.
4. Commit using [Conventional Commits](https://www.conventionalcommits.org/)
   (`feat:`, `fix:`, `chore:`, `docs:`, `test:`, `refactor:`, `ci:`, `security:`).
5. Open a PR using the template in `.github/pull_request_template.md`.
   CI (`ci.yml`, `security.yml`) must pass.
6. For any non-trivial technical choice, add an ADR (`adr/`) or DDR (`ddr/`)
   using the templates provided.

## Code review

CODEOWNERS (`.github/CODEOWNERS`) requires review from the platform owner
on all changes while this is a single-maintainer project.

## Reporting issues

Use GitHub Issues for bugs/feature requests. For security issues, see
[SECURITY.md](SECURITY.md) — do not open a public issue.
