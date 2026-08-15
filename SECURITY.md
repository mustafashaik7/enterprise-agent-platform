# Security Policy

## Reporting a vulnerability

This is a personal/portfolio project. Please open a private security
advisory via GitHub ("Security" tab → "Report a vulnerability") rather than
a public issue. Do not include real credentials or sensitive data in any
report.

## Secret handling

- Never commit real credentials. `.env` is git-ignored; only
  `.env.example` (placeholder values) is tracked — see [.env.example](.env.example).
- **GitHub secret scanning & push protection** should be enabled on this
  repository (Settings → Code security) to block accidental secret pushes.
- [`.gitleaks.toml`](.gitleaks.toml) configures gitleaks, run in CI via
  `.github/workflows/security.yml` (`gitleaks/gitleaks-action`) on every
  push and PR.
- Locally, `pre-commit`'s `detect-private-key` hook runs on every commit;
  run `make security` for a quick local check.

## Dependency scanning

- Dependabot (`.github/dependabot.yml`) checks Python and GitHub Actions
  dependencies weekly.
- `.github/workflows/security.yml` runs GitHub's dependency review action
  on pull requests.

## Threat modeling

TODO(lab: threat-model): populate [`docs/threat-model/`](docs/threat-model/)
once agents, MCP tools, and external integrations (n8n, third-party APIs)
exist to model.

## Scope note

This skeleton makes **no real API calls** and contains **no agent
implementation**. Security review of actual agent/tool behavior (prompt
injection, tool-call authorization, data exfiltration via MCP, etc.) starts
once that code lands.
