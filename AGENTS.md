# AGENTS.md

## Repository shape
- This is a collection of agent skills, not an application. An installable skill is an immediate `skills/<name>/` directory containing `SKILL.md` with YAML frontmatter (`name` and `description`).
- `scripts/link-skills.sh` is the installer. It discovers only `skills/*/SKILL.md` and names each link after its skill directory; nested skills or differently named entry files are ignored.

## Install and verify
- Run `./scripts/link-skills.sh` to symlink every skill into `$HOME/.agents/skills`, or `./scripts/link-skills.sh <target-dir>` to use another destination. Skills are linked, not copied, so edits in this checkout immediately affect linked skills.
- The installer skips an existing non-symlink destination rather than overwriting it; check its output for `Skipping` messages.
- There is no build, lint, or automated test setup. After changing the installer, run `bash -n scripts/link-skills.sh` and test it with an explicit temporary target directory, not the default user skill directory.
