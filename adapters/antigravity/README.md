# Antigravity Adapter

## Installation

Run the common installer described in the [project README](../../README.md#installation), select Antigravity, and choose a project directory. The adapter source is `conductor-core/lifecycle/`.

## Installed Files

Platform-specific: `.agents/rules/conductor.md`, `.agents/skills/<skill>/SKILL.md`. Guidance is generated from `conductor-core/context/project-guidance.md`. The installer also provides `conductor/templates/` and `conductor/reference/file-resolution.md`.

## Mapping

| Lifecycle operation | Installed entry point |
| --- | --- |
| `setup` | `.agents/skills/conductor-setup/SKILL.md` |
| `newTrack` | `.agents/skills/conductor-newtrack/SKILL.md` |
| `implement` | `.agents/skills/conductor-implement/SKILL.md` |
| `status` | `.agents/skills/conductor-status/SKILL.md` |
| `review` | `.agents/skills/conductor-review/SKILL.md` |
| `revert` | `.agents/skills/conductor-revert/SKILL.md` |

## Notes and Limitations

The rule has `trigger: always_on`. Skills use the standard Antigravity project skill directory.
