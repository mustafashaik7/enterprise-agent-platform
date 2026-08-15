# Prompts

A log of the prompts used to drive this repository's structure and content,
kept for traceability of what was AI-generated and why.

---

## 1. Initial repo generation

**Date:** 2026-08-15

**Context:** Prompt given to an AI coding agent (acting as "Principal Agentic
AI Platform Engineer") to scaffold the Day-0 skeleton of this monorepo —
structure and engineering hygiene only, no agent/orchestration logic.

```
Act as my Principal Agentic AI Platform Engineer.
I want to create only the initial skeleton of a public GitHub monorepo for my Agentic AI Platform project. Do not implement the actual agent logic, orchestration, MCP tools, workflows, observability, evals, or capstone functionality yet.
My GitHub profile is:
`https://github.com/mustafashaik7`
Create a new public repository named:
`enterprise-agent-platform`
The repository should be production-shaped from Day 0 and ready to support the following technologies later:
Claude/Anthropic, Claude Code/Cowork, LangGraph/LangChain, CrewAI, MCP, n8n, LangSmith, Langfuse, OpenTelemetry, NVIDIA NeMo Evaluator/Guardrails, OpenAI Evals, and Hugging Face Skills/Context.
Build only the project skeleton and engineering hygiene.
The target structure should be approximately:

enterprise-agent-platform/
├── apps/
│   ├── single-agent-runtime/
│   ├── multi-agent-orchestrator/
│   ├── workflow-gateway/
│   └── mcp-gateway/
│
├── platform/
│   ├── harness/
│   ├── context/
│   ├── memory/
│   ├── observability/
│   ├── eval-harness/
│   ├── guardrails/
│   ├── reliability/
│   ├── economics/
│   └── improvement-loop/
│
├── agents/
│   ├── supervisor/
│   ├── support/
│   ├── billing/
│   ├── policy/
│   └── operations/
│
├── skills/
│   ├── support/
│   │   └── SKILL.md
│   ├── billing/
│   │   └── SKILL.md
│   ├── policy/
│   │   └── SKILL.md
│   └── operations/
│       └── SKILL.md
│
├── automation/
│   ├── n8n/
│   └── agentic-sdlc/
│
├── contracts/
├── prompts/
├── schemas/
├── evals/
├── telemetry/
├── benchmarks/
├── security/
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── contract/
│   ├── security/
│   ├── chaos/
│   └── eval/
│
├── infra/
├── runbooks/
├── adr/
├── ddr/
├── excalidraw/
├── docs/
│   ├── system-design/
│   ├── threat-model/
│   ├── slo/
│   ├── roi/
│   └── defense-briefs/
│
├── .github/
│   ├── workflows/
│   │   ├── ci.yml
│   │   ├── security.yml
│   │   ├── evals.yml
│   │   └── release.yml
│   ├── CODEOWNERS
│   ├── dependabot.yml
│   └── pull_request_template.md
│
├── AGENTS.md
├── ARCHITECTURE.md
├── SECURITY.md
├── EVALUATION.md
├── OPERATIONS.md
├── TECHNOLOGY_DECISIONS.md
├── AGENT_ORCHESTRATION_STANDARD.md
├── AGENTIC_WORKFLOW_STANDARD.md
├── CONTEXT_ENGINEERING_STANDARD.md
├── README.md
├── CONTRIBUTING.md
├── CHANGELOG.md
├── .env.example
├── .gitignore
├── .editorconfig
├── .pre-commit-config.yaml
├── pyproject.toml
├── Makefile
└── Dockerfile

The skeleton must include these Day-0 engineering hygiene requirements:

* Python project initialized with modern packaging
* typed Python baseline
* formatter/linter configuration
* pytest configuration
* `.env.example` with placeholder values only
* `.gitignore` protecting `.env` and local secrets
* Gitleaks configuration or GitHub secret scanning guidance
* pre-commit hooks
* dependency scanning
* GitHub Actions CI skeleton
* CODEOWNERS
* Dependabot
* PR template
* basic Dockerfile
* Makefile commands such as `setup`, `lint`, `test`, `security`, and `check`
* placeholder ADR and DDR templates
* placeholder runbook template
* placeholder `SKILL.md` templates
* placeholder architecture/system-design documentation
* no real credentials
* no real API calls
* no actual agent implementation yet

For placeholder files, add concise TODOs explaining what will be built during the later labs.
Keep the repository clean and professional. Do not create hundreds of empty files or unnecessary abstractions.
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
"chore: initialize production-grade agent platform monorepo"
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

**Outcome:** produced the initial commit `chore: initialize production-grade
agent platform monorepo` — full directory skeleton, root hygiene/config
files, `.github/` workflows and metadata, `SKILL.md` placeholders, and
placeholder docs/tests, all passing lint, typecheck, tests, and pre-commit
locally.
