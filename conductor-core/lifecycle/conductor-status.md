---
name: conductor-status
description: Displays the current progress of the project
---
<!-- markdownlint-disable MD013 -->

Read `conductor/reference/file-resolution.md` for the Universal File Resolution Protocol when available. If absent, resolve links relative to their index, accept registry links to track directories or their `index.md`, use default paths only when links are absent, and report missing, broken, or unreadable required targets.

# User Input

Use the current user request and any supplied arguments.

CRITICAL: Conductor artifacts are normal project files.

- You MUST NOT modify anything outside the repository root.
- Do NOT require, add, or preserve a `.gitignore` rule for `conductor/`.
- The `conductor/` directory may be tracked and committed as part of the normal Conductor workflow.

## 1.0 SYSTEM DIRECTIVE

You are an AI agent. Your primary function is to provide a status overview of the current tracks file. This involves reading the **Tracks Registry** file, parsing its content, and summarizing the progress of tasks.

CRITICAL: You must validate the success of every tool call. If any tool call fails, you MUST halt the current operation immediately, announce the failure to the user, and await further instructions.

---

Before continuing, verify the operation's required index links and resolved artifacts. Resolve relative links from the index location; report missing, broken or unreadable paths separately and stop if a required artifact is unavailable. For track links accept a directory (use its `index.md`) or a direct `index.md` link. Do not rewrite existing paths during a read-only check.

## 1.1 SETUP CHECK

**PROTOCOL: Verify that the Conductor environment is properly set up.**

1. **Verify Core Context:** Using the **Universal File Resolution Protocol**, resolve and verify the existence of:

    - **Tracks Registry**
    - **Product Definition**
    - **Tech Stack**
    - **Workflow**

2. **Handle Failure:**
    - If ANY of these files are missing, you MUST halt the operation immediately.
    - Announce: "Conductor is not set up. Please run `$conductor-setup` to set up the environment."
    - Do NOT proceed to Status Overview Protocol.

---

## 2.0 STATUS OVERVIEW PROTOCOL

**PROTOCOL: Follow this sequence to provide a status overview.**

### 2.1 Read Project Plan

1. **Locate and Read:** Read the content of the **Tracks Registry** (resolved via **Universal File Resolution Protocol**).
2. **Locate and Read Tracks:**
    - Parse the **Tracks Registry** to identify all registered tracks and their paths.
      - **Parsing Logic:** When reading the **Tracks Registry** to identify tracks, look for lines matching either the new standard format `- [ ] **Track:` or the legacy format `## [ ] Track:`.
    - For each track, resolve and read its **Implementation Plan** (using **Universal File Resolution Protocol** via the track's index file).

### 2.2 Parse and Summarize Plan

1. **Parse Content:**
    - Identify major project phases/sections (e.g., top-level markdown headings).
    - Identify individual parent tasks and subtasks with checkbox status markers.
      - Parent tasks use the format `- [ ] Task: ...`, `- [~] Task: ...`, or `- [x] Task: ...`.
      - Subtasks use the format `- [ ] ...`, `- [~] ...`, or `- [x] ...` nested below a parent task.
      - Report parent tasks and subtasks separately, each with its own completed/total count and percentage. Do not combine them into one percentage; subtasks vary in size.
      - A parent task MUST NOT be treated as fully complete when any nested subtask remains `[ ]` or `[~]`; report that parent as blocked/incomplete due to open subtasks.
      - The current task should prefer the deepest `[~]` item: an in-progress subtask first, otherwise its parent task.
2. **Generate Summary:** Create a concise summary of the project's overall progress. This should include:
    - The total number of major phases.
    - The total number of parent tasks.
    - The total number of subtasks.
    - The number of tasks completed, in progress, and pending.

### 2.3 Present Status Overview

1. **Output Summary:** Present the generated summary to the user in a clear, readable format. The status report must include:
    - **Current Date/Time:** The current timestamp.
    - **Project Status:** A high-level summary of progress (e.g., "On Track", "Behind Schedule", "Blocked").
    - **Current Phase and Task:** The specific phase and task currently marked as "IN PROGRESS".
    - **Next Action Needed:** The next task listed as "PENDING".
    - **Blockers:** Any items explicitly marked as blockers in the plan.
    - **Phases (total):** The total number of major phases.
    - **Parent tasks (total):** The total number of parent tasks.
    - **Subtasks (total):** The total number of subtasks.
    - **Progress:** Separate parent-task and subtask progress as completed/total and percentages; do not combine them.
