# Repository layout

Common to every repository (profile files added per language):

```text
.
├── AGENTS.md                 # agent instructions (templates/AGENTS.md)
├── CLAUDE.md                 # one line: @AGENTS.md
├── README.md
├── LICENSE                   # public repositories
├── SECURITY.md               # public repositories
├── .copier-answers.yml       # applied standard version and options
├── .editorconfig
├── .gitattributes            # * text=auto eol=lf (plus binary rules)
├── .gitignore
├── .env.example              # only if the project reads configuration
├── .claude/agents/pr-reviewer.md  # reviewer of Pull Requests (policies/agents.md)
├── .vscode/
│   ├── extensions.json       # recommended extensions (team onboarding)
│   ├── settings.json         # formatter/linter/test wiring, no personal settings
│   ├── tasks.json            # "Bootstrap environment", "Validate", "Build" tasks
│   └── launch.json           # debug configurations; only if the project has an application to start
├── .github/
│   ├── ci-policy.toml        # project settings for scripts/ci_policy.py
│   ├── dependabot.yml
│   ├── pull_request_template.md
│   ├── ISSUE_TEMPLATE/{bug.yml,feature.yml,tech-debt.yml,config.yml}
│   └── workflows/{ci.yml,release.yml}
├── infrastructure/           # only if the project deploys to a cloud (policies/deployment.md)
├── docs/
│   ├── architecture.md
│   ├── claude-project.md     # instructions of the Claude project
│   ├── deployment.md         # only if the project deploys to a cloud
│   ├── development.md
│   ├── product-requirements.md  # purpose, users, scope and requirements
│   ├── roadmap-agent.md      # optional: makes the "Roadmap" mode available (policies/agents.md)
│   ├── status.md
│   ├── usage.md              # how to use the product
│   └── decisions/NNNN-*.md
├── scripts/
│   ├── bootstrap.(sh|ps1)    # one-command environment setup
│   └── ci_policy.py          # change detection and CI result gate
├── openspec/                 # mandatory (policies/sdd.md)
├── src/ · tests/             # language-specific layout per profile
└── tools/<tool>/{version,SHA256SUMS}   # pinned external tools (openspec, ci-policy, ...)
```

## New developer onboarding

Clone, open in VS Code, accept the recommended extensions and run the task
**Bootstrap environment** (it calls `scripts/bootstrap.*`, installs only pinned tool
versions and ends with a validation summary). When the locked dependencies change, close
VS Code and run the script from another terminal: the Ruff and mypy extensions run from
`.venv` and can keep its files in use. Automatic tasks on folder open stay off
(VS Code disables them by default for security). Linux-only projects may add a
`.devcontainer/`; Windows desktop projects use the bootstrap script.

## Editor configuration

`.vscode/` is versioned so that every clone uses the same extensions, interpreter, tests and
formatter, with the Ruff and mypy versions of the project. It never holds personal settings.

New terminals find the pinned uv because `settings.json` puts `.tools/uv` first in PATH. This
works on Windows and Linux and is enough for most projects. A stricter terminal script is a
justified exception, for example when several agents work at the same time in worktrees of
one clone.

Script names use snake_case; documents use kebab-case; no numeric prefixes.
