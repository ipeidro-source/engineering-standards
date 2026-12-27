# 0006 — Product document and usage guide in v1.5

Status: proposed on 2026-12-27; accepted when the owner merges it.

## Context

The standard required the architecture, development and status documents, but nothing said
what a product is for or how to use it. A repository could comply and still not explain its
purpose.

## Decision

- Every repository with a product has `docs/product-requirements.md` and `docs/usage.md`,
  with the minimum content of `policies/documentation.md`.
- The names are the ones that the repositories already use.
- There is no template: the list of questions is enough, and a skeleton invites filler.
- The Copier template moves to v1.6.

## Consequences

- SemVer: MINOR. The three current repositories already have the documents.
- CI can check that the files exist, not that they are good. The owner judges that in review.
