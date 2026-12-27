# AI agents

1. **Roles** (identical in every repository):
   - Owner: material decisions (scope, domain, architecture, technology), approval,
     squash merge, tags and releases.
   - Claude (chat project): product-owner assistant, architect and reviewer.
   - Claude Code: implementation, tests and PR on its own branch and worktree.
   - Review runs in a fresh context (e.g. `/code-review`), never in the implementer's
     session.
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
   without explicit authorization.
7. Authorization to implement a task covers commits, pushes and PR updates on that
   branch only; never merge, tag, release, rewrite history or touch other branches.
