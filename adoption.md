# Adoption

Applied version, justified exceptions and pending deviations per repository.
Baseline inventory: 2026-12-19, reviewed on 2026-12-29. The steps to adopt a version are in the notes
of its release.

## AI-Development-platform (private)

| Item | State |
|---|---|
| Applied version | **v1.7.0** since 2026-12-29, without the release part; adoption completed on 2026-12-27 (its decision 0001). |
| Exception: language | Documentation, docstrings, Issues and PRs in Spanish until a tracked translation Issue is scheduled. Files must not mix languages. |
| Exception: branch protection | Accepted standard exception for private repositories (policies/private-repositories.md). |
| Exception: release | No release workflow until there is a distributable product. |
| Exception: bootstrap | Keeps its own script, which also prepares Codex and the Docker images. |
| Exception: OpenSpec requirements | Headings have no `REQ-NNNN` codes. The platform will assign them (its contract D03). |
| Exception: terminal | `scripts/dev-env.sh` prepares each bash terminal instead of the PATH entry in `settings.json`. It checks the environment before each uv command and keeps the worktrees of several agents apart. Linux only, so it is not a candidate for the other repositories. |
| Exception: debugging | No `launch.json`: it is a CLI whose commands need arguments and a database. |
| Exception: roadmap agent | `docs/roadmap-agent.md` is a Spanish translation, adapted: no version change or release, and the check of the Git identity as one more merge condition. GitHub does not enforce the Pull Request or `CI result` here, so in the "Roadmap" mode a merge depends only on the agent. |
| Strengths to keep | Checksum-verified tools, `.python-version`, SHA-pinned Actions, MkDocs offline artifact, Git identity check. |

## media-track-forge (public)

| Item | State |
|---|---|
| Applied version | **v1.7.0** since 2026-12-29, except the release part; adoption completed on 2026-12-26 (its ADR-057 and decision 0058). v0.1.2 is the first release of the new process. |
| Exception: decisions | ADR-001 to ADR-057 stay in one historical file; new ones follow the standard. |
| Pending | The release part of v1.7.0: a tag pushed by the owner still starts the release workflow, which publishes two executables. |

## youtube-smart-downloader (public)

| Item | State |
|---|---|
| Applied version | **v1.7.0** since 2026-12-29, except part of the release; adoption completed on 2026-12-26 (its decision 0001). v0.3.1 is the first release of the new process. |
| Exception: distributed documents | `docs/PRIVACY.md`, `docs/THIRD_PARTY.md` and `docs/UNINSTALL.md` keep their names because they ship with the executable. |
| Exception: types | mypy allows subclassing the untyped CustomTkinter classes in the four GUI modules. |
| Pending | The rest of the release part of v1.7.0: v0.5.0 was already published with "Run workflow", but the workflow can still start from a pushed tag or run on an existing one, does not show the version, the commit and the changes in the job summary, and does not check at the end that the tag points to that commit. Its `docs/status.md` only mentions the tag. |

## Candidates for shared files

`scripts/check_coverage.py` with its CI job, already in the three repositories; `.vscode/`;
the packaging and release scripts.
