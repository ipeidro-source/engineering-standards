# AGENTS.md — <Project name>

<!-- BEGIN engineering-standards vX.Y.Z — generated, do not edit by hand -->

## 1. Purpose and scope
<One paragraph: what the product is and what is explicitly out of scope. Link docs/architecture.md.>

## 2. Sources of truth
GitHub is the single source of truth. Read selectively, only what the task needs:
- `docs/status.md` — current state and next step (read first).
- `docs/architecture.md`, `docs/decisions/` — structure and approved decisions.
- `docs/development.md` — environment, canonical validation commands, CI, release.
- GitHub Issues — the only backlog, including technical debt.
Inspect actual code, configuration and tests. Report contradictions; do not silently redefine.

## 3. Roles and workflow
- The owner makes material decisions (scope, domain, architecture, technology), approves, squash-merges, tags and releases.
- Implementing agents work on a dedicated branch and Git worktree per line of work; never two agents in one tree.
- Review happens in a fresh context, not in the implementer's session.
- Ask before material decisions; make routine choices autonomously and state assumptions.

## 4. Language
English for every repository artifact. Conversation with the owner may be in Spanish.

## 5. Code policy
Typed (strict checker), classic and efficient, standard library first, no speculative abstractions, public API documented, automated environment setup. Details: engineering-standards `policies/code.md` and the active profiles, summarised in `docs/development.md`.

## 6. Validation
Run the canonical commands in `docs/development.md` locally before pushing. CI is a verification gate, not an edit-test loop. Report exactly which checks ran; never claim unexecuted validation.

## 7. Git, PRs and CI
Conventional Commits PR titles (they become the squash commit). One cohesive commit or a few logical ones. Fill the PR template: goal, linked Issues, changes, validation, risks. Inspect the final CI run of the head commit. Never merge, tag, release, force-push, rewrite history or touch other branches.

## 8. Technical debt and Issues
Every finding is fixed and validated, or recorded in an Issue (impact, priority P0–P3, acceptance criteria, source link), or explicitly discarded with a reason. Search before creating. An Issue is not authorization to implement.

## 9. Dependencies and releases
New dependencies need justification. No unrequested upgrades; Dependabot PRs follow normal review. Releases only from owner-created tags; published artifacts are the ones CI tested.

## 10. Security and privacy
<Common privacy block, identical in every repository.>

<!-- END engineering-standards -->

## 11. Project-specific rules
<Domain boundaries, approved owner decisions, product constraints. Stable rules only; no status, no commit SHAs, no run ids.>
