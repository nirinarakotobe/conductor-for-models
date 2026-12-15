# Conductor Core

`conductor-core/` contains the platform-neutral Conductor contract used by each adapter in this repository.

This contract defines the shared lifecycle and artifact model independently of any model or provider.

## Core Responsibilities

- Preserve the project artifact model:
  - `conductor/product.md`
  - `conductor/product-guidelines.md`
  - `conductor/tech-stack.md`
  - `conductor/workflow.md`
  - `conductor/code_styleguides/`
  - `conductor/tracks.md`
  - `conductor/tracks/<track_id>/spec.md`
  - `conductor/tracks/<track_id>/plan.md`
  - `conductor/tracks/<track_id>/metadata.json`
- Preserve the command lifecycle:
  - `setup`
  - `newTrack`
  - `implement`
  - `status`
  - `review`
  - `revert`
- Keep Conductor artifacts visible, tracked, and first-class project files.
- Keep the Universal File Resolution Protocol available to every adapter.

## Contents

- `lifecycle/`: shared lifecycle instructions installed for each platform.
- `templates/`: shared workflow and code style guide templates.
- `context/project-guidance.md`: shared project guidance installed for supported platforms.
- `context/file-resolution.md`: Conductor context and Universal File Resolution Protocol.
- `schema/metadata.schema.json`: portable metadata shape for track adapters and validation.

## Adapter Contract

Each adapter must expose the six lifecycle operations in its native platform mechanism and must read/write the same `conductor/` project artifacts. Adapters may differ in command invocation, tool names, or confirmation UI, but not in lifecycle semantics.

## Project extension: nested plan items

A parent task cannot be complete while a nested checkbox remains open. Implementers process nested items in order and reopen an inconsistent completed parent before continuing. Subtasks are progress items: no individual subtask requires a code commit, plan-update commit, Git note, or SHA. Commit completed work at the parent-task level according to the project workflow.

Status reports show parent tasks and subtasks separately, including separate completed counts and percentages. Review and revert inspect SHAs recorded on either level and deduplicate resolved commits before acting. The workflow remains authoritative for the project task lifecycle.

`conductor-core/lifecycle/` is the source for all lifecycle instructions; shared templates are maintained in `conductor-core/templates/`. Platform-native entry points must implement this contract.
