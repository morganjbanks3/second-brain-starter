---
name: sync-brain
description: Save everything in one pass: fetch and reconcile branches, sweep the inbox, reconcile Active Priorities and the Watchlist, append today's daily note, regenerate NOW.md, commit and push, then report in one screen. Use when {{NAME}} says "sync brain", "sweep", "save everything", or invokes /sync-brain. Not for end of day; that is /eod, which includes this.
---

# Sync brain

The rules live in `agent/CLAUDE.md`. This is the procedure that applies them, in a fixed order.
Repo: `{{REPO_PATH}}`.

## Before anything

Read the local time. `git fetch --all --prune` and `git branch -a`. Any `origin/claude/*`
branch or anything ahead of `main` is reconciled now (read every line it changes in a daily note
or `Active Priorities`), then the remote branch is deleted.

## The steps, in order

1. **Pull.** `git pull --rebase origin main`. Resolve any conflict here; never leave it. Say what
   came in, or "nothing".
2. **Inbox.** Every line in `00 - Inbox/` is filed to its note, turned into a board item, or left
   with a reason. "nothing" if empty.
3. **Active Priorities.** Close what closed (run the `Close when:` check; don't trust memory),
   add what opened, grep `Decisions.md` before adding. Every new item: who's waiting, and
   `Close when:`.
4. **Watchlist.** Flag rows past their nudge date. Check the ones that have a live source
   (email search) and resolve what resolved.
5. **Daily note.** Append this session as `### Session N` and add its Index line. Update the
   index of any folder touched.
6. **NOW.md.** Regenerate it from the live sources: scoreboard, Watchlist, what's waiting on
   {{NAME}}, today's deadlines, open branches. Stamp `Generated:`. Under 80 lines.
7. **Commit and push.** `git fetch` again first (other sessions). `git add -A`, commit
   `MM/DD: <what changed and why>`, `pull --rebase`, `push`, then `git status -sb`.
   `main...origin/main` with nothing after it is the pass.

## The report

One screen. One line per step, "nothing" where the step found nothing; a silent step reads as a
skipped step. Then one line on anything still not synced anywhere. End with the lines that need
{{NAME}}'s decision, if any. Never report a sweep that wasn't performed: read `git status -sb`
in the same reply as the claim.
