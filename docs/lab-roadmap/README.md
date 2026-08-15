# Incremental lab roadmap

The repository starts intentionally small. Each day adds only the dependencies,
code, tests, evals, and operational evidence needed for that day's hypothesis.

| Day | Increment |
| --- | --- |
| [0](../daily-learning/day-00.md) | Production-shaped repository skeleton, engineering hygiene, and readiness gate |
| 1 | Typed harness, semantic vocabulary/contracts, budgets, and baselines |
| 2 | Ontology, metadata, Context Data Products, Skills, provenance, compaction, and memory boundaries |
| 3 | LangGraph/n8n/hybrid workflow plus event-driven freshness controls |
| 4 | Agent-discoverable metadata, governed MCP tools/APIs, identity, authorization, and attacks |
| 5 | Single-agent/supervisor/CrewAI plus knowledge-graph-versus-flat-retrieval comparison |
| 6 | OpenTelemetry and AI Data Product lineage/freshness/quality observability |
| 7 | Golden datasets, trajectory and data-fitness evals, judge calibration, and guardrails |
| 8 | Queues, workers, real-time knowledge movement, multitenancy, and chaos recovery |
| 9 | Full AI Data economics, multi-year roadmap, ROI, release gates, and Agentic SDLC |
| 10 | Three-pack capstone, hospitality semantic-reuse extension, and executive decision |

## Enterprise role evidence

The same daily build also produces title-aligned enterprise evidence: principal
engineering decisions, an Agent Factory product/control-plane roadmap,
AI-native SDLC experiments, forward-deployed adoption and train-the-trainer
assets, responsible-AI certification, an AI infrastructure capacity and vendor
model, an executive thought-leadership brief, and a partnership
commercialization case. See [`../role-alignment/README.md`](../role-alignment/README.md).

Before starting Day 1:

```bash
make setup
make day0
```

No external service or model credential is required for Day 0. Copy
`.env.example` to the ignored `.env` only when a later lab explicitly requires
a local credential. Regulated labs use synthetic data only.
