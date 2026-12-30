# Cloud deployment

For every repository that deploys to a cloud provider (AWS, Vercel or any other). The others do
not apply it. [`profiles/terraform.md`](../profiles/terraform.md) has the tools and the details of
AWS.

## Infrastructure as code

1. **Everything that the provider allows is created, changed and deleted with code** in
   `infrastructure/`. The web console is only for reading. An urgent manual fix is moved to the
   code, or undone, before the next deployment.
2. The only manual steps are the ones that cannot be code or happen once for each account: creating it,
   its billing data, activating the cost tags and the first run of the bootstrap (state storage
   and deployment identity). They are written in `docs/deployment.md`.

## Environments

3. There are **always three**: `dev`, `test` and `prod`. Working on a PC is not one of them.

   | Environment | Use | What it receives |
   |---|---|---|
   | `dev` | Try the work in progress. It can break and be deleted at any time | Any commit of `main` with a green CI |
   | `test` | Check a version before production, with a configuration like `prod` | A published release |
   | `prod` | Real use | The same release, after its checks in `test` |

4. The three use **the same code**. Only the values differ (sizes, copies, domains), in one file for
   each environment. A resource that only exists in one of them needs a reason in that file.
   All three are defined from the start, but one that is not in use does not have to be running.
5. They share nothing: each one has its own state, secrets, data and permissions. `prod` data is
   never copied to `dev` or `test`; use synthetic data.
6. Each environment has **its own account** when the provider has accounts: three in total. If not,
   its own project of the provider. Sharing an account is an exception in `adoption.md`.

## Names

7. The identifier of a deployment is **`<project>-<environment>`**: `my-app-dev`, `my-app-test`,
   `my-app-prod`. It is used in every provider, for its accounts, projects, applications or stacks.
8. `<project>` is the name of the repository in lowercase kebab-case, with 20 characters at most,
   because some services limit the length. A longer name uses one fixed short form, written in
   `docs/deployment.md`.
9. Each resource inside is `<project>-<environment>-<component>`, with a suffix if there are several:
   `my-app-dev-network`. Names are built in one place in the code, never typed one by one.

## Tags and costs

10. Every resource that accepts tags has these four, with exactly these keys:

    | Key | Value | Answers |
    |---|---|---|
    | `Project` | `<project>`, as in the names | What does each project cost? |
    | `Environment` | `dev`, `test` or `prod` | What does each environment cost? |
    | `Component` | What the resource is for: `network`, `compute`, `database`, `storage`, `observability`, `security`, `deployment`, or a part of the product such as `worker` | Which part costs the most? |
    | `ManagedBy` | `terraform`, or the tool that created it | Was it created by hand? |

    The values of `Component` that a project uses are a closed list in
    `docs/deployment.md`. Tags never have
    personal data, secrets or account identifiers.
11. Where a provider has no tags, the name and one project per environment do the same job.
12. Each account has a **budget with an alert** before its first resource, defined in code. The PR that
    adds infrastructure says its approximate monthly cost.
13. `dev` and `test` use the smallest sizes that work, and are stopped or deleted when they are not
    in use.

## Deployment

14. A deployment is a GitHub Actions workflow, `.github/workflows/deploy.yml`, with
    `workflow_dispatch` as its only trigger. Its inputs are the environment, the version or commit,
    and the action (`plan` or `apply`). A merge never deploys. One run at a time for each environment,
    never cancelled by another.
15. **Only the owner starts `test` and `prod`.** An agent can start `dev` if the owner asked for it in
    that development. Nobody applies changes from a PC, except in the bootstrap.
16. The workflow checks, before it changes anything, that the version is one that the environment
    accepts (point 3). `prod` also requires a successful deployment of that version in `test`.
17. In `test` and `prod`, the files deployed are the ones that the release published, never rebuilt. In
    `dev`, they are built from the chosen commit. An image is
    identified by its digest, not by a tag that can move. The infrastructure code is the one of
    that same version.
18. An `apply` calculates the plan and applies exactly that plan. In `test` and `prod` it **stops if
    the plan deletes or replaces a resource**, unless the owner accepted it with a separate input.
19. After each deployment, the workflow runs a health check and fails if it does not pass. To go back,
    deploy the previous version. `docs/deployment.md` says what cannot go back, such as a data
    migration.
20. Data in `prod` has automatic backups and protection against deletion. A restore is tested
    before the first real use, and then once a year.

## Security

21. GitHub gets **temporary credentials with OIDC**. No permanent cloud keys, in GitHub or on a PC.
    There is one role for each environment, limited to this repository and that environment, with
    the minimum permissions. CI for Pull Requests has no cloud access.
22. The secrets of the application live in the secret manager of the provider. They are never in the
    code, the values files, the state, the outputs or the logs.
23. Storage and databases are private and encrypted. Anything reachable from the Internet is
    explicit in the code and has a reason.
24. Account identifiers, state locations and private domains are GitHub secrets, never files or GitHub
    variables, which the logs do not hide (policies/security-privacy.md). Logs and files of a run in a public repository are
    public too: show only the action and the address of each resource, and never upload a plan or
    a state.

## Documentation

25. `docs/deployment.md` has: the manual steps, how to deploy and go back, the values of `Component`,
    the approximate cost of each environment, what cannot go back, how to restore the data and how
    to delete an environment.
