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
| Applied version | none yet; adoption in progress since 2026-12-26, before other repositories |
| Deviations | pip → uv; no Dependabot; Ruff minimal and mypy non-strict; duplicated version source; release uses `windows-latest`, rebuilds/repackages after testing and uses a third-party publish action by tag; `persist-credentials` missing in some jobs; PR trigger on all branches; ruleset strict=false and allows merge/rebase; tests can contact YouTube and one is not deterministic (its Issue #11); Claude project instructions empty; no `SECURITY.md`. |
| Strengths to keep | `CI result` with the most complete change policy, OpenSpec validation with verified contract. |
