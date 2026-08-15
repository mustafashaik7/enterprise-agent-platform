# AGENTS.md

Instructions for AI coding agents (Codex, Claude Code, and other approved
engineering agents) working in this repo.

## Current state

Day-0 skeleton only. There is no agent runtime, orchestration, or MCP tool
code yet — do not implement `apps/`, `services/`, `platform/`, `agents/`, or
`domain-packs/` logic unless
explicitly asked. Most files under those directories are intentional
placeholders with `TODO` markers; leave the TODO in place unless you're the
one fulfilling it.

## Commands

```bash
make setup       # uv sync --dev + install pre-commit hooks
make doctor      # verify the Day-0 toolchain and control files
make lint        # ruff check
make format      # ruff format
make typecheck   # mypy (strict)
make test        # pytest
make security    # local secret-scan hook
make check       # lint + typecheck + test (what CI runs)
make day0        # full local Day-0 readiness gate
```

## Conventions

- Python >= 3.11, dependency management via `uv` (`pyproject.toml`), no `pip freeze` / `requirements.txt`.
- Lint/format: `ruff` (config in `pyproject.toml`). Don't hand-format — run `make format`.
- Types: `mypy --strict` on every Python module introduced under `apps/`,
  `services/`, `platform/`, `agents/`, and `domain-packs/`. Update the explicit
  mypy paths when a lab adds the first Python file to a placeholder directory.
- Tests live under `tests/{unit,integration,contract,security,chaos,eval}/` using the matching pytest marker.
- Commit messages: [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `chore:`, `docs:`, ...).
- Never commit real secrets; `.env.example` only, real values go in a local, git-ignored `.env`.
