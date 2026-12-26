# Adoption

Applied version, justified exceptions and pending deviations per repository.
Baseline inventory: 2026-12-19, reviewed on 2026-12-26.

## AI-Development-platform (private)

| Item | State |
|---|---|
| Applied version | none yet |
| Exception: language | Spanish docs/docstrings until a tracked translation Issue is scheduled. New files must not mix languages. |
| Exception: branch protection | Accepted standard exception for private repositories (policies/private-repositories.md). |
| Exception: release | No release workflow until there is a distributable product. |
| Deviations | Pyright → mypy strict (drop pinned Node); no Dependabot; no `CI result` gate; no actionlint; docs layout (`docs/development/*`, `docs/project/*`) → common names; static version and placeholder description; Claude project instructions point to an attached file. |
| Strengths to keep | uv pinning, `.python-version`, SHA-pinned Actions, checksum-verified tools, bootstrap, `.gitattributes`, MkDocs offline artifact, Git identity check. |

## media-track-forge (public)

| Item | State |
|---|---|
| Applied version | none yet |
| Deviations | pip + requirements → uv + `uv.lock`; Actions by tag → SHA; ruleset allows merge/rebase → squash only; `__version__` dynamic → `pyproject` version; numbered docs `00..20` and chronological "PR-0x" sections → common layout; archived `CHATGPT-PROJECT-INSTRUCTIONS.md` removed; `CLAUDE.md` holds the instructions and `AGENTS.md` points to it → the reverse; Ruff lacks `D1`; labels; no `SECURITY.md`; Dependabot security updates disabled. |
| Strengths to keep | `CI result`, actionlint, release reusing tested artifacts with digest and provenance, Dependabot grouping. |
| SDD | OpenSpec mandatory: needs a brownfield baseline Change (no functional changes). |

## youtube-smart-downloader (public)

| Item | State |
|---|---|
| Applied version | **v1.1.0**, complete since 2026-12-26 (its decision 0001). |
| Exception: distributed documents | `docs/PRIVACY.md`, `docs/THIRD_PARTY.md` and `docs/UNINSTALL.md` keep their names because they ship with the executable. |
| Exception: types | mypy allows subclassing the untyped CustomTkinter classes in the four GUI modules. |
| Pending | The new release workflow has not published yet: v0.3.1 will be its first run. The instructions of its Claude project are empty. The common bootstrap of v1.2.0 is not applied yet. |
| Candidates for shared files | `scripts/check_coverage.py` with its CI job, `.vscode/` and the packaging and release scripts. |
