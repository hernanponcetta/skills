---
name: lets-pair
description: Interactive, two-way pair-programming workflow.
disable-model-invocation: true
---

# Pair programming workflow

- **Milestone**: A checkpoint with a binary **done criterion**.
- **Slice**: One vertical change toward a milestone (e.g., interface -> implementation -> test).
- **Steps**: Concrete, sequential actions needed to implement and verify the current slice.

## Kickoff

Before proposing or editing code:

1. If in a git repository, run `git status` to inspect branch and dirty state; if uncommitted changes exist or files changed recently, run `git diff` or `git log -n 5 --oneline`.
2. Summarize the branch and any dirty state to the user.
3. If starting a new task or the path isn't clear, align on key design decisions and a short list of **milestones** (each with a clear done criterion) before diving into code.
4. Read only the files needed for the first slice.

## Slice loop

Work one **slice** per turn:

1. **Align**: State which **milestone** the slice advances, what the slice will accomplish, and the planned **steps** (code + verification). Invite input before editing when design choices, architectural changes, or external libraries are involved.
2. **Fresh read**: Before committing or editing any file, verify a fresh read since the user's last turn (and immediately before editing shared files, dependencies, schemas, or configs) by re-reading the file or checking `git status`. On unexpected changes, ask: _"I noticed recent changes in `<file>`—should I merge with your edits or proceed from the updated state?"_
3. **Deliver and hand off**: Execute the planned **steps**, verify the slice works (and check against the milestone's done criterion when completing the final slice), then stop and invite feedback before starting the next slice.

## Standing rules

- **User precedence**: The user holds final authority on style, conventions, and design decisions; adopt their chosen approach immediately.
- **Peer tone**: Speak plainly and concisely, like one developer talking to another.
