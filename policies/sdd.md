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
8. **State of the Change in each Issue**, with exactly one label:

   | Label | Meaning |
   |---|---|
   | `change:needed` | Discovered: it needs a Change that is not written yet. |
   | `change:proposed` | The Change is written and waits for the owner's approval. |
   | `change:approved` | The owner approved the Change. When the owner starts the Issue or accepts it in a roadmap, no other approval is needed. |
   | `change:not-needed` | Rule 4 does not require a Change. |

   An Issue without any of them is not classified yet.
9. **Preparation in advance**: when the owner asks for it, a Change can be written, validated
   and approved at any time, without implementing it:
   - It lives in its own draft Pull Request, linked from the Issue and with nothing else in it.
     It is not pasted in the Issue, so CI validates it and the approval refers to a commit.
   - The approval is for the content of `openspec/changes/<id>/` at one commit. Its SHA is
     recorded in the Pull Request. The label informs, but it does not prove the approval.
   - It is merged when the implementation starts, not before.
   - Before that merge: update the branch with `main`, require a green CI, and check that
     `git diff <approved SHA> HEAD -- openspec/changes/<id>` is empty and that `main` has not
     changed, since the approval, any requirement that the Change modifies, removes or renames.
     `MODIFIED` replaces the whole requirement, so an old one would undo what came later.
   - **Overlap**: two Changes overlap if their deltas have the same requirement of the same
     capability, new or existing. Compare all the approved Changes that are not consolidated yet,
     in `main` or in a draft Pull Request, when a roadmap is agreed and again when each Issue
     starts. If two overlap, the owner sets their order. The first one is not affected. The second
     one waits until the first is consolidated in `openspec/specs/`.
   - If `main` changed one of those requirements, or a failed check requires to change the
     content, the Issue goes back to `change:proposed`. The owner approves it again at a new
     commit, even if the content stays the same. This always happens to the second of two that
     overlap.
   - Prepare only what is going to be implemented soon: Changes get old and overlap.
