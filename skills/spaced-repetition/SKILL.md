---
name: spaced-repetition
description: Use when the user wants spaced repetition scheduled and followed from their notes, or reports a review done or a test result. Triggers on "plan my reviews", "spaced repetition for these notes", "I reviewed topic 4", "I got 6 out of 10 on the test", "what do I review today", "reschedule my reviews". Builds a review plan in the agenda with growing intervals (1, 3, 7, 14, 30 days, fitted to the exam date), reschedules by Leitner boxes after each result, and keeps the state in project memory without duplicating reminders.
---

# Spaced repetition

Example request: "Exam on 20 March. Plan reviews for topics 1 to 5, and tell me what to review today."

This skill keeps the schedule alive: it plans, records results and moves each topic between Leitner boxes. State lives in `memory_*` and in the agenda.

## State (project memory)

Keys, all prefixed `sr.`:

- `sr.plan`: JSON with `examDate` (or null) and the topics: `{ topic, docId, box, nextDue, history: [{date, result}] }`.
- `sr.agendaIds`: ids of the agenda entries this skill created, so it can update them instead of adding more.

Read `memory_get_all` first. Boxes and intervals: box 1 = 1 day, 2 = 3, 3 = 7, 4 = 14, 5 = 30.

## 1. Plan

1. `get_writing_guidelines`; it wins over this skill.
2. Topics: the ones the user names, each linked to its notes (`list_docs`, `find_document`). Ask once for the exam date if there is one.
3. Starting box 1 for new topics. With an exam date, drop intervals that land after it and add one review the day before; never schedule on or after the exam.
4. Show the table (topic, date, what to do) and confirm before writing, with `ask_author` if the user is away.
5. Check `list_agenda_entries` and `sr.agendaIds`: if a review of that topic exists on that day, do not add another.
6. `create_agenda_entry` as `reminder`, text like "Review topic 4: retake the test", with `fileId` of the notes. Save ids and the plan with `memory_set`.

## 2. Record a result

A result is "reviewed" or a score. Rules:

- Score of 80% or more, or "easy": move up one box (max 5).
- Between 50% and 79%, or "ok": same box.
- Below 50%, or "forgot": back to box 1.
- Set `nextDue` = today + the interval of the new box, capped before the exam date.
- Mark today's entry done with `update_agenda_entry` (`done: true`), move or create the next one, and append to `history`. Update `sr.plan`.

If the result is a test from `create_practice_test`, correct and explain it with `practice-exams` first, then record the score here.

## 3. Today

`list_agenda_entries` for today and overdue, cross with `sr.plan`: list topics due, oldest first, with the document to open. Overdue topics go to the next free day, not all to today.

## Check before you answer

- No topic has two pending entries on the same day.
- No entry falls after the exam date.
- `sr.plan` and the agenda agree on each `nextDue`.

## Report

The topics moved and their new dates, in a short table. Do not paste the memory.
