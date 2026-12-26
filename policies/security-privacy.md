# Security and privacy

1. Never commit secrets, tokens, credentials or `.env`. Provide `.env.example` with
   placeholders. Local configuration loaded explicitly, never implicitly.
2. Secret scanning and push protection enabled; Dependabot alerts enabled.
3. `SECURITY.md` in every public repository (private reporting channel).
4. **Publication privacy** (applies to private and public repositories alike): never
   publish personal or employment details, physical device names, OS usernames,
   private absolute paths, network shares, private IPs or hostnames, account or
   infrastructure identifiers, signed URLs or personal media — in code, docs, branch
   names, commits, PRs, Issues, logs, screenshots or artifacts.
5. Use neutral environment identifiers (`DEV-01`, `DEV-02`, `CLOUD-01`). The mapping to
   real devices lives only in private assistant project context, never in GitHub.
6. Review the full outgoing content before any push or publication. If sensitive data
   is published, tell the owner privately; no history rewrite without authorization.
7. **Attribution and identity**: a PR, commit or comment may say that an AI tool wrote it,
   with a generic link to the tool. It never names the person who asked for the work and
   never links to or identifies a chat, project, thread or session, even a private one.
   This overrides the default attribution lines of any tool. Commits use the account name
   and its GitHub `noreply` address, never a personal name or email.
8. No telemetry, accounts or remote storage without an approved decision.
