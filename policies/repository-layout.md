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
├── .vscode/
│   ├── extensions.json       # recommended extensions (team onboarding)
│   ├── settings.json         # formatter/linter/test wiring, no personal settings
│   ├── tasks.json            # "Bootstrap environment", "Validate", "Build" tasks
│   └── launch.json           # debug configurations
├── .github/
│   ├── ci-policy.toml        # project settings for scripts/ci_policy.py
│   ├── dependabot.yml
│   ├── pull_request_template.md
│   ├── ISSUE_TEMPLATE/{bug.yml,feature.yml,tech-debt.yml,config.yml}
│   └── workflows/{ci.yml,release.yml}
├── docs/
│   ├── architecture.md
│   ├── claude-project.md     # instructions of the Claude chat project
│   ├── development.md
│   ├── status.md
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
versions and ends with a validation summary). Automatic tasks on folder open stay off
(VS Code disables them by default for security). Linux-only projects may add a
`.devcontainer/`; Windows desktop projects use the bootstrap script.

Script names use snake_case; documents use kebab-case; no numeric prefixes.
