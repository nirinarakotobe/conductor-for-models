# Conductor for Models

Conductor for Models is a multi-platform port of the original Gemini CLI Conductor project (https://github.com/gemini-cli-extensions/conductor).

It preserves Conductor's context-driven lifecycle and artifact model while adapting the integration layer for:

- Codex
- Claude Code
- Antigravity
- OpenCode

The [core contract](conductor-core/README.md) defines the lifecycle and shared behavior across platforms.

## Start Here

If you are new to Conductor, read [`what_is_conductor.md`](what_is_conductor.md).

For migration context, read [`docs/migration.md`](docs/migration.md).

For the initial comparison summary, read [`docs/inspection-summary.md`](docs/inspection-summary.md).

## Architecture

```text
conductor-core/
  context/                  # Shared project guidance and file resolution rules
  lifecycle/                # Shared lifecycle instructions
  schema/                   # Portable track metadata schema
  templates/                # Shared workflow and code style templates
adapters/
  codex/                    # Codex adapter documentation
  claude/                   # Claude Code adapter documentation
  antigravity/              # Antigravity adapter documentation
  opencode/                 # OpenCode role definitions
```

`conductor-core/` is the shared contract. Each adapter provides a platform-native way to run the same lifecycle:

1. `setup`
2. `newTrack`
3. `implement`
4. `status`
5. `review`
6. `revert`

## Conductor Artifacts

Conductor state lives in normal project files:

```text
conductor/
  index.md
  reference/file-resolution.md
  product.md
  product-guidelines.md
  tech-stack.md
  workflow.md
  tracks.md
  code_styleguides/
  tracks/
    <track_id>/
      index.md
      spec.md
      plan.md
      metadata.json
```

Do not add `conductor/` to ignore rules by default. These artifacts are part of the project workflow and may be tracked.

### Plan Task Semantics

Track plans treat both parent tasks and nested subtasks in `plan.md` as first-class plan items.

- Parent tasks use `- [ ] Task: ...`, `- [~] Task: ...`, or `- [x] Task: ...`.
- Subtasks use nested checkbox lines such as `- [ ] ...`, `- [~] ...`, or `- [x] ...` below a parent task.
- Implement, status, review, and revert flows must consider subtask entries when reading recorded progress and commit SHAs. Report parent and subtask progress separately, and deduplicate shared commit SHAs.
- A parent task with any incomplete nested subtask remains incomplete; it is marked complete only after all of its subtasks are complete.

## Support Matrix

| Platform | Status | Native mapping | Notes |
| --- | --- | --- | --- |
| Codex | Supported | `AGENTS.md`, skills, installers | Installs skills locally in the target project. |
| Claude Code | Adapter added | `CLAUDE.md`, `.claude/skills/` | Close lifecycle fit through skills. |
| Antigravity | Adapter added | `.agents/skills/`, `.agents/rules/` | Validate against the installed Antigravity version. |
| OpenCode | Adapter added | `AGENTS.md`, `.opencode/commands/`, `.opencode/agents/` | Strong command/agent mapping. |

See [`docs/platform-differences.md`](docs/platform-differences.md) for known limitations.

## Installation

Run the installer for your operating system, choose one or more platforms, and enter the target project directory.

macOS and Linux:

```bash
bash ./conductor-for-models.sh
```

Windows PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\conductor-for-models.ps1
```

Installation is local to the selected project. Existing `AGENTS.md`, `CLAUDE.md`, Antigravity Conductor rules, and personalized skill catalogs are preserved; add Conductor guidance manually if those files already exist. Conductor-owned adapter files and templates are updated. Run the appropriate setup command in your assistant after installation.

## Shared Core Development

When updating Conductor behavior:

1. Consult the shared contract and file resolution protocol in `conductor-core/`.
2. Update shared templates or schemas under `conductor-core/`.
3. Reflect platform-specific changes only in the affected adapter.
4. Maintain lifecycle instructions in `conductor-core/lifecycle/`.

## Codex Compatibility

`conductor-core/lifecycle/` is the source for lifecycle instructions; `conductor-core/templates/` supplies shared templates. Codex and Antigravity use `.agents/skills/`; Claude Code uses `.claude/skills/`, and OpenCode receives commands.

## Legal

License: [Apache License 2.0](LICENSE)
