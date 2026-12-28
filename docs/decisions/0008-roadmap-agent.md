# 0008 — Roadmap agent

Status: **draft, in evaluation since 2026-12-28**. It is accepted only if the owner merges it
after the pilot. Until then the rule in force does not change: only a human merges.

## Context

With the automated review (0007), the owner still chooses each task, starts it and merges it.
The owner wants to agree a roadmap once and let an agent carry it out, with regular reports.
This moves the owner's control from each Pull Request to the roadmap, the specifications and the
release.

The pilot runs only in youtube-smart-downloader, with an exception for that
repository only. This text records the starting point, to be corrected with what the pilot shows.

## Decided by the owner

- The roadmap is agreed before any development.
- A roadmap Issue with the progress and a milestone for the next version. No kanban for now.
- The agent has the Issues implemented in order, with review in a separate context and at most
  three attempts, merges the Pull Requests and asks when something is not clear.
- In the pilot, merges are delegated from the first day.
- A high-level report at least daily, and regular notices of progress and quota.

## Proposed, to validate in the pilot

- The sections of the roadmap Issue. It is not a file because each change of state would need a
  Pull Request.
- Only Issues in the milestone, and the owner's approval for what enters in mid-version.
- One Issue at a time and at most two per day at the beginning.
- The merge conditions, stricter than the automated review: `READY` on the exact head commit, also
  for documentation.
- What stays reserved to the owner. It includes the files that define the checks: an agent that
  could change them could also approve itself.
- The stops after the first three merges and before each release.
- Notices every three hours during the day, only with changes, and a report every evening.
- In public repositories, only Issues chosen by the owner, and approvals only in the conversation.
- Everything else in the template that is not in the previous list, such as the pause, the reverts
  and the locked roadmap Issue.

## Proposal for the standard

- An optional mode, not a requirement: a repository activates it by adding
  `docs/roadmap-agent.md`, from `templates/roadmap-agent.md`, in a Pull Request that the owner
  merges. Deleting the file ends the delegation.
- `policies/agents.md` (rule 9), `policies/git-github.md`, `policies/private-repositories.md`,
  `templates/AGENTS.md` and `templates/claude-project.md` admit that single exception to the human merge.

## Known limits

- The author and the reviewer are the same model. A separate context helps, but it is not
  equivalent to a human review.
- CI does not prove that the product works on a real device or with external services.
- The conditions are instructions, not a gate: GitHub enforces the Pull Request and `CI result`,
  but not the review, the reserved files or the limits. The comment before each merge makes an
  omission visible afterwards.
- Cloud sessions cannot access GitHub Projects (error 403), so a board cannot be the source of the
  state.
- No tool was found that shows an agent the consumption of the subscription.

## Before merging this

1. The pilot has completed at least one version, from the roadmap to the release.
2. Review with the owner: blocking failures found after a merge, reverts, how often the agent had
   to ask, Issues that reached three reviews, use of quota and usefulness of the reports.
3. Correct the template with the result, move the proposals that worked to "Decided" and remove
   the others.
4. Assign the version, record the state in `adoption.md` and update the README.

## Consequences

- SemVer: MINOR. It is optional and does not make any repository non-compliant.
- The number of this decision and the version depend on what is merged before.
