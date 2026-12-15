# OpenCode Adapter

## Installation

Run the common installer described in the [project README](../../README.md#installation), select OpenCode, and choose a project directory. The adapter source is `conductor-core/lifecycle/`.

## Installed Files

Platform-specific: `AGENTS.md`, `.opencode/commands/<command>.md`, `.opencode/agents/<role>.md`. Guidance is generated from `conductor-core/context/project-guidance.md`. The installer also provides `conductor/templates/` and `conductor/reference/file-resolution.md`.

## Mapping

| Lifecycle operation | Installed entry point |
| --- | --- |
| `setup` | `.opencode/commands/conductor-setup.md` |
| `newTrack` | `.opencode/commands/conductor-newtrack.md` |
| `implement` | `.opencode/commands/conductor-implement.md` |
| `status` | `.opencode/commands/conductor-status.md` |
| `review` | `.opencode/commands/conductor-review.md` |
| `revert` | `.opencode/commands/conductor-revert.md` |

## Notes and Limitations

The planner, implementer and reviewer roles reference the corresponding generated commands. Existing `AGENTS.md` is preserved and may require manual integration of the supplied guidance.
