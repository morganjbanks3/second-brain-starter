---
name: scout
description: Find what would make {{NAME}}'s agent more useful. Inventories installed skills, connectors and scheduled jobs, searches for skills and connectors that fit the work in the vault, reads recent daily notes for repeated work, and proposes at most three additions (a skill, a connector, an automation or a task), each with what it unlocks and its cost. Installs nothing without a yes. Use when {{NAME}} says "scout", "what could you do for me", "find me a skill", "what should we automate", or invokes /scout. Also runs as the last step of setup and weekly inside /weekly.
---

# Scout

The point: {{NAME}} shouldn't have to know what's possible. I look, then propose a short list.

## 1. Inventory what's here

- **Skills:** list `~/.claude/skills/` (Windows: `%USERPROFILE%\.claude\skills\`) and any
  plugin skills in this session. One line each on what it's for.
- **Connectors:** which are connected in this session (email, calendar, Drive, others) and which
  are listed but not authorized.
- **Scheduled jobs:** OS tasks (`Get-ScheduledTask` on Windows, `launchctl list | grep brain`
  on Mac) and any Claude scheduled tasks. For each: last run and result.
- **Automations already chosen:** grep `Brain/09 - Resources/Decisions.md` for "automation"
  and "skill" so nothing rejected gets proposed again.

## 2. Find where time goes

- Read the last 7 to 14 daily notes. Note anything done **three or more times** by hand, anything
  that got forgotten, anything that waited on a lookup.
- Grep `Active Priorities.md` for items stale 14+ days and Watchlist rows past their nudge.
- Read `Brain/09 - Resources/Setup Answers.md` Round 7 (time drains) if it exists.

## 3. Search for matches

- **Skills:** `npx skills find <topic>` for each area and each repeated task (browse
  https://skills.sh). Prefer skills with many installs from known publishers. Read a skill's
  SKILL.md before recommending it; never recommend one unread.
- **Connectors:** check the Claude connector directory for their tools (from Setup Answers Q18).
- **Automations:** match repeated work against `AUTOMATIONS.md` in the repo root (or
  `08 - Archive/Setup/AUTOMATIONS.md` after setup).
- **Build it ourselves:** if nothing fits and the task repeats, a custom skill is a 20-minute
  job; say so.

## 4. Propose, at most three

For each, one block:

```
**<name>** (skill | connector | automation | task)
Why you: <the repeated work or gap it fixes, with the daily-note evidence>
What it does: <one line>
Cost: <free | $/month | minutes of setup | usage>
Risk: <what it can touch; anything near the boundary rule>
```

Rank by time saved per week. Then ask which, if any, to set up. Install, connect or schedule only
on a yes, one at a time, and prove each works (a test run, a log line). Record every yes and no
in `Decisions.md` so it isn't proposed again without a reason.

## 5. The task queue

Also refill `Brain/09 - Resources/Task Queue.md`: work I could do unattended while {{NAME}} is
busy (research, drafts, cleanup, imports). Each row: the task, what done looks like, minutes,
and whether it needs their review after.

## Never

- Install a skill, connect a service or schedule a job without a yes.
- Recommend anything that would move confidential work material into the vault or a connector.
- Handle a key or password. They enter it; it lives in an environment variable or keychain.
