# AGENTS.md — Engineering Standards

## 1. Purpose and scope
This repository holds the owner's versioned engineering policies, language profiles and
project templates. It contains documentation and templates only; no product code.

## 2. Sources of truth
- `README.md` — layout and lifecycle of the standard.
- `policies/`, `profiles/`, `templates/` — the standard itself.
- `docs/decisions/` — decisions per version. `adoption.md` — state of each repository.
- GitHub Issues — the only backlog.

## 3. Roles and workflow
The owner decides, approves, squash-merges and tags versions. Agents work on a dedicated
branch and worktree and open a PR. Review happens in a fresh context.

"Automated review" of `templates/AGENTS.md` also applies here, with the reviewer in
`shared/.claude/agents/pr-reviewer.md`. Only Pull Requests that change nothing but
`adoption.md` skip it. The checks to run are the ones in section 6.

## 4. Language
English for every artifact, except `templates/claude-project-instructions.md`, which is
written in Spanish because it is pasted into the owner's chat projects.

## 5. Changing the standard
- Every rule change states its SemVer impact (MAJOR / MINOR / PATCH) in the PR.
- Keep one authoritative location per rule; link instead of repeating.
- Never add a rule that a repository cannot verify or enforce without a justification.
- Update `adoption.md` when a change creates new deviations.

## 6. Validation
`python3 scripts/check_links.py`, the tests and checksums of `shared/`, the bootstrap scripts of `shared-python/`, the checks of `templates/terraform/`, and actionlint (see `.github/workflows/ci.yml`).
Report exactly which checks ran.

## 7. Git, PRs and CI
Conventional Commits PR titles. Never merge, tag, force-push or rewrite history.

## 8. Security and privacy
Never publish personal or employment details, device names, OS usernames, private paths,
private IPs or hostnames, account identifiers or credentials. Use neutral identifiers
(`DEV-01`, `DEV-02`); their mapping never appears in GitHub. AI attribution is generic: no
requester name and no links to chats, projects or sessions (`policies/security-privacy.md`).
