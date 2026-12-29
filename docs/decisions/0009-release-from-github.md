# 0009 — Release started from GitHub in v1.7

Status: proposed on 2026-12-28; accepted when the owner merges it.

## Context

A release started when the owner pushed a tag, created with commands in a terminal to be sure of
the commit that it points to. It was the only step that needed a PC. The tag also existed before the
CI of the release, so a failure left a tag without a release.

## Decision

- The owner starts the release workflow by hand, from the GitHub web or mobile app, with the
  version. The workflow checks it, runs the full CI on that commit and creates the tag when it
  publishes (`policies/releases.md`).
- The release is still always manual, and an agent never starts it.
- The tag is no longer a trigger, so there is one way to publish.

## Alternatives not chosen

- A final approval with a GitHub environment, to test the built files before publishing. On GitHub
  Free it only exists in public repositories. It can be added later where it is needed.
- Publish when the version Pull Request is merged: a merge would become a release.

## Consequences

- SemVer: MINOR. A workflow started by a tag stays valid until its repository adopts v1.7.
- The release contains what is in `main` when it starts. The job summary shows the commit and the
  changes.
- Agents use the owner's account, so GitHub cannot tell who started the release. That an agent
  does not do it is a rule, not a technical block. It was already so with the tags.
- There is no shared workflow yet, because each product builds and tests different files. The first
  release started this way was v0.5.0 of youtube-smart-downloader, on 2026-12-29.
