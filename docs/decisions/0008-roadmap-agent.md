# 0008 — Roadmap agent and state of the Changes

Status: **draft, in evaluation since 2026-12-28**. It is accepted only if the owner merges it
after the pilot. Until then the rule in force does not change: only a human merges.

## Context

With the automated review (0007), the owner still chooses each task, starts it and merges it.
The owner wants to agree a roadmap once and let an agent carry it out, with regular reports.
This moves the owner's control from each Pull Request to the roadmap, the specifications and the
release.

The pilot runs only in youtube-smart-downloader, with an exception for that repository only. This
text records the starting point, to be corrected with what the pilot shows.

## Decided by the owner

- The roadmap is agreed before any development.
- A roadmap Issue with the progress and a milestone for the next version. No kanban for now.
- The agent has the Issues implemented in order, with review in a separate context and at most
  three attempts, merges the Pull Requests and asks when something is not clear.
- In the pilot, merges are delegated from the first day.
- Notices when an Issue is closed, when something is blocked and when the roadmap ends, with the
  progress and the quota. A daily report only if the development lasts more than one day.
- The owner approves each OpenSpec Change before its implementation, and merges its Pull Request
  or asks the roadmap agent to do it.
- The Issues show if they are only discovered or already have a proposed Change. A Change can be
  prepared and approved at any time without implementing it. When its Issue enters a roadmap, the
  Change is merged and the development starts without another approval, except if the Change has
  a validation problem.
- No daily limit of Issues. If one needs a manual check, another independent one can go first.
  If there is none, the work stops until the owner validates.
- The release is always manual.
- The conversation of the roadmap agent is the channel to follow the handoffs between agents, ask
  and change priorities. The handoffs are not logged in GitHub, where they would be public.
- The titles of the conversations start with the role.

## Proposed, to validate in the pilot

- The sections of the roadmap Issue. It is not a file because each change of state would need a
  Pull Request.
- Only Issues in the milestone, and the owner's approval for what enters in mid-version.
- One Issue at a time.
- The exact format of the titles, and `SPEC` as a separate role.
- The four `change:` labels. "Proposed" and "approved" are separate because only the second one
  allows to start without asking.
- The Change in its own draft Pull Request, the approval of one commit, its confirmation when the
  owner accepts the roadmap, and the checks before the merge.
- The use from Claude Code in a local clone, not tested yet.
- The merge conditions, stricter than the automated review: `READY` on the exact head commit, also
  for documentation.
- What stays reserved to the owner. It includes the files that define the checks: an agent that
  could change them could also approve itself.
- In public repositories, only Issues chosen by the owner, and approvals only in the conversation.
- Everything else in the template that is not in the previous list, such as the pause, the reverts
  and the locked roadmap Issue.

## Proposal for the standard

- An optional mode, not a requirement: a repository activates it by adding
  `docs/roadmap-agent.md`, from `templates/roadmap-agent.md`, in a Pull Request that the owner
  merges. Deleting the file ends the delegation.
- The state of the Changes (rules 8 and 9 of `policies/sdd.md`) is for every repository, with or
  without a roadmap agent. Without it, the owner merges the Changes.
- `policies/agents.md` (rule 9), `policies/git-github.md`, `policies/private-repositories.md`,
  `templates/AGENTS.md` and `templates/claude-project.md` admit that single exception to the
  human merge.

## Known limits

- The author and the reviewer are the same model. A separate context helps, but it is not
  equivalent to a human review.
- CI does not prove that the product works on a real device or with external services.
- The conditions are instructions, not a gate: GitHub enforces the Pull Request and `CI result`,
  but not the review, the reserved files or the limits. The comment before each merge makes an
  omission visible afterwards.
- Cloud sessions cannot access GitHub Projects (error 403), so a board cannot be the source of the
  state.
- The handoffs that the owner sees are written by the agents: they are a summary, not a recording,
  and an agent can forget one. For this reason the roadmap agent checks the Pull Requests and CI
  before it answers.
- If the roadmap agent is in the middle of a task, it can take time to answer.
- No tool was found that shows an agent the consumption of the subscription.

## Alternatives not chosen

- A log of the handoffs in the roadmap Issue: it would be public.
- The main chat of the project: it would mix the handoffs with the rest.
- A separate conversation only to follow the work: one more agent that uses quota, answers second
  hand and cannot change priorities.
- Telegram: possible later, if the channel is what fails. It would not be used to orchestrate.

## Before merging this

1. The pilot has completed at least one version, from the roadmap to the release.
2. Review with the owner: blocking failures found after a merge, reverts, how often the agent had
   to ask, Issues that reached three reviews, use of quota, handoffs that were not notified
   and usefulness of the reports.
3. Correct the template with the result, move the proposals that worked to "Decided" and remove
   the others.
4. Change the text "for human review" of `shared/openspec/config.yaml`, with its hash in
   `shared/tools/openspec/platform-contract.json`. It is not true for the merges of the agent. It
   waits because every repository has to copy both files.
5. Assign the version, record the state in `adoption.md` and update the README.

## Consequences

- SemVer: MINOR. The roadmap agent is optional. Repositories add the labels and the new Issue forms
  progressively, and classify the open Issues when they do. GitHub ignores the labels of a form
  that do not exist in the repository.
- A Change approved long before its implementation can be out of date. The checks find a changed
  requirement, not a decision that no longer makes sense.
- The number of this decision and the version depend on what is merged before.
