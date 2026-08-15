# AGENTS.md

Instructions for AI coding agents (Claude Code, etc.) working in this repo.

## Current state

Day-0 skeleton only. There is no agent runtime, orchestration, or MCP tool
code yet — do not implement `apps/`, `platform/`, or `agents/` logic unless
explicitly asked. Most files under those directories are intentional
placeholders with `TODO` markers; leave the TODO in place unless you're the
one fulfilling it.

## Commands

```bash
make setup       # uv sync --dev + install pre-commit hooks
make lint        # ruff check
make format      # ruff format
make typecheck   # mypy (strict)
make test        # pytest
make security    # local secret-scan hook
make check       # lint + typecheck + test (what CI runs)
```

## Conventions

- Python >= 3.11, dependency management via `uv` (`pyproject.toml`), no `pip freeze` / `requirements.txt`.
- Lint/format: `ruff` (config in `pyproject.toml`). Don't hand-format — run `make format`.
- Types: `mypy --strict` on everything under `apps/`, `platform/`, `agents/`. Tests are exempt from `disallow_untyped_defs`.
- Tests live under `tests/{unit,integration,contract,security,chaos,eval}/` using the matching pytest marker.
- Commit messages: [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `chore:`, `docs:`, ...).
- Never commit real secrets; `.env.example` only, real values go in a local, git-ignored `.env`.
