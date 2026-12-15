#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
printf '%s\n' 'Conductor for Models' 'Choose platforms to install:' '  1) Codex' '  2) Claude Code' '  3) Antigravity' '  4) OpenCode' '  5) All' '  0) Cancel'
read -r -p 'Enter numbers separated by spaces (e.g. 1 3): ' selection || exit 1
codex=0; claude=0; antigravity=0; opencode=0
for choice in $selection; do
  case "$choice" in
    1) codex=1 ;; 2) claude=1 ;; 3) antigravity=1 ;; 4) opencode=1 ;;
    5) codex=1; claude=1; antigravity=1; opencode=1 ;;
    0) echo 'Cancelled.'; exit 0 ;;
    *) echo "Invalid selection: $choice" >&2; exit 1 ;;
  esac
done
if [[ $codex$claude$antigravity$opencode == 0000 ]]; then echo 'No platform selected.' >&2; exit 1; fi
read -r -p "Target project directory [$(pwd)]: " target || exit 1
target="${target:-$(pwd)}"
if [[ ! -d "$target" ]]; then echo "Project directory does not exist: $target" >&2; exit 1; fi
target="$(cd "$target" && pwd)"
# Guidance files are created if absent; existing project instructions are preserved.
mkdir -p "$target/conductor/templates"
while IFS= read -r -d '' template; do
  relative="${template#"$root/conductor-core/templates/"}"
  mkdir -p "$target/conductor/templates/$(dirname "$relative")"
  cp "$template" "$target/conductor/templates/$relative"
done < <(find "$root/conductor-core/templates" -type f ! -name .DS_Store -print0)
mkdir -p "$target/conductor/reference"
cp "$root/conductor-core/context/file-resolution.md" "$target/conductor/reference/file-resolution.md"
# Codex and Antigravity share the standard project skill directory.
if [[ $codex == 1 || $antigravity == 1 ]]; then
  for op in setup status implement newTrack review revert; do
    skill="conductor-$op"; [[ "$op" != newTrack ]] || skill=conductor-newtrack
    mkdir -p "$target/.agents/skills/$skill"
    cp "$root/conductor-core/lifecycle/conductor-$op.md" "$target/.agents/skills/$skill/SKILL.md"
  done
fi
if [[ $codex == 1 ]]; then
  mkdir -p "$target/.agents/skills/update-conductor"
  cp "$root/conductor-core/lifecycle/update-conductor.md" "$target/.agents/skills/update-conductor/SKILL.md"
fi
if [[ $opencode == 1 ]]; then
  mkdir -p "$target/.opencode/commands" "$target/.opencode/agents"
  for op in setup status implement newTrack review revert; do
    command="conductor-$op"; [[ "$op" != newTrack ]] || command=conductor-newtrack
    { cat "$root/conductor-core/lifecycle/conductor-$op.md"; printf '\n## Command arguments\n\n%s\n' '$ARGUMENTS'; } > "$target/.opencode/commands/$command.md"
  done
  cp -R "$root/adapters/opencode/.opencode/agents/." "$target/.opencode/agents/"
fi
if [[ $opencode == 1 || $codex == 1 ]]; then
  if [[ ! -e "$target/AGENTS.md" ]]; then
    cp "$root/conductor-core/context/project-guidance.md" "$target/AGENTS.md"
  else
    echo "Preserved existing AGENTS.md; add Conductor guidance if needed."
  fi
fi
if [[ $claude == 1 ]]; then
  for op in setup status implement newTrack review revert; do
    skill="conductor-$op"; [[ "$op" != newTrack ]] || skill=conductor-newtrack
    mkdir -p "$target/.claude/skills/$skill"
    cp "$root/conductor-core/lifecycle/conductor-$op.md" "$target/.claude/skills/$skill/SKILL.md"
  done
  if [[ ! -e "$target/CLAUDE.md" ]]; then cp "$root/conductor-core/context/project-guidance.md" "$target/CLAUDE.md"; else echo "Preserved existing CLAUDE.md; add Conductor guidance if needed."; fi
fi
if [[ $antigravity == 1 ]]; then
  mkdir -p "$target/.agents/rules"
  if [[ ! -e "$target/.agents/rules/conductor.md" ]]; then
    { printf '%s\n' '---' 'trigger: always_on' 'description: Conductor project context and lifecycle rules' '---' ''; cat "$root/conductor-core/context/project-guidance.md"; } > "$target/.agents/rules/conductor.md"
  else
    echo "Preserved existing Antigravity rule; add Conductor guidance if needed."
  fi
fi
echo "Conductor installation complete: $target"
