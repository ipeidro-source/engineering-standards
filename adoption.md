# Adoption

Applied version, justified exceptions and pending deviations per repository.
Baseline inventory: 2026-12-19, reviewed on 2026-12-29. The steps to adopt a version are in the notes
of its release.

## AI-Development-platform (private)

| Item | State |
|---|---|
| Applied version | **v1.7.0** since 2026-12-29; adoption completed on 2026-12-27 (its decision 0001). |
| Exception: language | Documentation, docstrings, Issues and PRs in Spanish until a tracked translation Issue is scheduled. Files must not mix languages. |
| Exception: branch protection | Accepted standard exception for private repositories (policies/private-repositories.md). |
| Release | No distributable product yet: the release workflow publishes only the tag and the notes (its decision 0002, `policies/releases.md`, point 6). |
| Exception: bootstrap | Keeps its own script, which also prepares Codex and the Docker images. |
| Exception: OpenSpec requirements | Headings have no `REQ-NNNN` codes. The platform will assign them (its contract D03). |
| Exception: terminal | `scripts/dev-env.sh` prepares each bash terminal instead of the PATH entry in `settings.json`. It checks the environment before each uv command and keeps the worktrees of several agents apart. Linux only, so it is not a candidate for the other repositories. |
| Exception: debugging | No `launch.json`: it is a CLI whose commands need arguments and a database. |
| Exception: roadmap agent | `docs/roadmap-agent.md` is a Spanish translation, adapted: a milestone can end without a release, and the check of the Git identity as one more merge condition. GitHub does not enforce the Pull Request or `CI result` here, so in the "Roadmap" mode a merge depends only on the agent. |
| Pending: cloud deployment | Its first Terraform code predates `policies/deployment.md`. To align before the first deployment. |
| Strengths to keep | Checksum-verified tools, `.python-version`, SHA-pinned Actions, MkDocs offline artifact, Git identity check. |

## media-track-forge (public)

| Item | State |
|---|---|
| Applied version | **v1.7.0** since 2026-12-29; adoption completed on 2026-12-26 (its ADR-057 and decision 0058). v0.1.2 is the last release started by a tag; the next one will be the first with "Run workflow" (its decision 0059). |
| Exception: decisions | ADR-001 to ADR-057 stay in one historical file; new ones follow the standard. |

## youtube-smart-downloader (public)

| Item | State |
|---|---|
| Applied version | **v1.7.0** since 2026-12-29; adoption completed on 2026-12-26 (its decision 0001). v0.5.0 is the first release published with "Run workflow". |
| Exception: distributed documents | `docs/PRIVACY.md`, `docs/THIRD_PARTY.md` and `docs/UNINSTALL.md` keep their names because they ship with the executable. |
| Exception: types | mypy allows subclassing the untyped CustomTkinter classes in the four GUI modules. |

## Candidates for shared files

`scripts/check_coverage.py` with its CI job, already in the three repositories;
`scripts/check_release.py` with its tests, also in the three, equal except for the path of the root
in the tests; `.vscode/`; the packaging scripts.
