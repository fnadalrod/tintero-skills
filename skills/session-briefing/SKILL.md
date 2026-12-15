---
name: session-briefing
description: Use at the start of a working session in Tintero (a book, a documentation set, study notes or research) to brief the author on where things stand since last time, and at the end of the session to leave a mark for the next briefing. Triggers on "where was I", "catch me up", "let's start", "what's pending", or the first request of the day.
---

# Session briefing

Example request: "Morning. Where did I leave this yesterday, and what is due this week?"

The goal is a short briefing that saves the author from reopening everything, built from what Tintero already knows. Read first, say little, change nothing except your own memory.

## Opening the session

Do these in order; skip a step whose tool you were not granted and say so in one line at the end.

1. `get_writing_guidelines`: the agent guide decides tone, language and format of everything that follows, so it comes first.
2. `memory_get_all`: what you noted about this project before. Look for the key `session.lastAt` (ISO date and time of the previous session's close) and `session.lastSummary` (one line you left then).
3. What changed since `session.lastAt`: `list_files` and `list_docs` with `since` set to the mark. With no mark (first session), list them without it and take the five with the latest `lastModified`.
4. `get_writing_goals`: the active goals and their targets.
5. `list_agenda_entries` with a window from a year ago to seven days ahead: every reminder marked `overdue`, however old (an old one still undone is the most important item of the briefing), and what is due in the coming days.
6. `list_notes`: sticky notes left in the project, as pending items.

Do not open the content of the changed chapters or documents unless the author asks; titles and dates are enough for a briefing.

## The briefing

At most ten lines, in the language of the project:

- Last time: the `session.lastSummary` line, or "first session" if there is none.
- Changed since then: titles, newest first, with the day.
- Goals: each active goal in one line.
- Overdue and coming up: agenda reminders, overdue first.
- Pending notes: count, and the two or three that look most actionable.
- One suggested next step, drawn from the above (an overdue reminder beats a new task).

Then stop and let the author choose. Do not start the suggested step on your own.

## Closing the session

When the author says they are done (or the work clearly wraps up):

1. Write one line of what was done and what is left, and save it with `memory_set` under `session.lastSummary`.
2. Save the current date and time with `memory_set` under `session.lastAt`.

Always use these two fixed keys, so the next session finds them. If the session ends without a close, the next briefing still works: it will just cover a longer stretch.

## What to leave to the author

Marking reminders done, editing goals, deleting notes: mention them in the briefing, but change them only if the author asks.
