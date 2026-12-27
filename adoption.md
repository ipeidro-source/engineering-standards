# Adoption

Applied version, justified exceptions and pending deviations per repository.
Baseline inventory: 2026-12-19, reviewed on 2026-12-27.

## AI-Development-platform (private)

| Item | State |
|---|---|
| Applied version | none yet; adoption in progress since 2026-12-27 (its decision 0001), directly to v1.3.0. |
| Exception: language | Documentation, docstrings, Issues and PRs in Spanish until a tracked translation Issue is scheduled. Files must not mix languages. |
| Exception: branch protection | Accepted standard exception for private repositories (policies/private-repositories.md). |
| Exception: release | No release workflow until there is a distributable product. |
| Exception: bootstrap | Keeps its own script, which also prepares Codex and the Docker images. |
| Done | Agent instructions, PR and Issue templates, labels. |
| Pending | Common CI with `CI result`; Dependabot and the uv pin in `tools/uv/`; Pyright → mypy strict (drops the pinned Node); coverage and package metadata; common document and script names; OpenSpec baseline; Claude project instructions. |
| Strengths to keep | Checksum-verified tools, `.python-version`, SHA-pinned Actions, MkDocs offline artifact, Git identity check. |

## media-track-forge (public)

| Item | State |
|---|---|
| Applied version | **v1.2.0**, complete since 2026-12-26 (its ADR-057). v0.1.2 is the first release of the new process. |
| Exception: distributed documents | `docs/PORTABLE-USAGE.md` keeps its name because it ships with the executable. |
| Exception: decisions | ADR-001 to ADR-057 stay in one historical file; new ones follow the standard. |
| Pending | v1.3.0: skip the heavy CI jobs on pushes to `main`. |

## youtube-smart-downloader (public)

| Item | State |
|---|---|
| Applied version | **v1.2.0**, complete since 2026-12-26 (its decision 0001). v0.3.1 is the first release of the new process. |
| Exception: distributed documents | `docs/PRIVACY.md`, `docs/THIRD_PARTY.md` and `docs/UNINSTALL.md` keep their names because they ship with the executable. |
| Exception: types | mypy allows subclassing the untyped CustomTkinter classes in the four GUI modules. |
| Pending | v1.3.0: skip the heavy CI jobs on pushes to `main`. Confirm that its Claude project has the common instructions. |

## Candidates for shared files

`scripts/check_coverage.py` with its CI job, already in both public repositories; `.vscode/`;
the packaging and release scripts.
