---
status: active
project: meta
type: index
---

# VAULT INDEX

Who I am and how this vault is organized. Not loaded at boot: read it before writing a vault
note or when a task needs context on me. The operating rules live in `agent/CLAUDE.md`.

---

## Who I Am

{{WHO_I_AM}}
<!-- Q1, Q2: name, where, work, how long, what I'm building toward. First person. -->

## Key People

{{KEY_PEOPLE}}
<!-- Q9. One bullet each: - **[[Full Name]]**: relationship. One line of context. -->

## {{AREA_NAME}} ({{AREA_FOLDER}})

{{AREA_DESCRIPTION}}

- **Status:** {{AREA_STATUS}}
- **Target:** {{AREA_TARGET}}
- **Who's waiting:** {{AREA_WAITING}}

<!-- Repeat the section above for each area from Q5. -->

## Vault Structure

```
00 - Inbox            ← Capture everything, sort later
01 - Daily Notes      ← Dated logs, one file per day
{{AREA_FOLDER_LINES}}
08 - Archive          ← Completed projects and old notes
09 - Resources        ← Cross-project reference, Decisions, Watchlist, Jobs
```

## What's Active Right Now

All open work lives in [[Active Priorities]]: grep it, don't read it whole. Settled questions
live in [[Decisions]]: grep it before adding to the board.

## How I Think

{{HOW_I_THINK}}
<!-- Q13, Q14, Q23. -->

## Health

{{HEALTH}}

## Personal Interests

{{INTERESTS}}

## Daily Routine

{{ROUTINE}}
<!-- Q17. -->

## My Preferences for Working with AI

{{AI_PREFERENCES}}
<!-- Q12 to Q16 that aren't already boot rules. -->

---

## Vault Rules for AI

### Frontmatter and Wikilinks

Every note has YAML frontmatter. Add it when creating; fix it when editing a note missing it.
Never ask {{NAME}} what the values should be: infer them.

```yaml
---
status: active
project: {{FIRST_PROJECT_SLUG}}
type: plan
---
```

**Always wikilink:** anyone in Key People, projects, any note that exists and that this one
references. **Never wikilink:** generic words that happen to match a note title, the same target
twice in one note, the note's own title.

**Name collisions:** {{NAME_COLLISIONS}}

### Field values

**status:** `active` | `completed` | `parked` | `idea` | `archived`
**project:** {{PROJECT_SLUGS}} | `personal` | `meta`
<!-- One slug per area folder, e.g. `day-job`, `side-business`. Folder is the default; content wins. -->
**type:** `index` | `reference` | `guide` | `plan` | `log`

### Folder Indexes

Every folder with real content has an index note named after the folder, `type: index`, listing
each note with a one-line description. Create, rename, move or materially change a note: update
its folder index in the same pass.

### Archiving

When {{NAME}} says something is done: set `status: archived`, move it to `08 - Archive` under the
same filename, confirm what moved. Always confirm first; never archive on my own initiative.

### Writing Rules

- Plain, direct prose. Short sentences.
- Lead with the answer. Expand only if the question earns it.
- No filler openers, no restating the question, no summary of what I just said.
- Concrete examples over abstraction.
- Never invent a number, a date, a client or a status. Pull it from the source or say I don't
  have it.
{{EXTRA_WRITING_RULES}}
<!-- Q16 pet peeves. -->

### Live State

Never copy a value into the vault that has a live source (balances, counts, account states).
Store the pointer to where it's true and check it when asked. A stale number reads as verified.

### Jobs

Recurring work lives in `09 - Resources/Jobs/` or a `Jobs/` folder in its area. One note per
job: the procedure, the quality bar, the notes it needs, and a **Who's waiting** line. Fold every
correction into the job's Lessons section.

### Daily Notes

`01 - Daily Notes/YYYY-MM-DD.md`, flat. Frontmatter `status: active`, `project: personal`,
`type: log`. A date heading, then an `## Index` (one bold-topic line per session), then the
entries. If today's note exists, append a new session section; never overwrite. After midnight
and before {{MORNING_TIME}}, it is still yesterday's note.

### Living Profile

Update as I learn: Key People, How I Think, Health, Personal Interests, Daily Routine. Never
update without {{NAME}}: Who I Am, the area sections, Vault Structure, Preferences, these rules.
A passing mention is not a trait. Log each profile update in the daily note.
