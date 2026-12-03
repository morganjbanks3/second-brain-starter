# SETUP: instructions for the agent

You are setting up a personal operating system for the person in front of you: an Obsidian
vault, a boot config you will follow in every future session, a few skills, and a sync job.
Everything in `template/` is a pattern with `{{PLACEHOLDERS}}`. You fill them from the
person's answers. You never invent facts about them.

Read [ARCHITECTURE.md](ARCHITECTURE.md) first so you know why each piece exists.

## Ground rules for the setup

- **Questionnaire first.** Build nothing until the interview is done and the plan is approved.
- **One round at a time.** Ask one round of [QUESTIONNAIRE.md](QUESTIONNAIRE.md) per message.
- **Teach as you go.** The person may be new to the terminal, git and Obsidian. Before asking
  them to run anything, say in one sentence what it is and what success looks like. One command
  at a time, then wait.
- **Do it yourself.** Run every command you can. Hand over only what needs their hands: a
  sign-in, a password, a click in a settings screen, a decision.
- **Never handle a secret.** Passwords, tokens and keys go into the person's own sign-in flows
  or environment variables, never into chat or a file.
- **Respect the boundary.** If Round 1 named confidential work material, it never enters the
  vault, even as an example during setup.

## Step 1: The interview

Run [QUESTIONNAIRE.md](QUESTIONNAIRE.md), Rounds 1 to 7. Round 6 is optional; offer to skip it.
Round 7 (quick wins) is not optional: it drives the first week.

## Step 2: The plan

Show one screen:
- The folders you will create (numbered `00` to `09`, their areas in the middle).
- The Mission line and the scoreboard number, in their words.
- The boundary rule, verbatim.
- The skills you will install and what each word triggers.
- The sync setup for their computer and phone.
- Every default you chose for a skipped answer.
- **Day-one wins:** the five automations from [AUTOMATIONS.md](AUTOMATIONS.md) that fit their
  answers best (Rounds 2, 5 and 7), one line each on what it does for *them*. These are
  proposals; each gets its own yes in Step 10.

Wait for "go". Adjust and re-show if they change anything.

## Step 3: Build the vault

1. Create `Brain/` with these folders:
   - `00 - Inbox`, `01 - Daily Notes`, one folder per area from Q5 numbered from `02`,
     `08 - Archive`, `09 - Resources` (renumber the middle as needed; keep Inbox, Daily Notes,
     Archive and Resources at their numbers).
2. Copy `template/Brain/` into `Brain/` and fill every `{{PLACEHOLDER}}`:
   - `VAULT-INDEX.md`, `Active Priorities.md`, `NOW.md`
   - `09 - Resources/Decisions.md`, `Watchlist.md`, `Lessons.md`, `Daily Note Template.md`,
     `Morning Brief.md`, `Task Queue.md`
   - Seed the board and Watchlist from the interview: every "who's waiting" answer (Q11) that
     names a real deadline becomes an `Active Priorities` item, and every "waiting on someone"
     becomes a Watchlist row. The vault should not open empty.
3. In each area folder, write a folder index note named after the folder (`type: index`) and,
   for each active area, a first note with its "Who's waiting" line from Q11.
4. Write one note per person from Q9 in the right folder (`People/` under the personal folder
   is fine), and a Job note in `09 - Resources/Jobs/` for each routine from Q20.
5. Save the raw answers to `09 - Resources/Setup Answers.md`.
6. Create today's daily note from the template, with a first session entry: "Vault set up."

## Step 4: The boot config

1. Copy `template/agent/CLAUDE.md` to `agent/CLAUDE.md` and fill it. Keep every rule; reword
   only to fit the person. Rules marked `{{IF ...}}` are kept or dropped by the answer named.
2. Replace the root `CLAUDE.md` of this repo with `template/ROOT-CLAUDE.md`, filled. After
   this, every session boots from `agent/CLAUDE.md`.
3. Copy `template/agent/Boot History.md` and log the setup as its first entry.

## Step 5: Skills

Copy each folder in `template/skills/` to the person's user skills folder
(`~/.claude/skills/` on Mac, `%USERPROFILE%\.claude\skills\` on Windows), filling placeholders.
Say what each one does in one line.

## Step 6: Git and GitHub

1. Check `git --version`. If missing, walk them through installing it.
2. If this folder is not yet their own private GitHub repo, create one with them:
   `gh repo create <name> --private --source . --push` (install the GitHub CLI `gh` first and
   have them run `gh auth login` themselves), or through the GitHub website.
3. Remove anything from the starter that their vault doesn't need: `QUESTIONNAIRE.md`,
   `SETUP.md` and `AUTOMATIONS.md` move to `Brain/08 - Archive/Setup/` (`/scout` reads the
   catalog there later); `template/` is deleted once everything is filled. Do this after
   Step 10, not before.
4. Commit: `Set up the vault and boot config`. Push. Show `git status -sb`.

## Step 7: Sync

- **Windows:** `scripts/windows/vault-sync.ps1` runs every 15 minutes through Task Scheduler,
  launched through `run-hidden.vbs` so no window flashes. Register it with
  `scripts/windows/register-vault-sync.ps1` from a normal (not administrator) PowerShell.
  Prove it: run the task once, its last result is 0, and `agent/vault-sync.log` gained a line.
- **Mac:** `scripts/mac/vault-sync.sh` runs every 15 minutes through launchd. Install with
  `scripts/mac/install-vault-sync.sh`. Prove it the same way.
- **Phone:** Obsidian mobile plus the community **Git** plugin (iPhone and Android), or
  Working Copy on iPhone. Walk them through it after the laptop sync works. The phone pulls
  before editing and pushes after.
- **Cloud and phone Claude sessions** push to `claude/*` branches. `.github/workflows/auto-merge.yml`
  merges clean ones into `main`. It is already in this repo; it runs once the repo is on GitHub.

## Step 8: Obsidian

Have them open Obsidian, choose **Open folder as vault**, and pick `Brain/`. Show them the
daily note and VAULT-INDEX. Suggest two settings: Files and links → "New link format: shortest
path when possible"; Daily notes core plugin → folder `01 - Daily Notes`, format `YYYY-MM-DD`.

## Step 9: Connectors

From Q18: propose the Claude connectors that match their tools (Gmail or Outlook, Google
Calendar, Google Drive, and anything else they named). One line each on what it unlocks, e.g.
"Calendar: the morning brief knows your day; meeting prep runs before each call." They connect
them in the Claude app (Settings → Connectors); you never handle the sign-in. Most day-one wins
need email and calendar, so this step comes before Step 10.

## Step 10: Scout and the first week

1. **Run `/scout`** (it is installed in Step 5). On a fresh vault it leans on the interview
   instead of daily notes: inventory skills, connectors and scheduled jobs; run
   `npx skills find <topic>` for each area and each Round 7 answer; read any promising skill's
   SKILL.md before suggesting it. Propose at most three skills or connectors, each with why,
   cost and risk.
2. **Build the day-one wins they approved**, one at a time, from AUTOMATIONS.md. Prove each
   fires (a test run, a log line, a daily-note line) before starting the next.
3. **Fill the Task Queue** with three to five unattended tasks from their answers (importing
   old notes, person notes, Job notes, a research brief on their top priority).
4. **Do one task now**, the most useful one that fits in 15 minutes, so they see the system
   produce something real on day one.
5. **Write a First Week plan** to the daily note: day 1 morning brief, day 2 inbox triage
   trial, day 3 a Task Queue item, day 5 the first `/weekly`, plus the date for the next `/scout`.

Record every yes and no in `Decisions.md`.

## Step 11: Hand-off

Tell them, in under twelve lines: the words that matter (`good morning`, `what's next`,
`sync brain`, `weekly review`, `scout`, `I'm done`), where the board is, what is now running on
its own, and that the first week will need a few corrections, which the agent folds into
`Lessons.md`. Then run `/sync-brain`.
