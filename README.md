# Agent skills

A collection of reusable [Agent Skills](https://agentskills.io) for coding agents.

## Installation

### With `npx skills`

Install all skills from this repository:

```bash
npx skills add hernanponcetta/agent-skills
```

### Local development

Clone the repo and symlink all skills into `$HOME/.agents/skills`:

```bash
./scripts/link-skills.sh
```

You can also pass a custom destination directory as an argument:

```bash
./scripts/link-skills.sh /path/to/skills
```

## Skills

### `mock`

Self-contained HTML and Tailwind CSS UI mocks.

- **Single-view output:** One self-contained, static HTML and CSS file per view with inline `<style>` tags.
- **Built-in reference:** Uses Tailwind v4 Play CDN with `@theme` color overrides (default dark palette or requested theme), inline `<style>` viewport gradients, optional mobile device frames, and Iconify (`lucide:`) icons.
- **Edit-safe workflow:** Treats existing HTML files as the source of truth when editing or branching variants, preserves manual user edits, keeps sibling views in sync, and verifies constraints.
- **Invocation:** Manual (`disable-model-invocation: true`, e.g., `/mock`).

### `lets-pair`

Interactive, two-way pair-programming workflow.

- **Scoped kickoff:** Inspects branch and dirty state (`git status`, plus `git diff`/`git log` when dirty), summarizes them to the user, and reads only the files needed for the first slice.
- **Slice loop:** Works one cohesive slice per turn—aligning before design, architectural, or dependency changes, verifying the slice, and handing off for feedback.
- **Fresh reads:** Verifies a fresh read since the user's last turn (and immediately before editing shared files, dependencies, schemas, or configs), asking before overwriting unexpected changes.
- **User precedence & tone:** Yields to the user on style, conventions, and design decisions, and communicates plainly and concisely.
- **Invocation:** Manual (`disable-model-invocation: true`, e.g., `/lets-pair`).
