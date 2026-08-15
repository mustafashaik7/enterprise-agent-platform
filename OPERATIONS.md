# Operations

> **Status: placeholder.** No deployed service exists yet.
> TODO(lab: reliability/observability): define on-call model, SLOs
> ([`docs/slo/`](docs/slo/)), incident response referencing
> [`runbooks/`](runbooks/), and the observability stack in
> [`platform/observability/`](platform/observability/) and
> [`telemetry/`](telemetry/) (OpenTelemetry → LangSmith/Langfuse).

## Runbooks

See [`runbooks/`](runbooks/) for the runbook template. Real runbooks get
added per-service as `apps/*` become deployable.

## Reliability

[`platform/reliability/`](platform/reliability/) will own retry policy,
circuit breaking, and degradation strategy once orchestration exists.

## Cost / economics

[`platform/economics/`](platform/economics/) will track token-cost
attribution and budget guardrails once agents make real model calls.
