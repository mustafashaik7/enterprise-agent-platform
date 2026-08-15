# Claude Code project guidance

This repository is a Day-0 skeleton. Read and follow [`AGENTS.md`](AGENTS.md)
before making changes. Durable engineering policy lives in:

- [`ARCHITECTURE.md`](ARCHITECTURE.md)
- [`SECURITY.md`](SECURITY.md)
- [`EVALUATION.md`](EVALUATION.md)
- [`TECHNOLOGY_DECISIONS.md`](TECHNOLOGY_DECISIONS.md)
- [`AGENT_ORCHESTRATION_STANDARD.md`](AGENT_ORCHESTRATION_STANDARD.md)
- [`AGENTIC_WORKFLOW_STANDARD.md`](AGENTIC_WORKFLOW_STANDARD.md)
- [`CONTEXT_ENGINEERING_STANDARD.md`](CONTEXT_ENGINEERING_STANDARD.md)
- domain capability definitions under `skills/*/SKILL.md`

Do not add agent logic, external API calls, or framework dependencies unless a
specific lab authorizes them. Work on a feature branch, preserve human review,
surface uncertainty, and never weaken tests or gates to make a change pass.
Before proposing a pull request, run `make day0` plus any lab-specific tests and
evals. GitHub CI, security/eval gates, CODEOWNERS, and human review are the
authoritative merge and release controls.
