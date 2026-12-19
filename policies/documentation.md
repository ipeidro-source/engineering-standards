# Documentation

1. **Language**: English for every repository artifact (docs, code, issues, PRs,
   commits, release notes). Conversation with the owner may be in Spanish.
2. **Same files, same names** in every repository (see repository-layout):
   - `README.md`: what it is, how to install/use, links. No internal history.
   - `docs/architecture.md`: stable structure, boundaries, technology choices.
   - `docs/development.md`: bootstrap, canonical validation commands, CI and release.
   - `docs/status.md`: current state, limitations, next step. The only volatile document.
   - `docs/decisions/NNNN-title.md`: ADRs (context, decision, consequences, status).
   - Product contracts: `docs/<topic>.md`, kebab-case, no numeric prefixes.
3. **Current state, not diaries**: documents describe contracts, decisions and
   procedures as they are now. History lives in Git, PRs and Actions. No "PR-03 ..."
   sections.
4. **One authoritative location per fact**; link instead of repeating.
5. **Backlog and technical debt only in Issues**, never in Markdown lists.
6. **API reference** generated from docstrings when the project has a public API
   (see profile); generated output is never committed.
