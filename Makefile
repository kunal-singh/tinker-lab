.PHONY: install upgrade lint format check run new-app new-package clean

install:
	uv sync --all-packages

upgrade:
	uv lock --upgrade && uv sync --all-packages

lint:
	uv run ruff check .
	uv run ruff format --check .

format:
	uv run ruff check --fix .
	uv run ruff format .

check: lint

run:
	@test -n "$(APP)" || (echo "Usage: make run APP=<app-name>" && exit 1)
	uv run --package $(APP) $(APP)

new-app:
	@test -n "$(NAME)" || (echo "Usage: make new-app NAME=<name>" && exit 1)
	uv init --package --build-backend hatch apps/$(NAME)

new-package:
	@test -n "$(NAME)" || (echo "Usage: make new-package NAME=<name>" && exit 1)
	uv init --lib --build-backend hatch packages/$(NAME)

clean:
	rm -r .venv .ruff_cache 2>/dev/null || true
