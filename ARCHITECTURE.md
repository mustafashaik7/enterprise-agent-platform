# Architecture

> **Status: placeholder.** This document will hold the system design once
> the corresponding lab/milestone is built out.
> TODO(lab: system-design): describe component boundaries between `apps/`,
> `platform/`, and `agents/`; request flow through the MCP gateway and
> workflow gateway; and link diagrams from `excalidraw/` and `docs/system-design/`.

## Intended shape (subject to change)

- `apps/mcp-gateway` — single ingress for MCP tool calls.
- `apps/workflow-gateway` — entry point for n8n-triggered / external workflows.
- `apps/single-agent-runtime` — runs one agent end-to-end (used for simple flows).
- `apps/multi-agent-orchestrator` — LangGraph/CrewAI-based orchestration across `agents/*`.
- `platform/*` — cross-cutting capabilities (memory, context, observability,
  guardrails, eval-harness, reliability, economics, improvement-loop) consumed
  by every app and agent, not owned by any one of them.

## Diagrams

Source diagrams live in [`excalidraw/`](excalidraw/); rendered/exported
versions and written design docs live in [`docs/system-design/`](docs/system-design/).
Both are currently empty placeholders.
