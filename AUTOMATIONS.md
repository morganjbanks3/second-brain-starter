# Automations catalog

**For the agent:** after the interview, pick the **five** entries below that fit this person best
(their answers to Rounds 2, 5 and 7 decide it), and propose them as a first-week set: one line
each on what it does for *them*, what it needs, and the cost. Build none until they say yes,
then build one at a time and prove each one fires.

## How things run on a clock

Pick the lightest option that works, and say which one you chose and why.

| Option | Good for | Needs |
|---|---|---|
| **A skill they say out loud** (`/morning`, `/weekly`) | Anything they'll be present for | Nothing; this is the default |
| **Claude Code scheduled task** (desktop app, or `/schedule` for a cloud routine) | Jobs that only need connectors (email, calendar, Drive) and the repo | A paid plan; prove the first run fired |
| **OS scheduler** (Windows Task Scheduler via `run-hidden.vbs`, Mac launchd) | Jobs that need a file or secret on the laptop | The laptop on and logged in |
| **GitHub Action** | Jobs on the repo itself (merging, checks) | The repo on GitHub |

Rule: anything that runs unattended must leave a trace (a log line or a daily-note line), and a
failure must be loud (a desktop file, a NOW.md line). A silent automation that stops is worse
than none.

## The catalog

### Daily

| # | Automation | What it does | Needs |
|---|---|---|---|
| D1 | **Morning brief** | Scoreboard, calendar, due items, the one thing for today | Calendar connector; ships as `/morning` |
| D2 | **Inbox triage** | Reads new email, lists what needs a reply, drafts replies (never sends) | Gmail or Outlook connector |
| D3 | **Watchlist nudges** | Checks each Watchlist row against email; flags who's overdue; drafts the nudge | Email connector |
| D4 | **Calendar prep** | Before each meeting: who, the last thread with them, the vault note on them, three talking points | Calendar + email connectors |
| D5 | **NOW.md refresh** | Regenerates the state page hourly so every session starts current | A script on the OS scheduler, or `/sync-brain` |
| D6 | **Message to Tomorrow** | One line to themself at night, delivered first thing in the morning | Ships with `/eod` and `/morning` |

### Weekly

| # | Automation | What it does | Needs |
|---|---|---|---|
| W1 | **Weekly review** | Wins, misses, scoreboard trend, stale board items, next week's three priorities | Ships as `/weekly` |
| W2 | **Stale-item sweep** | Board items untouched 14+ days: close, park or recommit, one at a time | The board |
| W3 | **Follow-up queue** | Everyone owed a reply or a check-in this week, drafted | Email connector |
| W4 | **Skill scout** | Looks at the week's repeated work and proposes one new skill or automation | Ships as `/scout` |

### Monthly and recurring

| # | Automation | What it does | Needs |
|---|---|---|---|
| M1 | **Month-end close** | Checklist for their books or a business's books: reconcile, categorize, flag anomalies, draft the summary | Their accounting tool or sheets; a Job note |
| M2 | **Billable or time review** | Hours or output against target, by client or project | Their time source |
| M3 | **Subscription and spend audit** | Lists recurring charges, flags unused or overpriced tools | A statement export or a sheet |
| M4 | **Goal check** | Progress on each area's target; what to drop | VAULT-INDEX targets |
| M5 | **Document filing** | Sorts Downloads and scans into the Sources folder with dated names | Laptop files |

### On demand (skills worth building once a need shows up)

- **Meeting debrief**: paste notes or a transcript; get decisions, actions and Watchlist rows.
- **Research brief**: a person, company or topic, cited, saved as a vault note.
- **Draft in my voice**: emails and messages, using samples saved in the vault.
- **Decision memo**: options, trade-offs, a recommendation, recorded in Decisions.md.
- **Client or project kickoff**: a folder, an index note, a board section, a Who's-waiting line.

## Professional-services ideas

For someone in accounting, consulting, law or finance, the high-value ones are usually D2, D4,
W3, M1 and M2, plus a **client-update draft** job. Before building any of them, check the
boundary rule in the boot config: anything touching client or firm material may only run on
their own non-confidential data, or not at all. Say so plainly when a good idea is blocked by it.
