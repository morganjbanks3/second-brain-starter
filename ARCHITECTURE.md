# Architecture

Five layers. Each one exists because something broke without it.

```
 you ── Claude Code session ── reads ──▶ agent/CLAUDE.md   (rules, every session)
                │                         Brain/NOW.md     (state, every session)
                │
                ├─ on demand ──▶ VAULT-INDEX · Active Priorities · Decisions · Watchlist · notes
                ├─ writes ────▶ daily note · board · notes · Lessons
                └─ skills ────▶ /sync-brain  /eod  /next  /morning

 Vault Sync (every 15 min) ── commit ▶ pull --rebase ▶ push ──▶ private GitHub repo ◀── phone (Obsidian Git)
                                                                    ▲
                                       auto-merge Action ── merges claude/* branches from cloud sessions
```

## 1. The boot config: rules, small, loaded every session

`agent/CLAUDE.md`. The operating rules and nothing else. Keep it under about 15 KB. When a rule
needs a story (the date it was set, what broke), the story goes in `agent/Boot History.md`,
which is linked but never loaded. A config that grows past what fits in attention gets
followed less, not more.

## 2. NOW.md: state, regenerated, read every session

One page under 80 lines: the scoreboard, who is waiting on whom, today's deadlines, open
branches. Generated, never hand-edited, and stamped with the time. A stale stamp means read
the live sources instead. Start with the agent writing it during `/sync-brain`; once the
pattern settles, make a scheduled script generate it hourly from live sources.

Rules and state are separate on purpose: rules change rarely and deliberately; state changes
hourly and should never be trusted from memory.

## 3. The vault: memory, read on demand

- **VAULT-INDEX.md**: who you are, your people, your projects, the note-writing rules.
- **Active Priorities.md**: the one board. Every item has a **Who's waiting** and a
  **`Close when:`** line, a one-command check that proves it is done. Grep it; never load it
  whole once it is long.
- **Decisions.md**: append-only. Every settled question with its reasoning and the trigger
  that would reopen it. Grep before adding anything to the board, so nothing gets re-argued.
- **Watchlist.md**: everything waiting on an outside person, with a nudge date. A prose
  "keep an eye on X" is not a watch; a row is.
- **Daily notes**: one per day. Every session appends; nobody overwrites. Git merges them as a
  union, so two sessions writing the same day keep both.
- **Lessons.md**: every correction you give the agent, so it isn't given twice.
- **Folder indexes**: each folder has an index note. Change a note, update its index.

## 4. Skills: routines with one shape

A routine you say often in different words becomes a skill with a fixed procedure and a fixed
report: `/sync-brain` (save everything), `/eod` (end of day plus a message to tomorrow),
`/next` (three sized options for what to do now), `/morning` (the brief), `/weekly` (the
review), `/scout` (find the next skill, connector or automation worth adding).

The system grows itself: `/scout` reads the daily notes for work done by hand three or more
times and proposes a skill or automation for it, and the Task Queue gives idle sessions
something useful to do. Every proposal needs a yes, and every yes or no lands in Decisions.md.

## 5. Sync: nothing lives on one device

- **Vault Sync**: a scheduled job, every 15 minutes: commit local changes, pull with rebase,
  push. On failure it drops a file on the desktop that cannot be missed. A silent sync failure
  is the worst outcome: the vault looks fine and quietly diverges.
- **Phone**: Obsidian with the Git plugin. The phone's `.obsidian/` UI state is gitignored so
  the phone never has its own commits to conflict.
- **auto-merge Action**: cloud and phone Claude sessions push `claude/*` branches; the Action
  merges the clean ones and holds any that conflict or touch the Action or permissions.

## The rules that matter most

These carried the most weight in practice:

1. **Evidence over memory.** Never state a status, balance or number from a note. Read the live
   source in the same reply.
2. **Search before asking.** The vault is your memory. A question you already answered is a
   failure.
3. **Who's waiting.** Every project names a person and a date. Quiet drift is the failure mode.
4. **Decide and apply in the same pass.** A decision that changes a sheet or a config is written
   there now, or marked `RECORDED, NOT APPLIED` with the place it still needs to go.
5. **Leave nothing stranded.** Every session ends committed and pushed, and says so.
6. **One mission.** When projects compete, the boot config names which one wins.

## Lessons that shaped the design

- A pull-only sync left laptop notes uncommitted, and a dirty tree then blocked the pull. Sync
  must commit, pull and push.
- Tracking the phone's Obsidian settings in git made every phone sync a merge, and one merge
  silently reverted an evening of work. Ignore `.obsidian/` UI state.
- On Windows, "run whether logged on or not" can't reach the stored GitHub token, so the push
  fails silently. Run as the logged-in user, hidden through `run-hidden.vbs`.
- Registering a Windows task from an administrator PowerShell locks later sessions out of
  fixing it. Register from a normal one.
- A 43 KB boot config was followed worse than a 15 KB one. Keep rules short; move stories out.
- Several sessions run at once. Fetch before editing a shared note and again before committing.
