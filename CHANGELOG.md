# Changelog

All notable changes to this project are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- Initial Day-0 monorepo skeleton: directory structure for `apps/`,
  `platform/`, `agents/`, `skills/`, `automation/`, `contracts/`, `prompts/`,
  `schemas/`, `evals/`, `telemetry/`, `benchmarks/`, `security/`, `tests/`,
  `infra/`, `runbooks/`, `adr/`, `ddr/`, `excalidraw/`, `docs/`.
- Engineering hygiene: `uv`-based Python packaging, `ruff`, `mypy` (strict),
  `pytest`, `pre-commit`, `.gitleaks.toml`, GitHub Actions CI/security/evals/
  release workflow skeletons, CODEOWNERS, Dependabot, PR template.
- Root documentation: README, ARCHITECTURE, SECURITY, EVALUATION, OPERATIONS,
  TECHNOLOGY_DECISIONS, and the three engineering standards docs (all
  placeholders pending later labs).
