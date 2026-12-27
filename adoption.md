# Adoption

Applied version, justified exceptions and pending deviations per repository.
Baseline inventory: 2026-12-19, reviewed on 2026-12-27.

## AI-Development-platform (private)

| Item | State |
|---|---|
| Applied version | **v1.4.0**, complete since 2026-12-27 (its decision 0001). |
| Exception: language | Documentation, docstrings, Issues and PRs in Spanish until a tracked translation Issue is scheduled. Files must not mix languages. |
| Exception: branch protection | Accepted standard exception for private repositories (policies/private-repositories.md). |
| Exception: release | No release workflow until there is a distributable product. |
| Exception: bootstrap | Keeps its own script, which also prepares Codex and the Docker images. |
| Exception: OpenSpec requirements | Headings have no `REQ-NNNN` codes. The platform will assign them (its contract D03). |
| Exception: terminal | `scripts/dev-env.sh` prepares each bash terminal instead of the PATH entry in `settings.json`. It checks the environment before each uv command and keeps the worktrees of several agents apart. Linux only, so it is not a candidate for the other repositories. |
| Exception: debugging | No `launch.json`: it is a CLI whose commands need arguments and a database. |
| Pending (v1.5) | Only the new line of the `AGENTS.md` template. The product document and the usage guide already exist. |
| Strengths to keep | Checksum-verified tools, `.python-version`, SHA-pinned Actions, MkDocs offline artifact, Git identity check. |

## media-track-forge (public)

| Item | State |
|---|---|
| Applied version | **v1.4.0** since 2026-12-27; adoption completed on 2026-12-26 (its ADR-057). v0.1.2 is the first release of the new process. |
| Exception: distributed documents | `docs/PORTABLE-USAGE.md` is the usage guide and keeps its name because it ships with the executable. |
| Exception: decisions | ADR-001 to ADR-057 stay in one historical file; new ones follow the standard. |
| Pending (v1.5) | Only the new line of the `AGENTS.md` template. The product document and the usage guide already exist. |

## youtube-smart-downloader (public)

| Item | State |
|---|---|
| Applied version | **v1.4.0** since 2026-12-27; adoption completed on 2026-12-26 (its decision 0001). v0.3.1 is the first release of the new process. |
| Exception: distributed documents | `docs/PRIVACY.md`, `docs/THIRD_PARTY.md` and `docs/UNINSTALL.md` keep their names because they ship with the executable. |
| Exception: types | mypy allows subclassing the untyped CustomTkinter classes in the four GUI modules. |
| Pending (v1.5) | Only the new line of the `AGENTS.md` template. The product document and the usage guide already exist. |

## Candidates for shared files

`scripts/check_coverage.py` with its CI job, already in the three repositories; `.vscode/`;
the packaging and release scripts.
