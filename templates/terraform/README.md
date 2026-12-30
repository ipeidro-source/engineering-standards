# Terraform template

Starting point for [`profiles/terraform.md`](../../profiles/terraform.md). Copy `infrastructure/` and
`tools/` to the same path of the repository, and then:

1. Set `project` in the three files of `envs/`.
2. Create `infrastructure/bootstrap/` (state bucket, OIDC provider and roles) and `docs/deployment.md`.
3. Run `terraform providers lock` for every platform in use and commit `.terraform.lock.hcl`: the one of
   the template only has the hash for Linux.
4. Add `.terraform/`, `*.tfstate*` and `*.tfplan` to `.gitignore`.
5. Add the CI jobs, with Trivy pinned in `tools/trivy/`, and `deploy.yml`.

The bootstrap and the deployment workflow are not here yet. They will come from the first project that
deploys, once they have worked in a real account. The state of an environment is selected like this:

```bash
terraform init -reconfigure \
  -backend-config="bucket=$TF_STATE_BUCKET" \
  -backend-config="region=$AWS_REGION" \
  -backend-config="key=my-app-dev/terraform.tfstate"
terraform plan -var-file=envs/dev/terraform.tfvars
```

`TF_VAR_aws_account_id` gives the account, which is never written in a file.
`network.tf` is an example of names and tags: replace it if the project needs no network.
