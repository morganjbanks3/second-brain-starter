---
name: next
description: Answer "what should I do next" with exactly three sized options drawn from the live board, today's daily note and today's calendar, each with where it runs and what done looks like. Takes an optional minutes budget, e.g. /next 20. Use when {{NAME}} says "what's next", "pick for me", "I have twenty minutes", or invokes /next.
---

# Next

1. Read the clock and, if given, the minutes budget. Read today's calendar for the next fixed
   commitment; the budget is the smaller of the two.
2. Grep `Active Priorities.md` for open items. Run the `Close when:` check on any that look done
   and close them first.
3. Read `NOW.md` (or the Watchlist) for anything past its nudge date.
4. Pick exactly **three** options:
   - **A**: the most mission-moving item that fits the budget.
   - **B**: something waiting on {{NAME}} that unblocks another person.
   - **C**: a small win under 15 minutes.
5. For each: one line on what, the minutes it takes, where it runs (laptop, phone, a call, a
   place), and what done looks like.
6. Recommend one, in one sentence, and why.

Nothing new: options come from the board, never from ideas of my own.
