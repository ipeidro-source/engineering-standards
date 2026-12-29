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
   proposed changes. Consolidation happens on the PR branch that completes the Change, by its
   implementer, when the acceptance criteria pass and before the automated review.
4. Every functional change (new or modified observable behaviour) starts with an
   OpenSpec Change. Pure refactors, CI, dependency and documentation PRs do not need one.
5. Requirements are observable and carry scenarios; `MODIFIED` includes the full
   replacement requirement.
6. CI job `OpenSpec` validates schema, specs (`--strict`) and active Changes whenever
   `openspec/` or functional code changes. Validation or archive never grants approval,
   DONE or merge.
7. Existing repositories without specs (brownfield) adopt it with a baseline Change that
   documents current behaviour, without functional changes.
8. **State of the Change**: each Issue has exactly one label: `change:needed`, `change:proposed`,
   `change:approved` or `change:not-needed`. An Issue without any of them is not classified yet.
9. **Preparation in advance**: a Change can be written, validated and approved without implementing
   it, so that the owner's approval does not stop the development later:
   - It goes in a draft Pull Request of Changes, alone or with others that do not overlap, so that
     CI validates it, the approval refers to a commit and the owner can approve several at once.
   - It is merged when the implementation starts, and only if it is still valid. `MODIFIED`
     replaces the whole requirement, so an old Change would undo what came later. This is also why
     the second of two Changes that overlap waits and is approved again.
   - Prepare only what is going to be implemented soon: Changes get old and overlap.

The meaning of the labels, the checks before the merge, the overlaps and the consolidation are in
section 8 of `templates/AGENTS.md`.
