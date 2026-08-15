# enterprise-agent-platform

> **Status: Day-0 platform skeleton.** This repository currently contains
> project structure, engineering hygiene (CI, linting, typing, tests,
> pre-commit, secret scanning), and documentation scaffolding only.
> **No agent logic, orchestration, MCP tools, workflows, observability,
> evals, or capstone functionality has been implemented yet.** Each area
> below is a placeholder with a `TODO` pointing at the lab/milestone that
> will fill it in.

## What this is

A production-shaped monorepo for building and operating an enterprise
agentic AI platform, designed to eventually support:

- **Model layer**: Claude / Anthropic, Claude Code / Cowork
- **Orchestration**: LangGraph, LangChain, CrewAI
- **Tooling**: Model Context Protocol (MCP)
- **Automation**: n8n
- **Observability & tracing**: OpenTelemetry, LangSmith, Langfuse
- **Evaluation & guardrails**: NVIDIA NeMo Evaluator/Guardrails, OpenAI Evals
- **Skills & context**: Hugging Face Skills/Context patterns

## Repository layout

| Path | Purpose |
| --- | --- |
| `apps/` | Deployable services (single-agent runtime, multi-agent orchestrator, workflow gateway, MCP gateway) |
| `platform/` | Shared platform capabilities (harness, context, memory, observability, eval-harness, guardrails, reliability, economics, improvement-loop) |
| `agents/` | Individual agent definitions (supervisor, support, billing, policy, operations) |
| `skills/` | `SKILL.md` capability definitions per domain |
| `automation/` | n8n workflows and agentic-SDLC automation |
| `contracts/`, `schemas/` | Interface and data contracts between components |
| `prompts/` | Versioned prompt sources |
| `evals/`, `benchmarks/` | Evaluation suites and benchmark definitions |
| `telemetry/` | Telemetry/observability configuration |
| `security/` | Security policies, threat models, scanning config |
| `tests/` | Unit, integration, contract, security, chaos, and eval tests |
| `infra/` | Infrastructure as code |
| `runbooks/`, `adr/`, `ddr/` | Operational runbooks, Architecture/Design Decision Records |
| `docs/` | System design, threat model, SLOs, ROI, defense briefs |

See [ARCHITECTURE.md](ARCHITECTURE.md) for the (placeholder) system design.

## Quickstart

```bash
make setup    # uv sync + install pre-commit hooks
make check    # lint + typecheck + test
```

Copy `.env.example` to `.env` and fill in real values before running anything
that needs credentials (none of the current skeleton does).

## Engineering standards

- [AGENT_ORCHESTRATION_STANDARD.md](AGENT_ORCHESTRATION_STANDARD.md)
- [AGENTIC_WORKFLOW_STANDARD.md](AGENTIC_WORKFLOW_STANDARD.md)
- [CONTEXT_ENGINEERING_STANDARD.md](CONTEXT_ENGINEERING_STANDARD.md)
- [TECHNOLOGY_DECISIONS.md](TECHNOLOGY_DECISIONS.md)
- [SECURITY.md](SECURITY.md) · [EVALUATION.md](EVALUATION.md) · [OPERATIONS.md](OPERATIONS.md)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Every commit runs through
`pre-commit` (ruff, mypy-adjacent checks, hygiene hooks) and CI
(`.github/workflows/ci.yml`, `security.yml`).

## License

[MIT](LICENSE)
