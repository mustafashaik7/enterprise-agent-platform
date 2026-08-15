# Day 0 - Production-shaped repository skeleton

## Status

Complete. Day 0 establishes the repository structure and engineering controls
needed to run Days 1-10 incrementally. It intentionally implements no agent,
orchestration, MCP, workflow, observability, evaluation, or capstone behavior.

## Day-0 objective

Create a public, professional monorepo that is inexpensive to change now but
already has the boundaries, quality gates, ownership, security hygiene, and
documentation needed to grow into an enterprise agent platform.

Day 0 answers four questions:

1. Where will each future capability live?
2. What quality and security checks must every change pass?
3. Which decisions and responsibilities must remain visible to reviewers?
4. What is explicitly deferred until evidence from a later lab justifies it?

## Original scaffolding prompt

The canonical prompt log is [`PROMPTS.md`](../../PROMPTS.md). The initial prompt
is reproduced here so the Day-0 learning record is self-contained.

<details>
<summary>Show the original prompt</summary>

```text
Act as my Principal Agentic AI Platform Engineer.

I want to create only the initial skeleton of a public GitHub monorepo for my
Agentic AI Platform project. Do not implement the actual agent logic,
orchestration, MCP tools, workflows, observability, evals, or capstone
functionality yet.

My GitHub profile is:
https://github.com/mustafashaik7

Create a new public repository named:
enterprise-agent-platform

The repository should be production-shaped from Day 0 and ready to support the
following technologies later:

Claude/Anthropic, Claude Code/Cowork, LangGraph/LangChain, CrewAI, MCP, n8n,
LangSmith, Langfuse, OpenTelemetry, NVIDIA NeMo Evaluator/Guardrails, OpenAI
Evals, and Hugging Face Skills/Context.

Build only the project skeleton and engineering hygiene.

The target structure should be approximately:

enterprise-agent-platform/
|-- apps/
|   |-- single-agent-runtime/
|   |-- multi-agent-orchestrator/
|   |-- workflow-gateway/
|   `-- mcp-gateway/
|-- platform/
|   |-- harness/
|   |-- context/
|   |-- memory/
|   |-- observability/
|   |-- eval-harness/
|   |-- guardrails/
|   |-- reliability/
|   |-- economics/
|   `-- improvement-loop/
|-- agents/
|   |-- supervisor/
|   |-- support/
|   |-- billing/
|   |-- policy/
|   `-- operations/
|-- skills/
|   |-- support/SKILL.md
|   |-- billing/SKILL.md
|   |-- policy/SKILL.md
|   `-- operations/SKILL.md
|-- automation/
|   |-- n8n/
|   `-- agentic-sdlc/
|-- contracts/
|-- prompts/
|-- schemas/
|-- evals/
|-- telemetry/
|-- benchmarks/
|-- security/
|-- tests/
|   |-- unit/
|   |-- integration/
|   |-- contract/
|   |-- security/
|   |-- chaos/
|   `-- eval/
|-- infra/
|-- runbooks/
|-- adr/
|-- ddr/
|-- excalidraw/
|-- docs/
|   |-- system-design/
|   |-- threat-model/
|   |-- slo/
|   |-- roi/
|   `-- defense-briefs/
|-- .github/
|   |-- workflows/
|   |   |-- ci.yml
|   |   |-- security.yml
|   |   |-- evals.yml
|   |   `-- release.yml
|   |-- CODEOWNERS
|   |-- dependabot.yml
|   `-- pull_request_template.md
|-- AGENTS.md
|-- ARCHITECTURE.md
|-- SECURITY.md
|-- EVALUATION.md
|-- OPERATIONS.md
|-- TECHNOLOGY_DECISIONS.md
|-- AGENT_ORCHESTRATION_STANDARD.md
|-- AGENTIC_WORKFLOW_STANDARD.md
|-- CONTEXT_ENGINEERING_STANDARD.md
|-- README.md
|-- CONTRIBUTING.md
|-- CHANGELOG.md
|-- .env.example
|-- .gitignore
|-- .editorconfig
|-- .pre-commit-config.yaml
|-- pyproject.toml
|-- Makefile
`-- Dockerfile

The skeleton must include these Day-0 engineering hygiene requirements:

- Python project initialized with modern packaging
- typed Python baseline
- formatter/linter configuration
- pytest configuration
- .env.example with placeholder values only
- .gitignore protecting .env and local secrets
- Gitleaks configuration or GitHub secret scanning guidance
- pre-commit hooks
- dependency scanning
- GitHub Actions CI skeleton
- CODEOWNERS
- Dependabot
- PR template
- basic Dockerfile
- Makefile commands such as setup, lint, test, security, and check
- placeholder ADR and DDR templates
- placeholder runbook template
- placeholder SKILL.md templates
- placeholder architecture/system-design documentation
- no real credentials
- no real API calls
- no actual agent implementation yet

For placeholder files, add concise TODOs explaining what will be built during
the later labs.

Keep the repository clean and professional. Do not create hundreds of empty
files or unnecessary abstractions.

Work with me interactively:

1. First show me the proposed final directory tree.
2. Explain any changes you recommend.
3. Give me the exact shell commands to create the repository locally.
4. Create the minimum starter contents for the important files.
5. Run sanity checks.
6. Help me initialize Git.
7. Help me create the public GitHub repository.
8. Push the initial commit.

The first commit should represent only:

chore: initialize production-grade agent platform monorepo

Before pushing, verify:

[ ] no secrets
[ ] .env ignored
[ ] .env.example safe
[ ] lint passes
[ ] tests pass
[ ] pre-commit passes
[ ] secret scan passes
[ ] repository structure is documented
[ ] README clearly states this is the Day-0 platform skeleton
```

</details>

## What the scaffolding covers

### 1. Repository and packaging foundation

| Area | Day-0 implementation | Why it matters |
| --- | --- | --- |
| Python metadata | [`pyproject.toml`](../../pyproject.toml) | Defines Python 3.11+, project metadata, development dependencies, and tool configuration in one standard file. |
| Reproducible dependencies | [`uv.lock`](../../uv.lock) | Locks the Day-0 toolchain so local and CI environments resolve the same versions. |
| Deliberately empty runtime dependencies | `dependencies = []` | Prevents premature framework commitment; each lab adds only what its experiment needs. |
| Public license | [`LICENSE`](../../LICENSE) | Makes reuse terms explicit for the public repository. |
| Editor consistency | [`.editorconfig`](../../.editorconfig) | Normalizes whitespace, indentation, line endings, and final newlines. |

The package is configured as a workspace/tooling project rather than a
publishable Python distribution. Applications can introduce their own packaging
boundaries when deployable code actually exists.

### 2. Typed quality baseline

- Ruff supplies linting, import ordering, modernization checks, and formatting.
- Strict mypy establishes the typing policy before application code exists.
- Mypy currently targets `tests/`; each later lab must add any new Python source
  path to its configured coverage.
- Pytest defines unit, integration, contract, security, chaos, and evaluation
  marker categories.
- The initial smoke test proves test discovery and CI execution without
  pretending to test agent behavior.

Configuration: [`pyproject.toml`](../../pyproject.toml). Test structure:
[`tests/`](../../tests/).

### 3. Local developer workflow

The [`Makefile`](../../Makefile) provides one stable interface:

| Command | Purpose |
| --- | --- |
| `make setup` | Synchronize development dependencies and install Git hooks. |
| `make doctor` | Verify the required toolchain and repository controls. |
| `make lint` | Run Ruff static checks. |
| `make format` | Apply Ruff formatting. |
| `make typecheck` | Run the strict mypy baseline. |
| `make test` | Run pytest. |
| `make security` | Run the local private-key check and point to full CI scanning. |
| `make check` | Run lint, typing, and tests. |
| `make precommit` | Execute every pre-commit hook across the repository. |
| `make day0` | Run the complete local Day-0 readiness gate. |

### 4. Commit-time hygiene

[`.pre-commit-config.yaml`](../../.pre-commit-config.yaml) checks:

- trailing whitespace and final newlines;
- YAML and TOML syntax;
- accidental large files and merge-conflict markers;
- private keys and mixed line endings;
- Ruff lint/format; and
- mypy.

These hooks provide fast feedback before code reaches GitHub. CI remains the
authoritative shared gate.

### 5. Secrets and environment safety

- [`.gitignore`](../../.gitignore) ignores `.env`, `.env.*`, private-key file
  types, secret directories, local caches, logs, and build output while allowing
  `.env.example`.
- [`.env.example`](../../.env.example) documents future configuration names
  using inert placeholders only.
- [`.gitleaks.toml`](../../.gitleaks.toml) configures secret scanning.
- [`SECURITY.md`](../../SECURITY.md) documents reporting and secure-development
  expectations.
- No credential is required to validate Day 0, and no external model or service
  call is made.

### 6. Continuous integration and supply-chain hygiene

| Control | File | Day-0 behavior |
| --- | --- | --- |
| CI | [`.github/workflows/ci.yml`](../../.github/workflows/ci.yml) | Installs with uv, then checks lint, formatting, typing, tests, and coverage. |
| Security | [`.github/workflows/security.yml`](../../.github/workflows/security.yml) | Runs Gitleaks on full Git history and dependency review on pull requests. |
| Evaluation | [`.github/workflows/evals.yml`](../../.github/workflows/evals.yml) | Placeholder workflow for real evaluation gates introduced later. |
| Release | [`.github/workflows/release.yml`](../../.github/workflows/release.yml) | Placeholder workflow until deployable artifacts exist. |
| Dependency updates | [`.github/dependabot.yml`](../../.github/dependabot.yml) | Requests weekly Python and GitHub Actions updates. |

SAST, container scanning, SBOM generation, signing, and provenance are deferred
until the repository contains a real deployable artifact.

### 7. Collaboration and change governance

- [`.github/CODEOWNERS`](../../.github/CODEOWNERS) establishes a default owner.
- [The pull-request template](../../.github/pull_request_template.md) requires
  tests, hooks, secret hygiene, documentation, and decision records.
- [`CONTRIBUTING.md`](../../CONTRIBUTING.md) defines contribution expectations.
- [`CHANGELOG.md`](../../CHANGELOG.md) provides a public change record.
- [`PROMPTS.md`](../../PROMPTS.md) preserves AI-generation provenance.
- [`AGENTS.md`](../../AGENTS.md) and [`CLAUDE.md`](../../CLAUDE.md) give coding
  agents repository-specific boundaries without granting them release authority.

### 8. Architecture and decision documentation

The repository creates homes for durable engineering reasoning:

- [`ARCHITECTURE.md`](../../ARCHITECTURE.md) - intended platform shape and
  component boundaries;
- [`TECHNOLOGY_DECISIONS.md`](../../TECHNOLOGY_DECISIONS.md) - default choices,
  deferred decisions, and evidence required to revisit them;
- [`adr/`](../../adr/) - architecture decisions;
- [`ddr/`](../../ddr/) - detailed design decisions;
- [`runbooks/`](../../runbooks/) - operational response procedures;
- [`docs/system-design/`](../system-design/) and [`excalidraw/`](../../excalidraw/)
  - written and visual system design;
- [`docs/threat-model/`](../threat-model/), [`docs/slo/`](../slo/), and
  [`docs/roi/`](../roi/) - risk, service, and economic evidence; and
- [`docs/defense-briefs/`](../defense-briefs/) - interview and executive
  architecture defenses.

Templates exist now; real decisions and evidence are added by the lab that
creates them.

### 9. Production-shaped capability boundaries

The skeleton separates deployable entry points from reusable capabilities and
domain configuration:

- `apps/` - future runtime and gateway entry points;
- `services/` - future asynchronous workers and scheduled jobs;
- `platform/` - shared runtime, orchestration, context, AI Data, tool,
  assurance, reliability, tenancy, and economic capabilities;
- `agents/` - future role-specific agent definitions;
- `skills/` - versioned capability instructions;
- `domain-packs/` - domain-owned workflows, policies, synthetic data, and evals
  that must reuse platform controls;
- `automation/` - n8n and agentic-SDLC automation;
- `contracts/`, `schemas/`, and `prompts/` - versioned interfaces and behavior;
- `evals/`, `benchmarks/`, and `telemetry/` - measurable evidence; and
- `infra/` and `security/` - deployment and protection concerns.

This is a logical boundary map, not evidence that the components exist as
running services.

### 10. Minimal container baseline

The [`Dockerfile`](../../Dockerfile) provides a Python 3.11 and uv build/dev
base. It has no application entry point because no deployable application exists
on Day 0. Later labs should create per-application images rather than turning the
root image into an accidental monolith.

### 11. Incremental learning system

- The complete curriculum is stored in [`docs/curriculum/`](../curriculum/).
- The sequence is summarized in [`docs/lab-roadmap/`](../lab-roadmap/).
- Daily guides live in this directory.
- Generic target-title competencies live in [`docs/role-alignment/`](../role-alignment/).
- Each day must add implementation and evidence only to the relevant existing
  boundaries.

## Recommended changes from the approximate target tree

The prompt called the structure approximate, allowing a few deliberate
extensions:

- `services/` separates asynchronous workers from request-serving apps.
- `domain-packs/` proves platform reuse without duplicating platform controls.
- Additional `platform/` placeholders make model access, orchestration,
  identity/policy, tools, tenancy, semantics, metadata, knowledge graphs, data
  products, eventing, and AI infrastructure explicit future boundaries.
- `CLAUDE.md` complements `AGENTS.md` for repository-aware coding tools.
- `docs/curriculum/`, `docs/daily-learning/`, and `docs/role-alignment/` keep the
  learning plan, daily evidence, and generic career outcomes versioned with the
  implementation.

These are documentation-only boundaries on Day 0. They do not authorize early
framework installation or speculative implementation.

## Verification walkthrough

### One-time setup

```bash
git clone https://github.com/mustafashaik7/enterprise-agent-platform.git
cd enterprise-agent-platform
make setup
```

### Complete Day-0 gate

```bash
make day0
```

This verifies the toolchain, linting, strict typing baseline, tests, all
pre-commit hooks, and the local private-key scan.

### Full local secret scan

If Gitleaks is installed:

```bash
gitleaks git . --config .gitleaks.toml --redact --verbose
gitleaks dir . --config .gitleaks.toml --redact --verbose
```

The first command scans Git history; the second scans the working tree.

### Confirm `.env` protection

```bash
git check-ignore -v .env
git status --short
```

The first command must identify a `.gitignore` rule. The second must not show a
local `.env` file.

## Day-0 evidence

- Initial skeleton commit: `433ee0d` - `chore: initialize production-grade
  agent platform monorepo`.
- Prompt provenance commit: `b4dcaa5` - initial generation prompt recorded.
- Lab-readiness commit: `540ee3c` - curriculum and incremental placeholders
  added.
- Local `make day0`, Gitleaks history scan, and Gitleaks directory scan passed
  before this guide was written.

Commit hashes identify immutable evidence; the commands above are the current
repeatable verification contract.

## What Day 0 deliberately does not include

- Agent loops, prompts that call a model, or provider API calls
- LangGraph, LangChain, or CrewAI runtime dependencies
- MCP servers, clients, or tools
- n8n workflow exports
- Context retrieval, memory, ontology, graph, or data-product implementation
- OpenTelemetry instrumentation or observability backends
- Evaluation datasets, judges, or guardrail policies
- Queues, workers, multitenancy, or chaos behavior
- Cloud infrastructure or production deployment
- Real credentials, customer data, or enterprise integrations
- A claim that the platform is production-ready

The distinction is important: **production-shaped** means the repository has a
credible path and controls for production engineering. It does not mean the
future system has been built or proven.

## Key Day-0 learning

1. Repository structure is an architectural decision because it establishes
   ownership, dependency direction, and where controls can be shared.
2. Tooling is useful only when one command can reproduce the same gate locally
   and in CI.
3. Security begins before the first API call through secret hygiene, dependency
   review, ownership, and explicit trust boundaries.
4. Typed contracts, tests, telemetry, and evaluation should be planned before
   framework selection, then implemented only when a concrete lab needs them.
5. Placeholder documentation must state what is deferred and when it will be
   built; empty directories alone communicate nothing.
6. A platform is not a collection of frameworks. It is a set of reusable,
   governed capabilities with evidence that domain teams can safely consume.

## Day-0 exit gate

- [x] Original scaffolding prompt is preserved.
- [x] Repository purpose and Day-0 status are explicit.
- [x] Modern Python packaging and locked development tooling exist.
- [x] Linting and formatting pass.
- [x] Strict typing baseline passes.
- [x] Pytest discovery and smoke test pass.
- [x] `.env` is ignored and `.env.example` contains placeholders only.
- [x] Pre-commit hooks pass.
- [x] Git history and working-tree secret scans pass.
- [x] CI, security, dependency-update, ownership, and PR controls exist.
- [x] ADR, DDR, runbook, Skill, architecture, threat, SLO, ROI, and design
  placeholders explain their future work.
- [x] Repository structure and the incremental lab sequence are documented.
- [x] No agent or external-service implementation exists.

## Next step

Day 1 begins only after rerunning `make day0`. It will introduce the first typed
case contracts and bounded, provider-neutral agent harness, establish a
measurable deterministic baseline, and record the first real ADR/DDR and failure
evidence.
