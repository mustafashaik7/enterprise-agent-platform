# syntax=docker/dockerfile:1
# Day-0 base image: installs the workspace's Python toolchain via uv.
# TODO(later labs): add per-app entrypoints (apps/single-agent-runtime,
# apps/multi-agent-orchestrator, apps/workflow-gateway, apps/mcp-gateway)
# once those services exist, likely as separate build stages / images.

FROM python:3.11-slim AS base

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /usr/local/bin/

WORKDIR /workspace

COPY pyproject.toml ./
RUN uv sync --no-install-project

COPY . .

# No default runtime entrypoint yet — this image is a build/dev base only.
CMD ["python", "--version"]
