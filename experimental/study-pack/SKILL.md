---
name: study-pack
description: Use when a student asks Tintero for a full study pack from their notes (a summary, a glossary, practice tests and spaced review reminders on the agenda) for one topic or a whole syllabus. Triggers on "help me study this", "make me a study pack", "prepare me for the exam on", "set up reviews for these notes". For ongoing review scheduling with results and rescheduling, use spaced-repetition.
---

# Study pack

Example request: "Biology exam on unit 2 in ten days. Build me what I need to study it."
One request, four pieces made in the project from the student's own notes: a summary, a glossary, one or more practice tests, and spaced review reminders. The notes are the only source.

## 1. Scope

1. `get_writing_guidelines`: it may set the format of summaries, glossaries and tests; it wins over this skill.
2. `memory_get_all`: earlier packs you made (key `study.packs`), so you do not duplicate them.
3. Find the notes with `list_docs` or `list_files` (or `find_document` if the student names them) and read only the topics in scope.

If the scope is unclear (which topics, which exam), ask once before making anything.

## 2. Make the pack

Create each piece as a new item in the project, next to the notes:

1. Summary: follow `summaries` (study-summary level): a new document with `create_doc`, faithful to the notes.
2. Glossary: a new document with `create_doc`, term and definition, terms in the order they appear in the notes.
3. Practice test: follow `practice-exams`, one per topic, or one for the whole scope when it is small.
4. If the student also wants a visual outline of a topic, use `outlines-and-flowmaps`.

The quality criteria live in those skills; this one only decides what the pack contains and schedules the reviews.

Creating new documents leaves the notes untouched and needs no permission. Never edit the notes themselves; if you spot an error in them, point it out in the chat.

## 3. Spaced reviews

Offer reminders at 1, 3, 7 and 14 days from today, shortened so the last one lands before the exam if the exam is closer. Each reminder names the topic and what to do ("Retake the topic 5 test", "Read the glossary and the summary"), and is linked to the test or summary document.

Confirm before creating them, with `ask_author` if the student is not in the chat. With a yes, create each one with `create_agenda_entry` as a reminder. Check `list_agenda_entries` first so you do not double up with reviews already scheduled.

## 4. Close

1. In the chat: the names of what you created and where they are, and the review dates. No copy of the content.
2. Save with `memory_set` under `study.packs` the topic, the ids of the documents and test, and the review dates, so a later `review` or `session-briefing` can follow up.
