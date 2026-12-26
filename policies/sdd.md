# Spec-Driven Development (OpenSpec)

Mandatory in every repository.

1. **OpenSpec** CLI at the version pinned in `tools/openspec/version` with
   `tools/openspec/SHA256SUMS`; standalone binary, telemetry disabled, never a global install.
   `scripts/install-openspec.sh` installs it in `.tools/openspec/<version>/openspec`
   (Linux x64, including WSL2). Always call it by that path.
2. **Schema** `platform-minimal` (copied from `shared/openspec/`; drift checked by blob hash
   in CI with `scripts/validate_openspec.py`):
   `proposal.md` + delta `specs/`; `design.md` and `tasks.md` optional.
3. `openspec/specs/` describes **current** behaviour; `openspec/changes/<id>/` describes
   proposed changes. Consolidation happens on the PR branch only after implementation
   and acceptance.
4. Every functional change (new or modified observable behaviour) starts with an
   OpenSpec Change. Pure refactors, CI, dependency and documentation PRs do not need one.
5. Requirements are observable and carry scenarios; `MODIFIED` includes the full
   replacement requirement.
6. CI job `OpenSpec` validates schema, specs (`--strict`) and active Changes whenever
   `openspec/` or functional code changes. Validation or archive never grants approval,
   DONE or merge.
7. Existing repositories without specs (brownfield) adopt it with a baseline Change that
   documents current behaviour, without functional changes.
