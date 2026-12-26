# 0003 — Common bootstrap in v1.2

Status: proposed on 2026-12-26; accepted when the owner merges it.

## Context

The standard required a bootstrap script but did not contain one. youtube-smart-downloader
validated a Windows script. Several repositories are developed on Linux or WSL2.

## Decision

- `shared-python/` holds the files that only repositories with the Python profile copy.
- It provides `bootstrap.sh` for Linux x64 and `bootstrap.ps1` for Windows x64, with the same
  behavior. CI runs both on a minimal project.
- They install what the repository pins, without administrator rights and without changing
  global settings. They do not install system packages, such as FFmpeg: they only warn.
- The Copier template moves to v1.3, so that repositories can use these files now.

## Consequences

- SemVer: MINOR. Existing repositories may adopt the scripts progressively.
- AI-Development-platform keeps its own bootstrap, which also prepares Node.js, Codex and
  Docker images. Its adoption will decide what to share.
- `.vscode/` and the coverage comparison have no shared version yet.
