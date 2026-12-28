# Adoption

Applied version, justified exceptions and pending deviations per repository.
Baseline inventory: 2026-12-19, reviewed on 2026-12-27.

## AI-Development-platform (private)

| Item | State |
|---|---|
| Applied version | **v1.6.0**, complete since 2026-12-27 (its decision 0001). |
| Exception: language | Documentation, docstrings, Issues and PRs in Spanish until a tracked translation Issue is scheduled. Files must not mix languages. |
| Exception: branch protection | Accepted standard exception for private repositories (policies/private-repositories.md). |
| Exception: release | No release workflow until there is a distributable product. |
| Exception: bootstrap | Keeps its own script, which also prepares Codex and the Docker images. |
| Exception: OpenSpec requirements | Headings have no `REQ-NNNN` codes. The platform will assign them (its contract D03). |
| Exception: terminal | `scripts/dev-env.sh` prepares each bash terminal instead of the PATH entry in `settings.json`. It checks the environment before each uv command and keeps the worktrees of several agents apart. Linux only, so it is not a candidate for the other repositories. |
| Exception: debugging | No `launch.json`: it is a CLI whose commands need arguments and a database. |
| Pending | None. |
| Strengths to keep | Checksum-verified tools, `.python-version`, SHA-pinned Actions, MkDocs offline artifact, Git identity check. |

## media-track-forge (public)

| Item | State |
|---|---|
| Applied version | **v1.6.0** since 2026-12-27; adoption completed on 2026-12-26 (its ADR-057 and decision 0058). v0.1.2 is the first release of the new process. |
| Exception: decisions | ADR-001 to ADR-057 stay in one historical file; new ones follow the standard. |
| Pending | None. |

## youtube-smart-downloader (public)

| Item | State |
|---|---|
| Applied version | **v1.5.0** since 2026-12-27; adoption completed on 2026-12-26 (its decision 0001). v0.3.1 is the first release of the new process. |
| Exception: distributed documents | `docs/PRIVACY.md`, `docs/THIRD_PARTY.md` and `docs/UNINSTALL.md` keep their names because they ship with the executable. |
| Exception: types | mypy allows subclassing the untyped CustomTkinter classes in the four GUI modules. |
| Pending | v1.6.0: it already has the automated review, which was tested here first. Replace its reviewer and its `AGENTS.md` section with the common version. |

## How to adopt v1.7.0

Not started in any repository. In each one, in this order:

1. **Owner or agent**: create the labels `change:needed`, `change:proposed`, `change:approved` and
   `change:not-needed`.
2. **Pull Request of the standard**, merged by the owner:
   - Copy from the tag: `.github/ISSUE_TEMPLATE/`, `openspec/config.yaml`,
     `openspec/schemas/` and `tools/openspec/platform-contract.json` of `shared/`.
   - Update sections 3, 7, 8 and 9 of `AGENTS.md` and the roles and automated review of
     `docs/claude-project.md` from the templates, and the applied version.
   - Optional: add `docs/roadmap-agent.md` from its template. Merging it delegates the merges in
     that repository.
3. **Pull Request of the release**, only with a distributable product: change `release.yml` and its
   scripts as `policies/releases.md` says, and `docs/development.md`. The next release tests it.
4. **Agent, with the owner**: classify the open Issues with the `change:` labels.
5. Update this file.

| Repository | Particular points |
|---|---|
| AI-Development-platform | Without step 3: it has no release workflow. Texts in Spanish. As a private repository, GitHub does not enforce the Pull Request or `CI result`, so a delegated merge depends only on the agent. |
| media-track-forge | All the steps. |
| youtube-smart-downloader | All the steps, after the version in progress. It also has the pending item of v1.6.0, and `docs/roadmap-agent.md` replaces the exception of the pilot. |

## Candidates for shared files

`scripts/check_coverage.py` with its CI job, already in the three repositories; `.vscode/`;
the packaging and release scripts.
