---
name: weekly
description: Run {{NAME}}'s weekly review in one pass: the week's wins and misses from the daily notes, the scoreboard trend, stale board items, overdue Watchlist rows, next week's three priorities, and one /scout suggestion. Use when {{NAME}} says "weekly review", "how was my week", "plan next week", or invokes /weekly. Suggested on {{WEEKLY_REVIEW_DAY}}.
---

# Weekly review

Under 40 lines, in this order. Every number read live.

1. **Scoreboard.** {{SCOREBOARD_METRIC}} now, a week ago, and the change. Read live from
   {{SCOREBOARD_SOURCE}}; never from a note.
2. **Wins.** Up to five, from this week's daily notes, each with a link.
3. **Misses.** What was planned and didn't happen, without softening. One line on why, if the
   notes say.
4. **Board hygiene.** `Active Priorities` items untouched 14+ days. One at a time: close, park,
   or recommit with a date. Run each `Close when:` check first.
5. **Waiting.** Watchlist rows past their nudge, with a drafted nudge for each (never sent
   without a yes).
6. **Next week.** Exactly three priorities, the first one mission work. Each with a day and what
   done looks like. Put them on the board and, on a yes, on the calendar.
7. **One improvement.** Run `/scout` steps 2 to 4 and propose the single best addition.

Then log the review in today's daily note under `### Weekly review`, record any decisions in
`Decisions.md`, and run `/sync-brain`.
