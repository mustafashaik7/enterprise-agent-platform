# Architecture

> **Status: placeholder.** This document will hold the system design once
> the corresponding lab/milestone is built out.
> TODO(lab: system-design): validate component boundaries between `apps/`,
> `services/`, `platform/`, `agents/`, and `domain-packs/`; request flow through the MCP gateway and
> workflow gateway; and link diagrams from `excalidraw/` and `docs/system-design/`.

## Intended shape (subject to change)

- `apps/mcp-gateway` — single ingress for MCP tool calls.
- `apps/workflow-gateway` — entry point for n8n-triggered / external workflows.
- `apps/single-agent-runtime` — runs one agent end-to-end (used for simple flows).
- `apps/multi-agent-orchestrator` — LangGraph/CrewAI-based orchestration across `agents/*`.
- `services` — future background orchestration/evaluation workers. No service
  code exists on Day 0; the distributed runtime lab introduces it.
- `platform/*` — cross-cutting capabilities (memory, context, observability,
  guardrails, eval-harness, reliability, economics, improvement-loop) consumed
  by every app and agent, not owned by any one of them.
- `platform/semantic-layer`, `knowledge-graph`, `metadata`, `data-products`, and
  `eventing` — the AI-ready data foundation: shared meaning, relationship
  intelligence, machine-readable discovery/governance, reusable context assets,
  and freshness-aware knowledge movement. These remain technology-neutral
  placeholders until evidence from their scheduled labs justifies implementation.
- `platform/ai-infrastructure` — later capacity, accelerator, storage/networking,
  resilience, lifecycle, vendor-evaluation, and TCO artifacts. Day 0 contains
  documentation only and makes no deployment or procurement claim.
- `domain-packs/*` — domain-owned policies, Skills, contracts, synthetic data,
  workflows, and evals. Domain Packs configure the platform; they may not
  duplicate orchestration, tool governance, telemetry, reliability, or release
  controls.

The approved flagship is an Enterprise Case Resolution & Decisioning Platform.
The first three planned Domain Packs are insurance claims, prescription refill,
and payment dispute. A hospitality service-recovery pack is a role-aligned
semantic-reuse extension. These remain documentation-only placeholders until
their scheduled labs.

## Diagrams

Source diagrams live in [`excalidraw/`](excalidraw/); rendered/exported
versions and written design docs live in [`docs/system-design/`](docs/system-design/).
Both are currently empty placeholders.
