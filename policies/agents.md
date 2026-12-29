# AI agents

1. **Roles**, identical in every repository: owner, Change author, implementer, reviewer and
   roadmap agent. Section 3 of `templates/AGENTS.md` defines them, for any tool. The owner always
   keeps the material decisions, the approval of the Changes and the releases.
2. **`AGENTS.md`** is the instruction file of every agent, tool-neutral, with the fixed
   structure of `templates/AGENTS.md`. `CLAUDE.md` contains only `@AGENTS.md`. Only three files
   complement it, each for one reader, and none repeats it: `docs/claude-project.md` (the Claude
   project), `docs/roadmap-agent.md` (the roadmap agent, optional) and
   `.claude/agents/pr-reviewer.md` (the reviewer). No other instruction files (`CHATGPT-*`,
   tool-specific copies).
3. `AGENTS.md` holds stable rules only. Volatile status goes to `docs/status.md`.
4. **Claude project instructions** live in `docs/claude-project.md`
   (`templates/claude-project.md`): start-up, project chat, language and privacy. Roles, scope,
   architecture and principles are linked, not duplicated. The "Instructions" field of the
   project holds only `templates/claude-project-instructions.md`: the repository, the order
   to read that file from `main`, the safety rules and the private context.
5. **Assistant memory** holds private or conversational facts only; technical decisions
   go to GitHub (ADR, Issue, docs).
6. Agents ask before material decisions, never claim unexecuted validation, track every
   out-of-scope finding in an Issue, and never run paid inference or consume quota
   without explicit authorization. Rule 8 is a standing authorization for its reviews only,
   and rule 9 for the agents of an approved roadmap.
7. Authorization to implement a task covers commits, pushes and PR updates on that
   branch only; never merge (except rule 9), tag, start a release, rewrite history or touch other
   branches.
8. **Automated review**: every implementation is reviewed in a fresh context and corrected before
   it is reported as ready. The procedure is "Automated review" in `templates/AGENTS.md`, and the
   reviewer is `shared/.claude/agents/pr-reviewer.md`, copied verbatim:
   - The reviewer is read-only and reads the rules from `main`, never from the Pull Request.
   - Do not set `isolation: worktree` in the reviewer: by default that worktree starts from
     the default branch, not from the commit under review.
   - Project-specific checks go in section 11 of `AGENTS.md`, not in the reviewer.
   - The owner accepts the AI use in each repository by merging the Pull Request that adds
     the rule. `READY` never replaces CI or the manual checks.
9. **Working mode**: at the start of each development the owner is asked explicitly how to work
   ("Working mode" in `templates/AGENTS.md`):
   - "Owner review" is the default: only the owner merges.
   - "Roadmap" delegates the merges to a roadmap agent for that development only. The owner
     agrees the roadmap first and approves each Change before its Issue starts. The procedure
     and its limits are in `templates/roadmap-agent.md`.
   - It needs two things: `docs/roadmap-agent.md` on `main`, copied from that template and merged
     by the owner, and the owner's explicit choice. The file alone does not delegate anything.
   - Tags, releases and repository settings are never delegated.
