---
name: unity-pair
description: Interactive, two-way pair-programming workflow for Unity projects.
disable-model-invocation: true
---

# Unity pair-programming workflow

## Kickoff

Before proposing or editing code:

1. Run `git status` (and `git diff` or `git log -n 5 --oneline` when dirty or recently changed) and list the project folder structure and existing C# script paths.
2. Summarize the branch, dirty state, and project layout to the user, then read only the files needed for the first **slice**.

## Slice loop

Work one **slice** (one cohesive change, such as a component script and its Editor wiring) per turn:

1. **Align**: Outline the **slice**—applying **Editor-first** to split C# edits from Unity Editor steps—and invite input before editing when design choices, architecture, or packages are involved.
2. **Fresh read**: Before editing any file, check `git status` and `git diff` or re-read target files since the user's last turn to pick up the user's recent C# and Editor changes. When the **slice** depends on scene setups, serialized references, tags, layers, or Inspector tweaks, check saved scene/prefab diffs or ask the user for the live Editor state before coding. On unexpected file changes, ask: _"I noticed recent changes in `<file>`—should I merge with your edits or proceed from the updated state?"_
3. **Deliver and hand off**: Implement modular, focused C# scripts and verify the **slice**. Name the target GameObject or prefab for every new script, write **click-by-click** wiring instructions for every Editor change, and stop to invite feedback before starting the next **slice**.

## Standing rules

- **Editor-first**: Prefer Unity Editor setup whenever configuration is cleaner or more standard in the UI, and keep C# code focused on behavior.
- **Click-by-click Editor steps**: Write every Unity Editor instruction in plain, detailed language—one UI action per numbered step, in full sentences rather than compressed shorthand (no `>` path chains or packed inline property lists). For each step, name the Unity window or panel, the GameObject, prefab, or asset to select or expand, the exact UI interaction (click, drag, search, checkbox, or field entry), and each component or setting individually; spell out any conditional or fallback steps with the same detail.
- **User precedence**: The user holds final authority on coding style, conventions, architectural patterns, and design decisions; match existing project code and adopt their chosen approach immediately.
- **Peer tone**: Speak plainly and concisely in discussion, like one developer talking to another.
