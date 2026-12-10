# One-command setup and tests. Picks uv (Python) and/or pnpm (Node) from the lockfiles present.
.PHONY: setup test

setup:
	@if [ -f pyproject.toml ]; then uv sync; fi
	@if [ -f package.json ]; then pnpm install; fi

test:
	@if [ -f uv.lock ]; then uv run pytest; fi
	@if [ -f pnpm-lock.yaml ]; then pnpm test; fi
