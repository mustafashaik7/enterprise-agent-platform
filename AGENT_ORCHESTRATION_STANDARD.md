# Agent Orchestration Standard

> **Status: placeholder — no orchestration code exists yet.**

TODO(lab: multi-agent-orchestrator): define, once `apps/multi-agent-orchestrator/`
and `agents/*` have real implementations:

- Supervisor vs. peer-to-peer orchestration patterns and when to use each
- State/graph conventions for LangGraph (nodes, edges, checkpointing)
- CrewAI crew/role/task conventions, and when CrewAI is preferred over LangGraph
- Agent handoff contract (schemas in [`contracts/`](contracts/) / [`schemas/`](schemas/))
- Failure/retry/timeout policy (links to [`platform/reliability/`](platform/reliability/))
- How `agents/supervisor` coordinates `agents/{support,billing,policy,operations}`
