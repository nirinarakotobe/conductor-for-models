# Migration Note

This repository started as a Codex-oriented port. It now has a multi-platform layout.

## What Changed

- Shared Conductor assets are now collected under `conductor-core/`.
- Lifecycle instructions for all platforms are maintained once in the `conductor-core/lifecycle/` directory.
- Claude Code, Antigravity, and OpenCode adapter folders have been added with platform-native command, workflow, skill, rule, or agent entry points.
- The shared core defines platform-neutral behavior.

## Compatibility

Installation:

- The common installer at the root installs the selected adapters into a target project.
- `conductor-core/lifecycle/` contains the common lifecycle instructions; shared templates live in `conductor-core/templates/`.
- Codex installation provides project-local `.agents/skills/...`, shared templates and optional user-provided catalogs; existing guidance is preserved.

## Porting Rule

When a platform lacks a direct equivalent to a shared capability, the adapter should implement the closest native mechanism and document the gap. It should not alter the shared `conductor/` artifact model.
