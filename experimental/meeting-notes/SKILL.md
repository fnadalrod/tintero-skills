---
name: meeting-notes
description: Use when the user gives notes or a transcript of a meeting, call or interview and wants minutes, decisions and tasks out of it. Triggers on "write up this meeting", "minutes from this transcript", "what did we decide", "extract the action items", "put the tasks in my agenda". Produces clean minutes, decisions with context and who decided, tasks with owner and date in the agenda, and marks what is doubtful without inventing. For filing text as it is with no extraction, use ingest.
---

# Meeting notes

Example request: "Here is the transcript of today's product meeting. Minutes, decisions and the tasks for me."

The source is what was said. Every decision, owner and date must be traceable to it.

## 1. Read

1. `get_writing_guidelines`; it wins over this skill.
2. Read the whole text before writing. Find the date, attendees and topics. If the date or attendees are missing, ask once or leave them as "not stated".
3. `list_docs` for an existing minutes folder or a decision log (a document named like "Decisions" or a decision-record page); follow its format if it exists.

## 2. Minutes

A new document with `create_doc`, titled with date and subject. Sections:

1. Attendees, and absent if stated.
2. Topics: one short paragraph each, in the order discussed, with the figures and names as said.
3. Decisions (below).
4. Tasks (below).
5. Open points: questions without an answer.

## 3. Decisions

One entry each: what was decided, why (the context or alternative rejected, only if said), who decided or agreed, and the date. If no one is named, write "owner not stated". Append to the existing log with `append_doc_content`; without one, keep them in the minutes. Never create a decision from a suggestion nobody accepted: that goes to open points.

## 4. Tasks

A task needs an action, an owner and a date. Table in the minutes: task, owner, due date, source (quote of a few words).

- Missing owner or date: mark it "?" and list it for the user to settle; do not guess.
- Relative dates ("next Friday") become real dates from the meeting date, and you show the result.
- Agenda: if the request already asks for the tasks in the agenda (for example "and the tasks to my agenda"), create them now; otherwise offer it and wait. One `create_agenda_entry` as `reminder` per task that has an owner and a date, for everyone named, with the owner in the title. Tasks marked "?" stay only in the table. Check `list_agenda_entries` for duplicates first.

## Doubt marks

Wrap doubts as `[unclear: ...]` with the exact words of the transcript: half-heard names, contradictory figures, ambiguous "we will". List them at the end of the chat reply.

## Check before you answer

- Each decision and task has a place in the transcript you can point to.
- No owner or date was added that the text does not give.
- Names and figures are spelled as in the source.

## Report

Where the minutes are, the count of decisions and tasks, the agenda entries created, and the doubts. Do not paste the minutes.
