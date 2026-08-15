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
| `services/` | Future background workers and scheduled jobs; placeholder only on Day 0 |
| `platform/` | Shared agent and AI Data capabilities, including harness, semantics, metadata, knowledge graph, context/data products, eventing, AI infrastructure planning, observability, evaluation, security, reliability, and economics |
| `agents/` | Individual agent definitions (supervisor, support, billing, policy, operations) |
| `domain-packs/` | Interchangeable domain configurations proving reuse of the shared platform, including the hospitality role-alignment extension |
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

The curriculum's role-alignment evidence is documented under
[`docs/role-alignment/`](docs/role-alignment/README.md). It connects the same
incremental labs to engineering, platform-product, infrastructure, adoption,
thought-leadership, and commercialization responsibilities without adding
Day-0 implementation.

See [ARCHITECTURE.md](ARCHITECTURE.md) for the (placeholder) system design.

## Quickstart

```bash
make setup    # uv sync + install pre-commit hooks
make doctor   # verify local Day-0 prerequisites
make check    # lint + typecheck + test
make day0     # complete local readiness gate
```

Copy `.env.example` to `.env` and fill in real values before running anything
that needs credentials (none of the current skeleton does).

The incremental lab sequence is documented in
[`docs/lab-roadmap/README.md`](docs/lab-roadmap/README.md). Dependencies for
agent frameworks and external services are intentionally added by the lab that
first needs them; Day 0 does not install unused production frameworks.

The complete debranded 10-day intensive is stored in
[`docs/curriculum/`](docs/curriculum/README.md), alongside the repository it
will evolve.

Daily objectives, implementation notes, evidence, and exit gates are maintained
in [`docs/daily-learning/`](docs/daily-learning/README.md), beginning with the
[Day-0 scaffolding write-up](docs/daily-learning/day-00.md).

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
