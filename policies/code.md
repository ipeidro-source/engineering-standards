# Code

1. **Typed**: static typing everywhere, checked in CI in the strictest practical mode
   (see profile). No untyped public API. Escape hatches (`Any`, `# type: ignore`,
   casts, `reinterpret_cast`) need a local justification.
2. **Classic and efficient**: straightforward procedural/OO design, explicit data flow,
   standard library first. No speculative abstractions, frameworks or patterns without
   a current consumer. Measure before optimising; avoid gratuitous allocations, copies
   and I/O in hot paths.
3. **Documented**: every public module, class, function and method has a docstring /
   doc comment (contract, parameters, return, errors, side effects). Private helpers
   only when non-obvious. Comments explain *why*, not *what*.
4. **Language**: identifiers, comments, docstrings and messages in English.
5. **Boundaries**: domain logic independent from UI, persistence and external processes.
   External processes invoked with argument arrays, never through a shell string.
6. **Errors**: fail explicitly with typed errors; no silent catch-all. Never expose raw
   exception text, secrets or private paths to users or logs.
7. **Limits and constants**: operational limits are named, typed, bounded and documented.
8. **Tests**: every change carries tests at the right level (unit, integration, E2E).
   Use synthetic fixtures; no network, private files or credentials in ordinary tests.
9. **Formatting and lint** are automatic and enforced in CI; no style debates in review.
10. **Environment setup is automated**: a clean clone reaches a validated environment
    with one documented bootstrap command, using only pinned tool versions.
