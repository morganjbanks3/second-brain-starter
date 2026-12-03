# Second Brain Starter

An Obsidian vault plus a Claude Code agent that works as a chief of staff: it remembers what you
told it, keeps one board of open work, tracks who is waiting on whom, writes a daily log, and
syncs everything to a private GitHub repo so your laptop and phone always match.

This is a template. It holds the architecture, not anyone's data. Your agent builds your version
from your answers.

## Setup, in three steps

1. **Install the tools** (about 20 minutes, once):
   - [Obsidian](https://obsidian.md) (free)
   - [Git](https://git-scm.com/downloads) and a free [GitHub](https://github.com) account
   - [Claude Code](https://claude.com/claude-code): the desktop app or the terminal CLI. It needs
     a paid Claude plan (Pro or Max).
2. **Get a copy of this repo** on your computer. Easiest: on GitHub, click **Use this template**
   (or **Fork**), make it **private**, then clone it. Or download the ZIP and unzip it into a
   folder such as `Documents/Brain`.
3. **Open that folder in Claude Code and say:**

   > Read SETUP.md and set me up.

The agent interviews you first ([QUESTIONNAIRE.md](QUESTIONNAIRE.md), about 30 to 45 minutes,
in short rounds), shows you the plan, and builds nothing until you say go. Then it writes your
boot config, your vault, your skills and your sync job.

It doesn't stop at an empty system. Before it hands over, it:
- **seeds your board and watchlist** from what you told it, so day one isn't a blank page;
- **scouts for skills and connectors** that fit your work and proposes the best three;
- **proposes five automations** from [AUTOMATIONS.md](AUTOMATIONS.md) matched to your answers
  (morning brief, inbox triage, meeting prep, follow-up queue, month-end close and more), and
  builds the ones you approve;
- **does one real task** from your new Task Queue so you see output on day one, and writes a
  first-week plan.

Nothing gets installed, connected, scheduled or sent without your yes.

## What you end up with

| Piece | What it does |
|---|---|
| `Brain/` | Your Obsidian vault. One folder per area of your life or work. |
| `agent/CLAUDE.md` | The boot config: the rules your agent reads every session. |
| `Brain/VAULT-INDEX.md` | Who you are, your people, your projects, how notes are written. |
| `Brain/Active Priorities.md` | The one board. Every item names who is waiting and how to tell it is done. |
| `Brain/09 - Resources/Decisions.md` | Settled questions, so nothing gets re-argued. |
| `Brain/09 - Resources/Watchlist.md` | Everything waiting on another person, with a nudge date. |
| `Brain/01 - Daily Notes/` | One log per day, appended by every session. |
| `Brain/09 - Resources/Task Queue.md` | Work the agent can do while you're busy. |
| Skills: `/morning`, `/next`, `/sync-brain`, `/eod`, `/weekly`, `/scout` | One-word commands for the routines. `/scout` finds new skills, connectors and automations for you. |
| Vault Sync | A scheduled job that commits and pushes the vault every 15 minutes. |

Read [ARCHITECTURE.md](ARCHITECTURE.md) for how the pieces fit and why each one exists.
