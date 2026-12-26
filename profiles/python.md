# Profile: Python

| Area | Standard |
|---|---|
| Environment / packages | **uv**, exact version and checksums in `tools/uv/`, used by bootstrap and CI; `[tool.uv] required-version` is a range that also admits the older uv that Dependabot runs; `python-preference = "only-managed"` |
| Interpreter | Exact development patch in `.python-version`; supported range in `requires-python` |
| Lock | `uv.lock` committed; CI and local use `uv sync --locked` / `uv run --locked` |
| Build backend | `uv_build` with a bounded range; `src/` layout |
| Dependency groups | `dev` (tools), `docs` (if any), product extras only for real runtime options |
| Format / lint | Ruff: `ruff format`, `ruff check` with `select = ["E", "F", "I", "UP", "B", "D1"]`, `ignore = ["D105", "D107"]` (magic methods and `__init__`, documented in the class), line length 100, Google docstring convention; tests exempt from `D1` |
| Types | **mypy `strict = true`** over `src`, `tests`, `scripts`; per-module overrides only for untyped third-party packages, with a comment |
| Tests | pytest with `--strict-config --strict-markers`; markers `integration`, `gui` as needed; `tests/unit`, `tests/integration` |
| Coverage | pytest-cov (line + branch), no absolute threshold; must not drop vs `main` (policies/ci.md) |
| Docstrings / API docs | Google style; MkDocs Material + mkdocstrings when a reference site is needed, built with `--strict`, published as CI artifact, never committed |
| Version source | `[project].version` in `pyproject.toml`; code reads it via `importlib.metadata` (PyInstaller builds must bundle the distribution metadata, e.g. `copy_metadata`; verified by the packaged smoke test) |
| Packaging (Windows apps) | PyInstaller in the `dev` group, run through `uv run`; CI tests the exact artifact it uploads |
| Bootstrap | `scripts/bootstrap.sh` (Linux x64 and WSL2) and `scripts/bootstrap.ps1` (Windows x64), copied from `shared-python/`: install the pinned uv in `.tools/uv` if missing, the pinned Python and the locked packages, and run lint, format and types. `tools/system-commands.txt` lists, one per line, the system commands to warn about if they are missing. A clone is for one system: use separate ones for Windows and WSL |
| Dependabot | ecosystem `uv` (+ `github-actions`) |

## Canonical commands

```bash
uv sync --locked
uv run ruff format --check .
uv run ruff check .
uv run mypy
uv run pytest
```

## CI matrix

Services: the pinned patch on the target OS. Desktop apps: every supported minor on the
target OS (e.g. Windows 3.11–3.13) plus one Linux job for portability checks.
