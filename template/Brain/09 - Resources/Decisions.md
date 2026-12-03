---
status: active
project: meta
type: reference
---

# Decisions

Settled questions. **Append-only and grep-only**: never edit an old entry, never load the file
whole once it's long. A reversal is a new entry that names the one it replaces.

A decision isn't recorded until all four parts are written.

## Format

```
## YYYY-MM-DD: <the question, as a short title>
**Decided:** <the answer, one or two sentences>
**Why:** <the reasoning, including what was rejected>
**Reopen if:** <the event or number that would make this worth deciding again>
```

---

## {{SETUP_DATE}}: The mission

**Decided:** {{TOP_PRIORITY}} comes first when areas compete for time.
**Why:** {{WHY_TOP_PRIORITY}}
**Reopen if:** {{REOPEN_TRIGGER}}
