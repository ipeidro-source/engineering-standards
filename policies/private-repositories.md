# Private repositories

Private repositories on GitHub Free cannot use rulesets or branch protection. This is an
accepted, standard exception for every private repository (recorded in `adoption.md`).

Compensating controls:
1. Same `CI result` gate and the same workflows as public repositories.
2. Agents never push to `main`; all work goes through PRs (AGENTS.md rule).
3. The owner, or the roadmap agent in the mode that allows it (policies/agents.md, rule 9),
   merges only with a green `CI result` on the head commit, using squash, and only if the
   branch contains the latest `main`. Otherwise, update it and wait for CI again: the push to `main` does not repeat the
   heavy jobs. The repository setting "Always suggest updating pull request branches" shows
   when it is needed.
4. Repository settings still applied: squash only, auto-merge off, delete branch on merge.
5. If the plan changes, the standard ruleset is applied with no other change.
