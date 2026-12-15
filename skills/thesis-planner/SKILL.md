---
name: thesis-planner
description: Use when the user is writing a thesis, final degree project (TFG, TFM), dissertation or long report and needs the structure, the schedule or the bibliography set up. Triggers on "plan my thesis", "I have to hand in my TFG on", "chapter structure for my dissertation", "schedule backwards from the deadline", "set up my references". Builds chapter structure, a schedule toward the deadline (goals and agenda, timeline if it fits), the bibliography in the configured citation style, and review milestones. For one objective with milestones and no document structure, use goal-cascade.
---

# Thesis planner

Example request: "My TFG is due on 15 June, 12,000 words, on urban heat islands. Set it up."

Plan first, create after approval. A long document fails by schedule more often than by content.

## 1. Gather

1. `get_writing_guidelines`; it wins over this skill (also for chapter names and style).
2. Ask once for what you cannot find: deadline, target length, field and level, required structure (university template), supervisor review dates.
3. Read what exists: `get_project_info`, `list_files`, `list_docs`, `list_sources`, `get_writing_goals`, `get_citation_settings`. Do not recreate what is there.

## 2. Structure

Propose chapters with a word budget that adds up to the target (within 5%), and one line each saying what the chapter must prove. Follow the university template if there is one; otherwise typical: introduction, background, method, results, discussion, conclusions. Show the plan; create after the user approves, with `create_file` per chapter and `set_chapter_synopsis` with the line.

## 3. Schedule backwards

From the deadline, fix in this order:

1. Last week: formatting, bibliography check, final read. Nothing new.
2. Revision milestones: after the first complete draft, one full-length read, and the supervisor dates. Each one a dated agenda entry.
3. Drafting: split the word budget over the weeks left, as `create_writing_goal` (weekly words) and one agenda entry per chapter deadline with `fileId`.
4. A buffer of at least 10% of the time before the deadline.

Compute the daily or weekly words and show the arithmetic; if it exceeds what the user's history in `get_word_count_log` supports, say so and offer a shorter scope or a later start of drafting. If a visual helps, a timeline of milestones with `create_timeline` and `add_timeline_milestone`.

## 4. Bibliography

`get_citation_settings` gives the style; do not change it without asking. Missing sources are added by `capture-source`. When chapters are drafted, `generate_bibliography` writes the bibliography chapter; it rewrites an existing one, so tell the user first.

## Check before you answer

- Chapter budgets add up to the target.
- Every dated item is before the deadline; the last 10% holds no drafting.
- Each chapter has a deadline and a synopsis.
- Nothing was created before approval.

## Report

The plan as a table (chapter, words, deadline), the weekly pace, and the milestones created. Offer `review` for weekly follow-up.
