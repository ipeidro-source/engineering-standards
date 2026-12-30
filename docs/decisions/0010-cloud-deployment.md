# 0010 — Cloud deployment in v1.8

Status: proposed on 2026-12-30; accepted when the owner merges it.

## Context

The standard ended at the release. The owner asked for a standard to deploy to clouds such as AWS
before the first project needs it: infrastructure as code, three environments (`-dev`, `-test` and
`-prod`) in the identifiers of every provider, and tags by project, environment and task to analyze the
costs.

## Decision

- `policies/deployment.md` has the rules for any provider, and `profiles/terraform.md` the tools and AWS.
- "Task" is the function of the resource, in the tag `Component`. It is not the Issue that created it:
  a resource outlives its Issue, and the cost by function is what helps to decide.
- The suffix goes after the project (`my-app-dev-network`), so that a list sorted by name groups
  each deployment.
- Only a published release reaches `test` and `prod`, always started by the owner.
- Each environment has its own AWS account. AWS Organizations does not charge for accounts, an error in
  one environment cannot reach another, and the cost without tags is also separated by environment.
- Terraform, because the owner already uses it, with one code for the three environments and one file of
  values for each one.

## Alternatives not chosen

- A folder of code for each environment: they become different with time.
- Terraform workspaces: the selected environment is not visible.
- OpenTofu: it is compatible and has a free licence, but the licence of Terraform does not limit this use.
  It can replace it later.
- AWS CDK or CloudFormation: only for AWS.
- Deploy `dev` on each merge: faster, but it spends money without a decision of the owner.

## Consequences

- SemVer: MINOR. Repositories that do not deploy have nothing to do.
- CI checks the format, the validity, the names and the tags of the template, without cloud access. Nothing
  has been applied in a real account yet, so the first project can correct these rules.
- That project also adds to the template the bootstrap and `deploy.yml`.
- On GitHub Free, a private repository cannot require the approval of the owner before `prod`.
- The Copier template moves to v1.9.
