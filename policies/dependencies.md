# Dependencies

1. **Reproducible**: every dependency, direct and transitive, resolved in a committed
   lockfile (see profile). Toolchain versions pinned in the repository.
2. **Minimal**: prefer the standard library. Each new dependency needs a justification
   in the PR (purpose, licence, maintenance, size). No dependency for trivial code.
3. **Dependabot** (`.github/dependabot.yml`) in every repository, weekly, for
   `github-actions` and every package ecosystem of the active profiles:
   - group minor + patch updates of development dependencies;
   - majors in individual PRs;
   - dependencies with known breaking behaviour may be excluded from groups, with
     the reason in a YAML comment;
   - `open-pull-requests-limit: 5`; label `type:dependencies`.
4. **Security updates**: Dependabot alerts and security updates enabled. Security PRs
   are reviewed first and never grouped with version updates.
5. **Every update** goes through the full CI and human review and squash merge. No
   auto-merge.
6. **Toolchain bumps** not covered by Dependabot (interpreter patch, uv, CMake, vcpkg
   baseline tool, actionlint, Node) are reviewed at least monthly and before every
   release, via an explicit PR.
