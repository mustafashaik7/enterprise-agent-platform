.PHONY: setup doctor lint format typecheck test security check precommit day0 clean

UV := uv

setup: ## Install dependencies and git hooks
	$(UV) sync --dev
	$(UV) run pre-commit install

doctor: ## Verify the Day-0 toolchain and required repository controls
	@command -v $(UV) >/dev/null || (echo "uv is required: https://docs.astral.sh/uv/" && exit 1)
	@$(UV) run python -c 'import sys; assert sys.version_info >= (3, 11), sys.version'
	@test -f .env.example
	@test -f .gitleaks.toml
	@test -f .pre-commit-config.yaml
	@test -f .github/workflows/ci.yml
	@test -f .github/workflows/security.yml
	@echo "Day-0 toolchain and repository controls are present."

lint: ## Static lint (ruff)
	$(UV) run ruff check .

format: ## Auto-format (ruff)
	$(UV) run ruff format .

typecheck: ## Typed baseline (mypy) — uses `files` from pyproject.toml
	$(UV) run mypy

test: ## Run test suite
	$(UV) run pytest

security: ## Local secret scan (see .github/workflows/security.yml for full CI scan)
	$(UV) run pre-commit run detect-private-key --all-files
	@echo "Full gitleaks scan runs in CI (security.yml) and via GitHub secret scanning."

precommit: ## Run all pre-commit hooks against the whole repo
	$(UV) run pre-commit run --all-files

check: lint typecheck test ## Everything CI checks, run locally

day0: doctor check precommit security ## Full local Day-0 readiness gate

clean: ## Remove caches and build artifacts
	rm -rf .venv .mypy_cache .ruff_cache .pytest_cache .coverage htmlcov dist build
	find . -type d -name "__pycache__" -exec rm -rf {} +
