---
name: review
description: Use when the author asks for a daily, weekly or monthly review of their work in Tintero (a book, documentation, a syllabus or research), covering how much they wrote, how goals and agenda went and what they touched, and wants a proposed next step. Triggers on "weekly review", "how did this month go", "review my day", "am I on track".
---

# Review (daily, weekly, monthly)

Example request: "Do my weekly review: how did the week go and what should I focus on next?"

A review looks back over a period, compares it with what the author aimed for, and ends with one concrete next step. It works the same for a novel, a documentation project or a study syllabus.

## 1. Fix the period

Daily: today (or yesterday if the day has barely started). Weekly: the last seven days. Monthly: the last calendar month, or the last thirty days if the author says "this month" near its end. If the request is ambiguous, pick the most likely and state it in the first line of the review.

## 2. Gather, in this order

1. `get_writing_guidelines`: format and language of what you write.
2. `memory_get_all`: earlier reviews you noted (key `review.last`) and anything the author said they wanted to track.
3. `get_word_count_log` and `get_writing_minutes_log`: keep only the days in the period. Add up words and minutes, count active days, and compare with the previous period of the same length.
4. `get_writing_goals`: for each active goal, how the period measures against its target and cadence.
5. `list_agenda_entries` with the period as the window: reminders done, reminders still `overdue`, and what falls in the next period.
6. `list_files` and `list_docs` with `since` set to the start of the period: the documents the author actually worked on. For a past period, also drop the items whose `lastModified` is after its end.

## 3. Write the review

Short, in the chat unless the author asks to keep it in the project:

- Period and totals: words, minutes, active days, and the change against the previous period.
- Goals: met, behind, or ahead, each in one line with the numbers.
- Agenda: done, overdue, coming up.
- Worked on: the documents touched, grouped if there are many.
- One next step, specific and small enough for the next session (for example "finish the draft of chapter 12" or "review topics 3 and 4 before Thursday"). If something is overdue, the step usually deals with it.

Report numbers as they are. A slow week is information, not a failure; do not pad it with encouragement.

## 4. Offer to schedule

Ask whether to add the next step to the agenda (use `ask_author` if the author is not in the chat). Only with a yes, create it with `create_agenda_entry` as a reminder on the day they choose, tied to the goal or document if there is one.

## 5. Remember

Save with `memory_set` under `review.last` the date, the period and the one-line verdict, so the next review can compare against it.
