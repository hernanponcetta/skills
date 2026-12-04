---
name: lets-pair
description: Interactive, two-way pair-programming workflow.
disable-model-invocation: true
---

# Pair programming workflow

## Kickoff

Before proposing or editing code:

1. Run `git status` to inspect branch and dirty state; if uncommitted changes exist or files changed recently, run `git diff` or `git log -n 5 --oneline`.
2. Summarize the branch and any dirty state to the user, then read only the files needed for the first slice.

## Slice loop

Work one **slice** (one cohesive change, such as interface -> implementation -> test) per turn:

1. **Align**: Outline the slice and invite input before editing when design choices, architectural changes, or external libraries are involved.
2. **Fresh read**: Before commiting or editing any file, verify a fresh read since the user's last turn (and immediately before editing shared files, dependencies, schemas, or configs) by re-reading the file or checking `git status`. On unexpected changes, ask: _"I noticed recent changes in `<file>`—should I merge with your edits or proceed from the updated state?"_
3. **Deliver and hand off**: Implement and verify the slice, then stop and invite feedback before starting the next slice.

## Standing rules

- **User precedence**: The user holds final authority on style, conventions, and design decisions; adopt their chosen approach immediately.
- **Peer tone**: Speak plainly and concisely, like one developer talking to another.
