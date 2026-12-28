# AI agents

1. **Roles** (identical in every repository):
   - Owner: material decisions (scope, domain, architecture, technology), approval,
     squash merge (delegable only with rule 9) and releases.
   - Claude (chat project): product-owner assistant, architect and reviewer.
   - Claude Code: implementation, tests and PR on its own branch and worktree.
   - Review runs in a fresh context, never in the context that implemented the change
     (rule 8).
2. **`AGENTS.md`** is the single repository-level instruction file, tool-neutral, with
   the fixed structure of `templates/AGENTS.md`. `CLAUDE.md` contains only `@AGENTS.md`.
   No other instruction files (`CHATGPT-*`, tool-specific copies).
3. `AGENTS.md` holds stable rules only. Volatile status goes to `docs/status.md`.
4. **Chat project instructions** live in `docs/claude-project.md`
   (`templates/claude-project.md`): roles, start-up, language and privacy. Scope,
   architecture and principles are linked, not duplicated. The "Instructions" field of the
   project holds only `templates/claude-project-instructions.md`: the repository, the order
   to read that file from `main`, the safety rules and the private context.
5. **Assistant memory** holds private or conversational facts only; technical decisions
   go to GitHub (ADR, Issue, docs).
6. Agents ask before material decisions, never claim unexecuted validation, track every
   out-of-scope finding in an Issue, and never run paid inference or consume quota
   without explicit authorization. Rule 8 is a standing authorization for its reviews only,
   and rule 9 for the agents that specify, implement and review the Issues of an
   approved roadmap.
7. Authorization to implement a task covers commits, pushes and PR updates on that
   branch only; never merge (except rule 9), tag, start a release, rewrite history or touch other
   branches.
8. **Automated review**: every implementation is reviewed and corrected before the owner
   receives the Pull Request. The procedure is "Automated review" in `templates/AGENTS.md`,
   and the reviewer is `shared/.claude/agents/pr-reviewer.md`, copied verbatim:
   - With a green CI, a reviewer with a fresh context answers `READY` or `CHANGES REQUIRED`:
     a subagent in Claude Code, a separate thread in a chat project. It is read-only and
     reads the rules from `main`, never from the Pull Request.
   - The findings go directly to the implementer. The limit is three reviews; if blocking
     findings remain, the owner decides. A change that the owner asks for after `READY`
     starts a new cycle.
   - Documentation-only Pull Requests are exempt, except changes to `AGENTS.md`, `CLAUDE.md`
     or `docs/claude-project.md`.
   - Do not set `isolation: worktree` in the reviewer: by default that worktree starts from
     the default branch, not from the commit under review.
   - Project-specific checks go in section 11 of `AGENTS.md`, not in the reviewer.
   - The owner accepts the AI use in each repository by merging the Pull Request that adds
     the rule. `READY` never replaces CI, manual checks or the owner's approval.
9. **Roadmap agent** (optional): an agent agrees a roadmap with the owner, has its Issues
   implemented in order and merges their Pull Requests. The procedure, the merge conditions
   and what stays reserved to the owner are in `templates/roadmap-agent.md`:
   - A repository activates it with `docs/roadmap-agent.md`, copied from that template and
     merged by the owner. Without that file on `main`, only a human merges.
   - Only the roadmap agent merges, never the implementer or the reviewer.
   - Tags, releases and repository settings are never delegated.
