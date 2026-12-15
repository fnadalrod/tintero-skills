---
name: goal-cascade
description: Use when the author states a long-term objective with a deadline in Tintero (finish the draft by June, pass the exam in May, document the API this quarter) and wants it broken down into milestones on the agenda and writing goals. Triggers on "help me plan", "I want to finish X by Y", "break this down", "make me a schedule". For a thesis or long report with chapters and bibliography, use thesis-planner.
---

# Goal cascade

Example request: "I want to finish the first draft by the end of June. Help me plan it."

Turn one objective into a plan the author can see in Tintero: dated milestones on the agenda and, where it fits, a writing goal that measures the daily or weekly effort. Nothing is created until the author approves the whole plan.

## 1. Understand the starting point

1. `get_writing_guidelines` and `memory_get_all`: constraints the author already stated (days they cannot write, pace they like).
2. The size of the work: `list_files` (chapters and word counts) or `list_docs` (notes, topics, pages), depending on the objective.
3. The real pace: `get_word_count_log` and `get_writing_minutes_log` over the last weeks. Plan on what the author has been doing, not on an ideal.
4. What already exists: `get_writing_goals` and `list_agenda_entries` up to the deadline, so you do not duplicate goals or stack milestones on busy days.

If the objective, the deadline or what "done" means is unclear, ask before planning. One question, with options when possible.

## 2. Draft the cascade

- Objective: one line, with the date.
- Milestones: three to eight, each a checkable result with a date ("chapters 1 to 8 drafted", "topics 1 to 4 reviewed", "endpoints for auth documented"). Space them by the remaining work and the measured pace; leave a buffer before the deadline.
- Effort goal: at most one or two writing goals that measure the steady work (words a day, minutes a week, chapters a month). Skip it if an existing goal already covers it.

If the measured pace cannot reach the deadline, say so with the numbers and offer two options: a later date or more effort per week.

## 3. Confirm before creating

Show the plan in the chat as a short list. Then confirm with `ask_author` (options such as "Create it all", "Only the milestones", "Let me change it"). Only an `answered` reply counts; if the dialog is dismissed or expires, create nothing and leave the plan in the chat.

## 4. Create

1. Goals first with `create_writing_goal`, so milestones can be tied to them.
2. Each milestone with `create_agenda_entry` as a reminder on its date, its text naming the objective, linked to the goal and to the chapter or document when there is one.
3. Report what was created, with dates, in a few lines.

## 5. Remember

Save the objective, the deadline and the ids of what you created with `memory_set` under `goals.cascade`, so a later review or briefing can check progress and adjust instead of starting over.
