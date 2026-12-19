# Engineering Standards

Version: **1.0.0-draft** · Status: draft for owner review · Owner: repository owner

Common, versioned engineering policies for the owner's personal repositories, plus
language profiles and a project template. Projects adopt a tagged version and record
it; deviations are explicit, justified exceptions.

## Layout

| Path | Content |
|---|---|
| `policies/` | Language-agnostic rules. Mandatory for every repository. |
| `profiles/` | Toolchain rules per language (`python`, `cpp`, `node`). A repository applies only the profiles it uses. |
| `templates/` | `AGENTS.md` skeleton and Claude project instructions template. |
| `template/` | *(planned, v1.1)* Copier template generating the repository skeleton. |
| `adoption.md` | Applied version, exceptions and pending deviations per repository. |
| `docs/decisions/` | Decisions taken for each version of the standard. |

## Lifecycle

1. Changes to this repository go through PRs, like any other repository.
2. Releases are tags `vMAJOR.MINOR.PATCH`:
   - MAJOR: a rule that makes compliant repositories non-compliant.
   - MINOR: new rule or profile that existing repositories may adopt progressively.
   - PATCH: wording, links, clarifications.
3. New project: `uvx copier copy --vcs-ref vX.Y.Z gh:ipeidro-source/engineering-standards <dir>`,
   selecting the languages it needs.
4. Existing project: `uvx copier update --vcs-ref vX.Y.Z` on a dedicated branch; the result
   is a normal reviewed PR. `.copier-answers.yml` records the applied version.
5. Each repository is self-contained: its `AGENTS.md` and workflows never require reading
   this repository at run time. No cross-repository runtime dependencies.

## Policies

- [Git and GitHub](policies/git-github.md)
- [CI](policies/ci.md)
- [Dependencies](policies/dependencies.md)
- [Releases](policies/releases.md)
- [Code](policies/code.md)
- [Documentation](policies/documentation.md)
- [Security and privacy](policies/security-privacy.md)
- [Spec-Driven Development (OpenSpec)](policies/sdd.md)
- [Private repositories](policies/private-repositories.md)
- [AI agents](policies/agents.md)
- [Repository layout](policies/repository-layout.md)
