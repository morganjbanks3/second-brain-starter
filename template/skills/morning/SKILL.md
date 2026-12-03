---
name: morning
description: Deliver {{NAME}}'s morning brief, following Brain/09 - Resources/Morning Brief.md exactly. Use on the first greeting of a calendar day at or after {{MORNING_TIME}} ("good morning", "morning"), or when {{NAME}} invokes /morning. One brief per day.
---

# Morning

1. Read the clock. Before {{MORNING_TIME}}, don't run; say good morning and wait.
2. Check today's daily note for a brief already delivered today. If there is one, don't repeat
   it; offer what changed since.
3. Read `{{VAULT_PATH}}/09 - Resources/Morning Brief.md` and follow it exactly. Never
   reconstruct the format from memory.
4. Deliver the Message to Tomorrow first if one is waiting, and stamp it `Delivered:`.
5. Log a line in today's daily note: "Morning brief delivered".
