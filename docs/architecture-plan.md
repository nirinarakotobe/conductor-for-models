# Multi-Platform Conductor Architecture Plan

## Goals

- Preserve the shared Conductor lifecycle and artifact model.
- Extract shared, platform-neutral Conductor assets into `conductor-core/`.
- Maintain lifecycle instructions in `conductor-core/lifecycle/` and shared templates in `conductor-core/templates/`.
- Add first-class adapter folders for Codex, Claude Code, Antigravity, and OpenCode.
- Document platform differences instead of hiding them in broad prompts.

## Target Layout

```text
conductor-core/
  README.md
  context/
  schema/
  templates/
adapters/
  codex/
  claude/
  antigravity/
  opencode/
docs/
  architecture-plan.md
  migration.md
  platform-differences.md
```

## Implementation Steps

1. Add `conductor-core/` and maintain the shared contract and templates.
2. Add adapter directories with platform-native entry points.
3. Use the shared lifecycle instructions as the single source for Codex installations.
4. Update README with installation, usage, support matrix, and limitations.
5. Verify file layout and basic shell syntax for existing installers.
