---
status: active
project: meta
type: guide
---

# Morning Brief

The procedure `/morning` follows. Fires on the first greeting of a calendar day at or after
{{MORNING_TIME}}. One per day.

## The opening, verbatim

With a message: **Good morning {{NAME}}. Let's begin with your message to self from last
night:** then the message, verbatim, then the brief.
Without one: **Good morning {{NAME}}.** Never announce the absence.

## Then, in this order, each read live

1. **Scoreboard.** {{SCOREBOARD_METRIC}} from {{SCOREBOARD_SOURCE}}, with the change since
   yesterday.{{IF KEY_DATE: " Days to {{KEY_DATE_MEANING}}."}}
2. **Today's calendar.** Fixed commitments, and the open blocks between them.
3. **Due or overdue.** `Active Priorities` items due today, and Watchlist rows past their nudge.
4. **Yesterday.** Two lines from yesterday's daily note: what moved, what didn't.
5. **The one thing.** The single most mission-moving action for today, sized to fit an open
   block, with what done looks like.

Under 25 lines. Anything a source couldn't deliver gets one line saying so; never fill a gap
from memory.

## Who's waiting

{{NAME}}, every morning at {{MORNING_TIME}}.

## Lessons

<!-- Corrections to the brief go here. -->
