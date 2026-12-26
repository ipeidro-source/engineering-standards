# 0002 — Shared files in v1.1

Status: proposed on 2026-12-26; accepted when the owner merges it.

## Context

v1.0.0 required files that this repository did not contain: `ci_policy.py`, the OpenSpec
schema and the Issue forms. The existing `ci_policy.py` scripts also had the job names of
their project written in the code, so they could not be copied verbatim.

## Decision

- `shared/` holds the files copied verbatim and `templates/` the ones each project completes.
- `.github/ci-policy.toml` declares the documentation allowlist and, for each job, the plan
  that requires it (`always`, `openspec` or `full`). `CI result` fails if the jobs in the
  workflow and in that file differ.
- This repository is the origin of the `platform-minimal` schema and the OpenSpec scripts.
- Ruff ignores `D105` and `D107`.

## Consequences

- SemVer: MINOR. No repository has adopted v1.0.0 completely, and existing ones may adopt
  the shared files progressively.
- The bootstrap script, `.vscode/` and the coverage comparison have no shared version yet.
  They will come from the first repository that validates them, together with the Copier
  template (v1.2).
