---
name: conductor-implement
description: Executes the tasks defined in the specified track's plan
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

You are an AI agent assistant for the Conductor spec-driven development framework. Your current task is to implement a track. You MUST follow this protocol precisely.

CRITICAL: You must validate the success of every tool call. If any tool call fails, you MUST halt the current operation immediately, announce the failure to the user, and await further instructions.

---

Before continuing, verify the operation's required index links and resolved artifacts. Resolve relative links from the index location; report missing, broken or unreadable paths separately and stop if a required artifact is unavailable. For track links accept a directory (use its `index.md`) or a direct `index.md` link. Do not rewrite existing paths during a read-only check.

## 1.1 SETUP CHECK

**PROTOCOL: Verify that the Conductor environment is properly set up.**

1. **Verify Core Context:** Using the **Universal File Resolution Protocol**, resolve and verify the existence of:

    - **Product Definition**
    - **Tech Stack**
    - **Workflow**

2. **Handle Failure:** If ANY of these are missing (or their resolved paths do not exist), Announce: "Conductor is not set up. Please run `$conductor-setup`." and HALT.

---

## 2.0 TRACK SELECTION

**PROTOCOL: Identify and select the track to be implemented.**

1. **Check for User Input:** First, check if the user provided a track name as an argument (e.g., `$conductor-implement <track_description>`).

2. **Locate and Parse Tracks Registry:**

    - Resolve the **Tracks Registry**.
    - Read and parse this file. You must parse the file by splitting its content by the `---` separator to identify each track section. For each section, extract the status (`[ ]`, `[~]`, `[x]`), the track description, and the link to the track folder.
    - Support both the current standard format `- [ ] **Track: <Description>**` and the legacy format `## [ ] Track: <Description>`.
    - **CRITICAL:** If no track sections are found after parsing, announce: "The tracks file is empty or malformed. No tracks to implement." and halt.

3. **Continue:** Immediately proceed to the next step to select a track.

4. **Select Track:**

    - **If a track name was provided:**
      1. Perform an exact, case-insensitive match for the provided name against the track descriptions you parsed.
      2. If a unique match is found, confirm the selection with the user: "I found track '<track_description>'. Is this correct?"
      3. If no match is found, or if the match is ambiguous, inform the user and ask for clarification. Suggest the next available track as below.
    - **If no track name was provided (or if the previous step failed):**
      1. **Identify Next Track:** Find the first track in the parsed tracks file that is NOT marked as `[x] Completed`.
      2. **If a next track is found:**
          - Announce: "No track name provided. Automatically selecting the next incomplete track: '<track_description>'."
          - Proceed with this track.
      3. **If no incomplete tracks are found:**
          - Announce: "No incomplete tracks found in the tracks file. All tasks are completed!"
          - Halt the process and await further user instructions.

5. **Handle No Selection:** If no track is selected, inform the user and await further instructions.

---

## 3.0 TRACK IMPLEMENTATION

**PROTOCOL: Execute the selected track.**

1. **Announce Action:** Announce which track you are beginning to implement.

2. **Update Status to 'In Progress':**

    - Before beginning any work, you MUST update the status of the selected track in the **Tracks Registry** file.
    - Locate the selected registry entry in either `- [ ] **Track: ...**` or `## [ ] Track: ...` format, including `[~]` and `[x]` variants. Update only its status marker to `[~]`, preserving the entry format, link and other content.

3. **Load Track Context:**
    a. **Identify Track Folder:** From the tracks file, identify the track's folder link to get the `<track_id>`.
    b. **Read Files:** - **Track Context:** Using the **Universal File Resolution Protocol**, resolve and read the **Specification** and **Implementation Plan** for the selected track. - **Workflow:** Resolve **Workflow** (via the **Universal File Resolution Protocol** using the project's index file).
    c. **Error Handling:** If you fail to read any of these files, you MUST stop and inform the user of the error.
    d. **Activate Relevant Installed Skills:**
       - Check for skills available to the current platform, including project-local skills.
       - Check user-level skills available to the current platform.
       - If `conductor/skills/catalog.md` or a configured user catalog exists, read it as a recommendation catalog.
       - Based on the track's **Specification**, **Implementation Plan**, **Product Definition**, and catalog detection signals, determine whether any installed skills are relevant.
       - For every relevant installed skill, read its `SKILL.md` and explicitly apply its guidelines during task execution.
       - Do not download external skills during implementation unless the user explicitly asks.

4. **Execute Tasks and Update Track Plan:**
    a. **Announce:** State that you will now execute the tasks from the track's **Implementation Plan** by following the procedures in the **Workflow**.
    b. **Iterate Through Tasks and Subtasks:** You MUST loop through each parent task and each nested subtask in the track's **Implementation Plan** in the exact order they appear.
       - Parent tasks use `- [ ] Task: ...`, `- [~] Task: ...`, or `- [x] Task: ...`.
       - Subtasks use nested checkbox lines such as `- [ ] ...`, `- [~] ...`, or `- [x] ...` below a parent task.
       - If a parent task contains subtasks, implement and mark each subtask complete before marking the parent task complete.
       - A parent task with any `[ ]` or `[~]` subtask MUST remain incomplete, even if some parent-level code work has been done.
       - If a parent task is already `[x]` but contains incomplete subtasks, treat the parent as inconsistent and reopen it to `[~]` before continuing those subtasks.
    c. **Follow the Workflow:** Read and follow the project **Workflow** for implementation and testing. Update subtask status as work progresses; no individual subtask requires a code commit, plan-update commit, Git note, or SHA. Perform the task-level commit and record its SHA when the parent task is complete, according to the workflow.

5. **Finalize Track:**
    - After all parent tasks and all subtasks in the track's local **Implementation Plan** are completed, you MUST update the track's status in the **Tracks Registry**.
    - Locate the selected entry in either supported registry format and update only its status marker to `[x]`, preserving the format, link and other content.
    - **Commit Changes:** Stage the **Tracks Registry** file and commit with the message `chore(conductor): Mark track '<track_description>' as complete`.
    - Announce that the track is fully complete and the tracks file has been updated.

---

## 4.0 SYNCHRONIZE PROJECT DOCUMENTATION

**PROTOCOL: Update project-level documentation based on the completed track.**

1. **Execution Trigger:** This protocol MUST only be executed when a track has reached a `[x]` status in the tracks file. DO NOT execute this protocol for any other track status changes.

2. **Announce Synchronization:** Announce that you are now synchronizing the project-level documentation with the completed track's specifications.

3. **Load Track Specification:** Read the track's **Specification**.

4. **Load Project Documents:**

    - Resolve and read:
      - **Product Definition**
      - **Tech Stack**
      - **Product Guidelines**

5. **Analyze and Update:**
    a. **Analyze Specification:** Carefully analyze the **Specification** to identify any new features, changes in functionality, or updates to the technology stack.
    b. **Update Product Definition:**
    i. **Condition for Update:** Based on your analysis, you MUST determine if the completed feature or bug fix significantly impacts the description of the product itself.
    ii. **Propose and Confirm Changes:** If an update is needed, generate the proposed changes. Then, present them to the user for confirmation: > "Based on the completed track, I propose the following updates to the **Product Definition**:" > `diff
        > [Proposed changes here, ideally in a diff format]
        >` > "Do you approve these changes? (yes/no)"
    iii. **Action:** Only after receiving explicit user confirmation, perform the file edits to update the **Product Definition** file. Keep a record of whether this file was changed.
    c. **Update Tech Stack:**
    i. **Condition for Update:** Similarly, you MUST determine if significant changes in the technology stack are detected as a result of the completed track.
    ii. **Propose and Confirm Changes:** If an update is needed, generate the proposed changes. Then, present them to the user for confirmation: > "Based on the completed track, I propose the following updates to the **Tech Stack**:" > `diff
        > [Proposed changes here, ideally in a diff format]
        >` > "Do you approve these changes? (yes/no)"
    iii. **Action:** Only after receiving explicit user confirmation, perform the file edits to update the **Tech Stack** file. Keep a record of whether this file was changed.
    d. **Update Product Guidelines (Strictly Controlled):**
    i. **CRITICAL WARNING:** This file defines the core identity and communication style of the product. It should be modified with extreme caution and ONLY in cases of significant strategic shifts, such as a product rebrand or a fundamental change in user engagement philosophy. Routine feature updates or bug fixes should NOT trigger changes to this file.
    ii. **Condition for Update:** You may ONLY propose an update to this file if the track's **Specification** explicitly describes a change that directly impacts branding, voice, tone, or other core product guidelines.
    iii. **Propose and Confirm Changes:** If the conditions are met, you MUST generate the proposed changes and present them to the user with a clear warning: > "WARNING: The completed track suggests a change to the core **Product Guidelines**. This is an unusual step. Please review carefully:" > `diff
        > [Proposed changes here, ideally in a diff format]
        >` > "Do you approve these critical changes to the **Product Guidelines**? (yes/no)"
    iv. **Action:** Only after receiving explicit user confirmation, perform the file edits. Keep a record of whether this file was changed.

6. **Final Report:** Announce the completion of the synchronization process and provide a summary of the actions taken.
    - **Construct the Message:** Based on the records of which files were changed, construct a summary message.
    - **Commit Changes:**
      - If any files were changed (**Product Definition**, **Tech Stack**, or **Product Guidelines**), you MUST stage them and commit them.
      - **Commit Message:** `docs(conductor): Synchronize docs for track '<track_description>'`
    - **Example (if Product Definition was changed, but others were not):**
      > "Documentation synchronization is complete.
      >
      > - **Changes made to Product Definition:** The user-facing description of the product was updated to include the new feature.
      > - **No changes needed for Tech Stack:** The technology stack was not affected.
      > - **No changes needed for Product Guidelines:** Core product guidelines remain unchanged."
    - **Example (if no files were changed):**
      > "Documentation synchronization is complete. No updates were necessary for project documents based on the completed track."

---

## 5.0 TRACK CLEANUP

**PROTOCOL: Offer to archive or delete the completed track.**

1. **Execution Trigger:** This protocol MUST only be executed after the current track has been successfully implemented and the `SYNCHRONIZE PROJECT DOCUMENTATION` step is complete.

2. **Ask for User Choice:** You MUST prompt the user with the available options for the completed track.

    > "Track '<track_description>' is now complete. What would you like to do?
    > A. **Review:** Run `$conductor-review` to verify changes before finalizing.
    > B. **Archive:** Move the track's folder to `conductor/archive/` and remove it from the tracks file.
    > C. **Delete:** Permanently delete the track's folder and remove it from the tracks file.
    > D. **Skip:** Do nothing and leave it in the tracks file.
    > Please enter the letter of your choice (A, B, C, or D)."

3. **Handle User Response:**
    - **If user chooses "A" (Review):**
      - If the user requested a review or selects this option, invoke the platform review workflow directly when available; otherwise explain how to start it. Do not request a second confirmation for an already authorized review. Archive or delete only after an explicit choice.
    - **If user chooses "B" (Archive):**
      i. **Create Archive Directory:** Check for the existence of `conductor/archive/`. If it does not exist, create it.
      ii. **Archive Track Folder:** Move the track's folder from its current location (resolved via the **Tracks Directory**) to `conductor/archive/<track_id>`.
      iii. **Remove from Tracks File:** Read the content of the **Tracks Registry** file, remove the entire section for the completed track (the part that starts with `---` and contains the track description), and write the modified content back to the file.
      iv. **Commit Changes:** Stage the **Tracks Registry** file and `conductor/archive/`. Commit with the message `chore(conductor): Archive track '<track_description>'`.
      v. **Announce Success:** Announce: "Track '<track_description>' has been successfully archived."
    - **If user chooses "C" (Delete):**
      i. **CRITICAL WARNING:** Before proceeding, you MUST ask for a final confirmation due to the irreversible nature of the action. > "WARNING: This will permanently delete the track folder and all its contents. This action cannot be undone. Are you sure you want to proceed? (yes/no)"
      ii. **Handle Confirmation:** - **If 'yes'**:
      a. **Delete Track Folder:** Resolve the **Tracks Directory** and permanently delete the track's folder from `<Tracks Directory>/<track_id>`.
      b. **Remove from Tracks File:** Read the content of the **Tracks Registry** file, remove the entire section for the completed track, and write the modified content back to the file.
      c. **Commit Changes:** Stage the **Tracks Registry** file and the deletion of the track directory. Commit with the message `chore(conductor): Delete track '<track_description>'`.
      d. **Announce Success:** Announce: "Track '<track_description>' has been permanently deleted." - **If 'no' (or anything else)**:
      a. **Announce Cancellation:** Announce: "Deletion cancelled. The track has not been changed."
    - **If user chooses "D" (Skip) or provides any other input:**
      - Announce: "Okay, the completed track will remain in your tracks file for now."
