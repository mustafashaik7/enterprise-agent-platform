# Evaluation Strategy

> **Status: placeholder.** No eval harness exists yet.
> TODO(lab: eval-harness): define eval suites in [`evals/`](evals/) and
> [`platform/eval-harness/`](platform/eval-harness/), wire them into
> `.github/workflows/evals.yml`, and decide the split of responsibilities
> between:
>
> - **NVIDIA NeMo Evaluator** — model/response quality benchmarking
> - **NVIDIA NeMo Guardrails** — runtime policy/safety enforcement (see [`platform/guardrails/`](platform/guardrails/))
> - **OpenAI Evals** — cross-provider comparison harness
> - **LangSmith** / **Langfuse** — trace-based eval and dataset curation
>
> Also define: golden datasets location, pass/fail thresholds, how evals
> gate CI/release (`.github/workflows/release.yml`), and how results are
> reported (`docs/roi/`, `docs/defense-briefs/`).

## Current state

`tests/eval/` exists as a placeholder test category; no eval logic runs yet.
