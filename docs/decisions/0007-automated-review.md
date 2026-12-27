# 0007 — Automated review of Pull Requests in v1.6

Status: proposed on 2026-12-27; accepted when the owner merges it.

## Context

The standard required a review in a fresh context, but not who starts it, what it checks or
when it ends. The owner had to ask for it and carry the findings to the implementer.
youtube-smart-downloader tested an automated cycle on 2026-12-27: it found blocking failures
in three Pull Requests, corrected before the merge.

## Decision

- Adopt that cycle for every repository (rule 8 of `policies/agents.md`).
- The reviewer is a shared file, copied verbatim. What is specific to a project stays in
  section 11 of its `AGENTS.md`.
- The review starts with a green CI, in Claude Code too. The first version only required the
  local validation there.
- The reviewer works in the tree of the implementer, who waits, or in its own clone. An
  isolated worktree of Claude Code starts from the default branch, so it is not used.

## Consequences

- SemVer: MINOR. Repositories add it progressively.
- Each review consumes AI quota: at most three per cycle.
- It is an instruction, not a gate: an agent can skip it, and `Bash` lets the reviewer write.
  The record in the Pull Request makes an omission visible, and the owner still approves.
- Claude Code loads the reviewer and `AGENTS.md` from the working tree. A Pull Request that
  changes them could influence its own review, so the reviewer reads both from `main` and the
  owner checks those Pull Requests with more care.
- The cycle is tested between threads of a chat project. The subagent in VS Code is not.
