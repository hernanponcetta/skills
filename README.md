# agent-skills

A collection of reusable [Agent Skills](https://agentskills.io) for coding agents.

## Installation

### With `npx skills`

Install all skills from this repository:

```bash
npx skills add hernanponcetta/agent-skills
```

Install a specific skill:

```bash
npx skills add hernanponcetta/agent-skills --skill mock
npx skills add hernanponcetta/agent-skills --skill pair
```

Add `-g` (or `--global`) to install globally instead of only in the current project:

```bash
npx skills add hernanponcetta/agent-skills -g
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

### `mock` ([SKILL.md](skills/mock/SKILL.md))

Generates and updates self-contained UI mocks for desktop, mobile, or web apps using HTML and Tailwind CSS.

- **Single-screen output:** One standalone HTML file per view with no external JS frameworks, separate CSS files, or interactive logic.
- **Built-in setup:** Uses Tailwind v4 Play CDN, inline `<style>` tags for viewport gradients and `@theme` tokens, and Iconify (`lucide:`) icons.
- **Edit-safe:** Reads existing mock files before editing or creating variants so manual user adjustments and visual styles are preserved.
- **Invocation:** Manual (`disable-model-invocation: true`, e.g., `/mock`).

### `pair` ([SKILL.md](skills/pair/SKILL.md))

Guides interactive, two-way pair-programming sessions instead of autonomous one-shot execution.

- **Context-first kickoff:** Inspects `git status`, recent diffs/commits, and project layout before writing or proposing code.
- **Thin vertical slices:** Delivers small discrete increments and pauses for feedback rather than writing large blocks solo.
- **Style deference:** Matches existing codebase idioms and yields to the user on architectural and style choices.
- **Concurrency checks:** Checks `git status` and re-reads target files before editing so simultaneous user edits are never overwritten.
- **Invocation:** Manual (`disable-model-invocation: true`, e.g., `/pair`).
