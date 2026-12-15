# Claude Code Adapter

## Installation

Run the common installer described in the [project README](../../README.md#installation), select Claude Code, and choose a project directory. The adapter source is `conductor-core/lifecycle/`.

## Installed Files

Platform-specific: `CLAUDE.md`, `.claude/skills/<skill>/SKILL.md`. Guidance is generated from `conductor-core/context/project-guidance.md`. The installer also provides `conductor/templates/` and `conductor/reference/file-resolution.md`.

## Mapping

| Lifecycle operation | Installed entry point |
| --- | --- |
| `setup` | `.claude/skills/conductor-setup/SKILL.md` |
| `newTrack` | `.claude/skills/conductor-newtrack/SKILL.md` |
| `implement` | `.claude/skills/conductor-implement/SKILL.md` |
| `status` | `.claude/skills/conductor-status/SKILL.md` |
| `review` | `.claude/skills/conductor-review/SKILL.md` |
| `revert` | `.claude/skills/conductor-revert/SKILL.md` |

## Notes and Limitations

Existing `CLAUDE.md` is preserved and may require manual integration of the supplied guidance.
