# Documentation

1. **Language**: English for every repository artifact (docs, code, issues, PRs,
   commits, release notes). Conversation with the owner may be in Spanish.
2. **Same files, same names** in every repository (see repository-layout):
   - `README.md`: what it is, how to install/use, links. No internal history.
   - `docs/product-requirements.md`: what the product is for and what it must do.
   - `docs/usage.md`: how to use it, for the person who uses the product.
   - `docs/architecture.md`: stable structure, boundaries, technology choices.
   - `docs/development.md`: bootstrap, canonical validation commands, CI and release.
   - `docs/status.md`: current state, limitations, next step. The only volatile document.
   - `docs/decisions/NNNN-title.md`: ADRs (context, decision, consequences, status).
   - Product contracts: `docs/<topic>.md`, kebab-case, no numeric prefixes.
   Repositories without a product, such as this one, need neither of the first two `docs/` files.

   Minimum content, as short as the product allows:

   | Document | Must answer |
   |---|---|
   | `product-requirements.md` | Purpose; problem and users; what is in and out of scope; functional requirements, with their state while some are pending; acceptance scenarios; non-functional requirements |
   | `usage.md` | The main path from start to result, with real commands or screens; the options that change the result; what to do when it fails |

   Detailed behavior and edge cases belong in `openspec/specs/`, and delivery order in Issues
   or `status.md`. If the usage guide ships with the product under another name, that file is
   the usage guide and `usage.md` is not needed.
3. **Current state, not diaries**: documents describe contracts, decisions and
   procedures as they are now. History lives in Git, PRs and Actions. No "PR-03 ..."
   sections.
4. **One authoritative location per fact**; link instead of repeating.
5. **Backlog and technical debt only in Issues**, never in Markdown lists.
6. **API reference** generated from docstrings when the project has a public API
   (see profile); generated output is never committed.
