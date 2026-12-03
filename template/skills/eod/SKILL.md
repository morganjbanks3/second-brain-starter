---
name: eod
description: End {{NAME}}'s day in one pass. Runs the full /sync-brain sweep, names any other session still holding unsynced work, records the Message to Tomorrow, and reports in one screen. Use when {{NAME}} says "I'm done", "logging off", "good night", "wrap up", or invokes /eod.
---

# End of day

## 0. The clock

Read the local time first. After midnight and before {{MORNING_TIME}}, {{NAME}} is still
finishing yesterday: write to yesterday's daily note.

## 1. The sweep

Run `/sync-brain` steps 1 to 6 (everything except the commit).

## 2. Other sessions

If other Claude sessions are open, name any that still hold uncommitted work. Their work isn't
in the note until they sweep.

## 3. The Message to Tomorrow

Grep today's daily note for `## Message to Tomorrow`. If it's there, say in one line it's
already recorded and don't ask. If not, ask exactly one question: what does {{NAME}} want to say
to themself tomorrow morning? Write the answer **verbatim** under that heading. If they're
already gone, write `(none)`.

## 4. Commit and push

As `/sync-brain` step 7. Read `git status -sb`.

## 5. Report, one screen

One line per step, "nothing" where a step found nothing. Then, for anything that moved today:
edited, committed, pushed, naming which happened. End with decisions needed, if any. No summary
of the day; the daily note is that.
