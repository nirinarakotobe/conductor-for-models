# Conductor project guidance

When a repository contains an initialized Conductor project, treat Conductor as the active project workflow.

- Read project context from `conductor/product.md`, `conductor/product-guidelines.md`, `conductor/tech-stack.md`, `conductor/workflow.md`, and `conductor/tracks.md`; resolve their locations through Conductor indexes when present.
- Use `conductor/reference/file-resolution.md` when available. If required context is missing, report the missing files and use the setup workflow rather than assuming initialization is complete.
- Check Conductor status before beginning work on an initialized project. Continue the active track and phase unless the user explicitly changes scope.
- Preserve the semantics of setup, newTrack, implement, status, review, and revert using the platform's installed lifecycle entry points.
- Keep Conductor artifacts visible and treat them as normal project files; do not add a `conductor/` ignore rule by default.

