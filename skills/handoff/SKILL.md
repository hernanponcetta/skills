---
name: handoff
description: Write a plain-language handoff, status, or "where I left off" note to a file so the next person (or future you) can pick the work up cold. Use when the user asks for a handoff note, end-of-day summary, status write-up, session summary, "write a summary to a file", "I'll continue tomorrow", or any wrap-up document that captures what's done, what's pending, and next steps. Not for formal reports, Jira descriptions, or MR descriptions.
---

# Handoff notes

Write a short file that lets a teammate, or the user tomorrow, resume the work
without re-reading the whole session. The reader is a competent colleague who
has not been watching. Write for them.

## Voice

Plain language, like one human talking to another. This is the whole point of
the note, so hold the line on it:

- No jargon, no ceremony. If a term only makes sense from inside this session,
  explain it in a few plain words or drop it.
- Say what a thing _means_ for the work, not just its name. "Nothing fills the
  shop yet" beats "the producer is unimplemented".
- Short sentences. Cut hedging and filler. A paragraph that doesn't help the
  reader act doesn't belong.
- Explain the _why_ behind anything non-obvious, briefly, so the reader isn't
  left guessing at a decision.

## What goes in

Adapt to the work, but a good note almost always has:

1. **A one-line header**: date and the branch/area in play.
2. **What I did**: the real changes, in plain terms. Include concrete anchors a
   reader can act on (commit id, branch name, whether it's pushed, test status).
3. **What's pending or missing**: the gaps, and what each one _means_ in
   practice. Lead with the biggest one.
4. **The open decision, if there is one**: the single question that blocks the
   next move, with the options and who can answer it. If progress is gated on a
   call the user or team must make, name it plainly instead of burying it.
5. **Next steps**: a few numbered, concrete actions.
6. **Pointers**: related files left in the tree, and whether they're committed.

Drop any section that doesn't apply rather than padding it.

## Rules

- **Only facts from the session.** Commit ids, branch names, test results, file
  paths: take them from what actually happened, never invent or guess. If you're
  unsure a fact is right, check it (e.g. `git log -1`, re-run the test) before
  writing it down.
- **Durable location.** Write to a `handoff/` folder in the repo (create it if
  it's missing), or wherever the user says, never the scratchpad, which gets
  cleared. Name the file with the topic and a human-readable timestamp, e.g.
  `handoff/<topic>-2026-12-04-1530.md`. Give the user the full path.
- **Say if it's uncommitted.** A fresh note is an untracked file; tell the user
  it will show in `git status` and isn't part of any commit, so they decide
  whether to keep or delete it.
- **No dashes as separators in prose** (repo convention): use headings, colons,
  and blank lines. Markdown bullet and numbered lists are fine.
- **Report status straight.** If tests failed, a step was skipped, or a result
  is unverified, say so. A note that reads "done!" when it isn't sends the
  reader down a false trail.
- Keep it short. A handoff note is a map, not the territory. If it's growing
  long, you're copying the work into it instead of pointing at the work.
