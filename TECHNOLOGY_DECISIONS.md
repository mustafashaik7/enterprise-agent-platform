# Technology Decisions

This file is an index into [`adr/`](adr/) (Architecture Decision Records).
Each real decision gets its own numbered ADR using the template at
[`adr/0000-template.md`](adr/0000-template.md); this file just summarizes
the target stack chosen before Day 0 so later ADRs have context.

| Area | Chosen technology | ADR |
| --- | --- | --- |
| Model provider | Claude / Anthropic (Claude Code, Cowork) | TODO |
| Multi-agent orchestration | LangGraph, LangChain, CrewAI | TODO |
| Tool interoperability | Model Context Protocol (MCP) | TODO |
| Workflow automation | n8n | TODO |
| Tracing / eval (LLM-native) | LangSmith, Langfuse | TODO |
| Observability (infra-level) | OpenTelemetry | TODO |
| Evaluation & guardrails | NVIDIA NeMo Evaluator/Guardrails, OpenAI Evals | TODO |
| Skills / context patterns | Hugging Face Skills/Context | TODO |
| Python packaging | `uv` + `pyproject.toml` | this repo, Day 0 |
| Lint/format | `ruff` | this repo, Day 0 |
| Typing | `mypy` (strict) | this repo, Day 0 |
| Testing | `pytest` | this repo, Day 0 |

TODO(ongoing): file an ADR before adopting/replacing any technology above
once real implementation work begins.
