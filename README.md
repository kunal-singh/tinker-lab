# tinker-lab

A monorepo for post-training open-weight models on [Tinker](https://tinker-docs.thinkingmachines.ai),
starting with Inkling 2 Mini. It is a [uv workspace](https://docs.astral.sh/uv/concepts/projects/workspaces/):
one root `pyproject.toml`, one `uv.lock`, one `.venv`, and every member built with hatchling.

```
apps/       runnable experiments, each with a console script (e.g. apps/first-session)
packages/   shared libraries the apps import (e.g. packages/core → lab_core)
```

## Setup

Requires [uv](https://docs.astral.sh/uv/) and a Tinker API key from https://tinker-console.thinkingmachines.ai.

```sh
make install                     # uv sync --all-packages → .venv with every member
export TINKER_API_KEY=...        # or put it in your shell profile
make run APP=first-session       # confirm the key works; lists models, spends no tokens
```

## Everyday commands

| Command | What it does |
|---|---|
| `make install` | Create `.venv` and install all apps and packages (editable) |
| `make run APP=<name>` | Run an app's console script |
| `make new-app NAME=<name>` | Scaffold `apps/<name>` (hatchling, auto-added to the workspace) |
| `make new-package NAME=<name>` | Scaffold `packages/<name>` |
| `make check` | Ruff lint and format check |
| `make format` | Auto-fix lint issues and format |
| `make upgrade` | Upgrade every locked dependency |

To make an app use a shared package, add it to the app's `dependencies` and point uv at the workspace:

```toml
[tool.uv.sources]
lab-core = { workspace = true }
```

Add a third-party dependency to one member with `uv add --package <member> <dep>`.

## Cost note

`lab_core.FREE_MODEL` is Tinker's free Inkling 2 Mini ID: training and sampling cost $0, but it is
rate-limited, capped at 64K context, and Tinker requires a positive prepaid balance. Cookbook
tutorials sometimes default to other (paid) models, so pass the free ID explicitly.
