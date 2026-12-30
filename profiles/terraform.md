# Profile: Terraform and AWS

Tools for [`policies/deployment.md`](../policies/deployment.md). Copy
[`templates/terraform/`](../templates/terraform/README.md) to start. For a provider other than AWS,
the parts that are not specific to AWS still apply.

| Area | Standard |
|---|---|
| Tool | **Terraform**, exact version in `tools/terraform/version`, with checksum; `required_version` limited to that minor version |
| Providers | `~>` of one major version; `.terraform.lock.hcl` committed, with the hashes of every platform in use (`terraform providers lock`) |
| Layout | One root in `infrastructure/terraform/`, with a file per component (`network.tf`, `database.tf`); values in `envs/<environment>/terraform.tfvars`; `infrastructure/bootstrap/` apart |
| Modules | Only for a group of resources used more than once; never around a single resource. External ones pinned to an exact version |
| Style | `snake_case` in the code, without repeating the type; every variable and output has a type (variables) and a description; environment and project have `validation` and **no default** |
| Format and types | `terraform fmt -check -recursive`, `terraform validate` |
| Lint | TFLint with the AWS rules; `aws_resource_missing_tags` requires the four tags |
| Security | Trivy (`trivy config`), installed with checksum, with the rules of that version and the values of each environment; an ignored rule has its reason beside it |
| Tests | `terraform test` with `mock_provider` when there is logic (conditions, loops, calculated values) |
| Dependabot | ecosystem `terraform` + `github-actions` |

Everything in this table runs in CI without cloud credentials (`terraform init -backend=false`).

## State

- S3 bucket in the same account as the environment, private, encrypted and with versioning. One
  state for each environment, with the key `<project>-<environment>/terraform.tfstate`.
- Lock with `use_lockfile = true`. DynamoDB is deprecated for this.
- No Terraform workspaces for the environments: it is easy to apply to the wrong one.
- The name of the bucket is given in `terraform init -backend-config`, from a GitHub secret.
- The state can contain secrets in plain text. Only the role of the environment and the owner read it.
  Use ephemeral values and write-only arguments for secrets, so that they do not reach it.
- Changes of address use `moved` blocks, and existing resources `import` blocks. No manual
  `terraform state` commands.

## AWS

- **Accounts**: AWS Organizations, with a management account without workloads and three more,
  one for each environment: `<project>-dev`, `<project>-test` and `<project>-prod`. Root user with MFA and without access keys. The owner enters with IAM
  Identity Center.
- **Wrong account**: `allowed_account_ids` in the provider, from a GitHub secret.
- **Region**: one, in a variable. Availability zones come from the `aws_availability_zones` data source,
  never written by hand.
- **Tags**: `Project`, `Environment` and `ManagedBy` in `default_tags`; `Component` in each resource, and
  `Name` where the console uses it. `default_tags` does not reach what other services create: Auto
  Scaling groups need `tag` blocks with `propagate_at_launch`, launch templates need
  `tag_specifications`, and ECS services need `propagate_tags`.
- **Costs**: the owner activates `Project`, `Environment` and `Component` as cost allocation tags in the
  billing console of the management account. The keys can take up to 24 hours to appear there after
  their first use, so do it the day after the first deployment. Some costs, such as part of the
  data transfer, have no tags: review them by account.
- **Network**: the default VPC is not used. No SSH open to the Internet; use Session Manager. Check the
  fixed cost of NAT gateways, load balancers and public IPv4 addresses before adding them.
- **OIDC**: the trust policy of each role checks `aud` (`sts.amazonaws.com`) and the exact `sub`, without
  wildcards. With a GitHub environment, `sub` ends in `:environment:<name>`. Repositories created,
  renamed or transferred after 2026-07-15 have the numeric identifiers of the owner and the repository
  inside `sub`: use the real value.
- **Protection of `prod`**: `deletion_protection` and similar options depend on the environment.
  `prevent_destroy` does not accept variables, so it would also block `dev`.

## GitHub environments

They are called `dev`, `test` and `prod`, because they are already inside the project, and only
accept `main`. `prod` has the owner as required reviewer in public repositories.

Private repositories on GitHub Free have no required reviewers, environment secrets or branch rules. There
the roles accept only `ref:refs/heads/main` in `sub`, so any job on `main` with `id-token: write` could
use the role of any environment, `prod` included. `deploy.yml` is then the only workflow with that
permission, and points 15 to 18 of the policy are the control. It is an exception in `adoption.md`:
GitHub enforces neither who deploys to `prod` nor the separation of the roles. GitHub Pro solves the
second part, with environments that only accept `main`.

## Canonical commands

From `infrastructure/terraform/`:

```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
tflint --init && tflint
trivy config --skip-check-update --exit-code 1 --tf-vars envs/prod/terraform.tfvars .   # and dev, test
```

## Sources

- AWS Prescriptive Guidance: [structure](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/structure.html)
  and [backend](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/backend.html)
- Terraform: [S3 backend](https://developer.hashicorp.com/terraform/language/backend/s3)
- AWS Billing: [cost allocation tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
- GitHub: [environments](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments)
  and [OpenID Connect](https://docs.github.com/actions/reference/openid-connect-reference)
