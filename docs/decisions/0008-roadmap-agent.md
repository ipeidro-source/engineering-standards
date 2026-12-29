# 0008 — Working mode, roadmap agent and state of the Changes in v1.7

Status: proposed on 2026-12-28; accepted when the owner merges it.

## Context

With the automated review (0007), the owner still chooses each task, starts it and merges it.
Sometimes the owner prefers to agree a roadmap once and let an agent carry it out, with regular
reports, and sometimes to review every Pull Request. youtube-smart-downloader tests the first way
since 2026-12-28.

The roles and the review were also defined in several files, with different answers to who starts
the reviewer.

## Decision

- **The mode is chosen for each development.** The agent asks explicitly: "Owner review" or
  "Roadmap". Without an explicit answer, only the owner merges.
- **Roadmap mode**: the owner agrees the roadmap before any development and approves each Change.
  The agent has the Issues implemented in order, with at most three reviews in a separate context,
  and merges. It moves the owner's control from each Pull Request to the roadmap, the
  specifications and the release.
- **Two keys**: `docs/roadmap-agent.md` on `main` makes the mode available in a repository, and the
  owner's answer starts it. The delegation ends with that roadmap.
- **A roadmap Issue and a milestone** hold the state. No kanban for now, and no daily limit of
  Issues.
- **The conversation of the roadmap agent** is the channel to follow the handoffs, ask and change
  priorities. The handoffs are not logged in GitHub, where they would be public.
- **State of the Changes**: needed, proposed, approved or not needed, with labels, for every
  repository and mode. A Change approved in advance is merged and developed without another
  approval, except if it is no longer valid. Overlaps between approved Changes are checked.
- **Fewer Pull Requests**: one for all the Changes of a roadmap, and groups of two or three small
  Issues that touch the same code, proposed by the agent and approved by the owner. What is delicate,
  `.github/` or needs a check by the owner goes alone. With branches that must be up to date, each
  merge repeats the CI of the others, so this reduces the waiting.
- **Consolidation before the review**: the implementer does it, so the review and the merge cover
  it. Before, it waited for an acceptance that nobody gave in a delegated merge.
- **The release is always manual** (0009).
- **One place for each rule**: `AGENTS.md` has the roles, the mode, the review and the Changes;
  `docs/claude-project.md` only what is particular to the Claude project; `docs/roadmap-agent.md`
  only what the roadmap agent does; the policies, the rule and its reason.

## Known limits

- The author and the reviewer are the same model. A separate context helps, but it is not
  equivalent to a human review.
- CI does not prove that the product works on a real device or with external services.
- The mode and the merge conditions are instructions, not a gate: GitHub enforces the Pull Request
  and `CI result`, but not the owner's choice, the review or the reserved files. The comment before
  each merge makes an omission visible afterwards.
- Cloud sessions cannot access GitHub Projects (error 403), so a board cannot be the source of the
  state.
- The handoffs that the owner sees are written by the agents: they are a summary, not a recording,
  and an agent can forget one. For this reason the roadmap agent checks the Pull Requests and CI
  before it answers.
- If the roadmap agent is in the middle of a task, it can take time to answer.
- No tool was found that shows an agent the consumption of the subscription.
- The use of the "Roadmap" mode from Claude Code in a local clone is described but not tested.

## Alternatives not chosen

- Activate the delegation for a whole repository with the file: the owner would not choose in each
  development.
- Everything in `AGENTS.md`: every agent loads it always, and only one needs the procedure of the
  roadmap.
- A log of the handoffs in the roadmap Issue: it would be public.
- The main chat of the project: it would mix the handoffs with the rest.
- A separate conversation only to follow the work: one more agent that uses quota, answers second
  hand and cannot change priorities.
- Telegram: possible later, if the channel is what fails. It would not be used to orchestrate.
- A whole version in one Pull Request: worse review, one problem stops everything, and one reserved
  file leaves the whole merge to the owner.

## Consequences

- SemVer: MINOR. The "Roadmap" mode is optional. Repositories add the labels and the new Issue
  forms progressively, and classify the open Issues when they do. GitHub ignores the labels of a
  form that do not exist in the repository.
- Each development starts with one more question.
- The Issues of a group are undone together, because they are one commit in `main`.
- A Change approved long before its implementation can be out of date. The checks find a changed
  requirement, not a decision that no longer makes sense.
- `shared/openspec/config.yaml` and the proposal template no longer ask for a human review, because
  the agent can merge. Their hashes in `platform-contract.json` change too.
- After the first versions with the "Roadmap" mode, review with the owner: blocking failures found
  after a merge, reverts, how often the agent had to ask, use of quota, and handoffs that were not
  notified.
- The Copier template moves to v1.8.
