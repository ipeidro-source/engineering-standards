# 0001 — Decisions for v1.0

Status: accepted by the owner on 2026-12-19; released as v1.0.0.

Resolved (2026-12-19): SDD/OpenSpec mandatory; private repositories accept the
branch-protection exception; `ci_policy.py` copied verbatim with version header and
checksum; `.vscode/` versioned with onboarding tasks; Python version source is
`pyproject.toml` (read via `importlib.metadata`).

Coverage: measured with no absolute threshold and must not decrease relative to `main`.

Planned after v1.0: a Claude skill that turns a plain-language request into an OpenSpec
Change (proposal + delta specs) through guided questions.
