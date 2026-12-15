# Platform Differences

## Behavioral Reference

The shared contract in `conductor-core/` defines intended lifecycle behavior.

## Codex

- Uses `AGENTS.md` for always-on repository guidance.
- Uses Codex skills for lifecycle workflows.
- The common installer installs project-local skills.

## Claude Code

- Uses `CLAUDE.md` for project memory.
- Uses `.claude/skills/<skill>/SKILL.md` for lifecycle workflows.
- Maps the lifecycle through skills.

## Antigravity

- Uses `.agents/skills/` for lifecycle skills and `.agents/rules/conductor.md` for always-on project rules.
- Detects relevant user-installed skills in `.agent/skills/` when available.
- Antigravity conventions are less firmly standardized in the available reference material, so this adapter is documented as a closest faithful mapping that should be validated against the installed Antigravity version.

## OpenCode

- Uses `AGENTS.md` for repository guidance.
- Uses `.opencode/commands/` for lifecycle commands.
- Uses `.opencode/agents/` for planner, implementer, and reviewer roles.

## Platform Differences

- Tool names for asking users, entering plan mode, reading files, and running shell commands differ by platform.
- Adapter prompts may need platform-specific wording, but they must preserve Conductor's setup, track creation, implementation, status, review, and revert semantics.
