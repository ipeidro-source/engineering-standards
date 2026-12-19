# Private repositories

Private repositories on GitHub Free cannot use rulesets or branch protection. This is an
accepted, standard exception for every private repository (recorded in `adoption.md`).

Compensating controls:
1. Same `CI result` gate and the same workflows as public repositories.
2. Agents never push to `main`; all work goes through PRs (AGENTS.md rule).
3. The owner merges only with a green `CI result` on the head commit, using squash.
4. Repository settings still applied: squash only, auto-merge off, delete branch on merge.
5. If the plan changes, the standard ruleset is applied with no other change.
