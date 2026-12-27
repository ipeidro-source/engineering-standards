# 0004 — Light validation on pushes to main in v1.3

Status: proposed on 2026-12-27; accepted when the owner merges it.

## Context

A push to `main` repeated the full validation that its pull request had just passed. If the
branch was up to date, the squash commit has the same content, so the repetition takes time
and, in private repositories, Actions minutes, but finds almost nothing.

## Decision

- `ci_policy.py` has a new plan, `heavy`: jobs required on full validation, except on pushes
  to a branch. Pull requests, manual runs, reusable runs and releases still run them.
- Any doubt about the changes still requires every job, also on a push.
- Jobs that measure coverage stay in `full`, because the push to `main` sets the baseline.
- Only `CI result` uses `always()`. The jobs that depend on the plan use `!cancelled()`,
  so that a superseded run stops at once.
- The Copier template moves to v1.4.

## Consequences

- SemVer: MINOR. A repository changes nothing until it copies the new version. Then its
  `changes` job must also declare the `heavy` output.
- If a branch is merged without the latest `main`, a conflict in behaviour between two pull
  requests appears in the next pull request or manual run, not in the push. The ruleset
  prevents this in public repositories. In private ones on GitHub Free, the owner does.
