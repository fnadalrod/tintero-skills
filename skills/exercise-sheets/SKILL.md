---
name: exercise-sheets
description: Use when the user wants practice exercises, problems or case studies on a topic made from their notes, with the solutions kept apart. Triggers on "practice exercises on this unit", "problem sheet", "practical cases for the exam", "develop questions with a marking scheme", "exercises I can't see the answers of". Creates graded exercises (easy to hard) with statements taken from the notes, solutions in a separate document and a marking scheme per exercise that exercise-review can use. Multiple-choice tests are practice-exams; to correct the student's answers use exercise-review.
---

# Exercise sheets

Example request: "Five open questions on unit 3 to practise, solutions kept apart."
`practice-exams` covers multiple-choice. This skill is for open answers: develop a topic, solve a problem, analyse a case. The notes are the only source; an exercise whose solution is not in them is not set.

## 1. Plan

1. `get_writing_guidelines`; it wins over this skill.
2. Read the notes in scope in full (`list_docs`, `list_files`, `get_doc_content`). Ask once if the topic or the number of exercises is unclear (default 5 for a topic).
3. List what the topic can ask: definitions to apply, procedures to follow, causes to explain, cases to analyse. Spread the exercises over them.
4. Grade the difficulty: first the ones that apply one idea directly, then two ideas combined, last one that needs choosing which idea applies. Mark each as easy, medium or hard.

## 2. The sheet

Create two documents with `create_doc`, in the same folder as the notes:

- **Sheet** (what the student sees): title, short instructions, exercises numbered with their difficulty and points. The statement is self-contained and uses the data of the notes, with invented neutral names for cases ("A town of 4,000 people...").
- **Solutions** (a separate document, named "Solutions: <sheet>"): per exercise, the model answer written from the notes, the page or note it comes from, and the marking scheme.

Never put solutions in the sheet, not even collapsed or at the end. Tell the student not to open the second document until they have tried.

## 3. Marking scheme per exercise

Written so another reader can mark without guessing: total points, the points each element earns ("names the cause: 1; links it to the consequence: 1; cites the figure: 1"), accepted variants, and the usual mistakes with the points they cost. `exercise-review` reads this document, so keep the headings "Exercise N" identical in both documents.

Bad: "Explain the crisis well. 5 points."
Good: "Explain two causes of the crisis. 4 points: each cause named, 1; each linked to its effect with an example from the notes, 1."

## Check before you answer

- Every exercise is solvable with the notes alone, and its solution cites where.
- Difficulty rises along the sheet and each exercise says its level.
- The sheet contains no solution, hint or marking scheme.
- Points add up to the stated total, and each exercise has the same number in both documents.
- No exercise repeats another with other words.

## Report

In the chat: the names of both documents, the number of exercises by level, the total points, and the topics not covered. No solutions in the chat. Offer `exercise-review` for when the student has answered and `spaced-repetition` for the review plan.
