.DEFAULT_GOAL := help

.PHONY: help start watch lint format

help: ## Show available commands
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*##/ { printf "\033[36m%-15s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

start: ## Start Marimo editor
	uv run marimo edit

watch: ## Watch notebook and export markdown (NOTEBOOK=path/to/notebook)
	@if [ -z "$(NOTEBOOK)" ]; then \
		echo "Usage: make watch NOTEBOOK=path/to/notebook"; \
		echo ""; \
		echo "Examples:"; \
		echo "  make watch NOTEBOOK=notebook"; \
		echo "  make watch NOTEBOOK=00_basic-rag/notebook"; \
		exit 1; \
	fi
	uv run marimo export md "$(NOTEBOOK).py" \
		-o "$(NOTEBOOK).md" \
		--watch

lint: ## Run Ruff linter
	uv run ruff check .

format: ## Format code
	uv run ruff format .
