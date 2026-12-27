# CI

1. **GitHub Actions**, one entry workflow `.github/workflows/ci.yml` triggered by
   `pull_request` to `main`, `push` to `main`, `workflow_dispatch` and `workflow_call`
   (used by the release workflow).
2. **Single required gate**: a final job named `CI result` that runs with `always()`,
   needs every other job and fails on any required failure, cancellation or unexpected
   skip. Branch protection requires only this check. The other jobs that must run even if
   an earlier one fails use `!cancelled()`, never `always()`: with `always()` a superseded
   run does not stop, and the new one waits for it.
3. **Change detection** (`scripts/ci_policy.py`, standard library only): a closed
   allowlist of documentation-only paths may skip heavy jobs. Anything unknown,
   uncertain (missing SHA, shallow history, empty diff, Git error) or any workflow /
   dependency / toolchain change runs full validation. Manual, reusable and release
   runs always run full validation. The policy has its own unit tests run first.
   The script is **copied verbatim and versioned**: its header carries
   `# engineering-standards ci_policy vX.Y.Z`. The documentation allowlist and the plan that
   requires each job live in `.github/ci-policy.toml` (template:
   `templates/ci-policy.toml`), never in the script. `Workflow validation` runs
   `sha256sum --check --strict tools/ci-policy/SHA256SUMS` for the script and its tests.
   Any local edit fails CI; changes come only from a new version of the standard.
   On a **push to `main`** the jobs declared `heavy` (integration, packaging, additional
   platforms) are skipped: the pull request already ran them on the same content, because
   its branch was up to date. The jobs that measure coverage are never `heavy`, because that
   push sets the baseline. Where no ruleset enforces an up-to-date branch, the owner checks
   it before merging (policies/private-repositories.md).
4. **Mandatory jobs** (per active profile): format check, lint, type check, unit tests,
   integration tests where applicable, build/package, and `Workflow validation`
   (actionlint with a checksum-verified binary).
5. **Platforms**: the matrix covers every target OS the product supports. Linux results
   never stand in for Windows GUI/packaging evidence.
6. **Runners**: explicit versioned labels (`ubuntu-24.04`, `windows-2025`). No `*-latest`,
   also in release workflows. Reviewed quarterly.
7. **Actions** pinned by full commit SHA with a `# vX.Y.Z` comment; JavaScript actions
   must run on a supported Node runtime. Dependabot updates them.
8. **Hardening**: top-level `permissions: contents: read`; write permissions only on the
   job that needs them; `actions/checkout` with `persist-credentials: false`;
   `timeout-minutes` on every job; PR runs cancel superseded runs, push/dispatch never.
9. **Toolchains** installed from the versions pinned in the repository (see profiles),
   verified by checksum when downloaded outside a package manager.
10. **Coverage**: measured on every run and shown in the job summary, with no absolute
    threshold. Rule: **coverage must not decrease relative to `main`**. Each push to
    `main` uploads a `coverage-baseline` artifact (line and branch %); PR runs download
    the latest baseline and fail if line or branch coverage drops by more than 0.1
    percentage points. A missing baseline (first run) passes with a warning. A justified
    drop (e.g. deleting well-tested code) is accepted only when the owner adds the label
    `coverage:accepted-drop`, and the reason is stated in the PR.
11. **CI is a verification gate, not an edit-test loop**: validate locally first.
