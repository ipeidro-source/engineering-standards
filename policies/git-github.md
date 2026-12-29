# Git and GitHub

1. **GitHub is the single source of truth**: code, documentation, decisions (ADR),
   specifications and backlog (Issues). No authoritative information in chat
   attachments, external documents or assistant memory.
2. **Default branch** `main`. All work on topic branches `<type>/<short-description>`
   (`feat/`, `fix/`, `docs/`, `ci/`, `chore/`, `refactor/`, `test/`). One branch and
   one worktree per line of work; never two agents in the same working tree, except the
   read-only reviewer while the implementer waits (policies/agents.md). A Pull Request has one
   Issue, or two or three small and related ones if the owner approves the group: "Grouping" in
   section 7 of `templates/AGENTS.md`.
3. **Merge**: squash only, performed manually by a human. No auto-merge, no merge
   queue, no bot merges (Dependabot included). Agents never merge, tag or publish. The only
   exception is the merge by a roadmap agent, in a development for which the owner chose that
   mode (policies/agents.md, rule 9).
4. **PR title** follows Conventional Commits (`type(scope): summary`), because it
   becomes the squash commit. PR body uses the repository PR template.
5. **Ruleset `Protect main`** (identical in every repository):
   - require a pull request; block force-push and deletion;
   - required status check: `CI result` (GitHub Actions), strict (branch up to date);
   - allowed merge method: squash.
6. **Repository settings**: auto-merge off; delete head branch on merge on; wiki off;
   squash commit message = PR title and description.
7. **Labels** (identical set): `type:bug`, `type:feature`, `type:tech-debt`,
   `type:docs`, `type:ci`, `type:dependencies`, `type:security`, `priority:P0`..`P3`,
   `status:blocked`, `change:needed`, `change:proposed`, `change:approved`,
   `change:not-needed` (policies/sdd.md, rule 8), `coverage:accepted-drop` (owner only). Dependabot PRs use `type:dependencies`.
8. **Issues** are the only backlog. Issue templates: bug, feature, tech debt.
9. **History** is never rewritten on shared branches; no force-push to `main`.
