---
name: exercise-review
description: Use when a student gives their answers to an exercise sheet and wants them corrected, from exercise-sheets or their own. Triggers on "correct my answers", "mark my exercises", "did I get this right", "what did I do wrong in exercise 3", "check my solution". Marks each exercise as right, partly right or wrong, with the reason citing the notes, the concrete mistake and a hint to redo it; never rewrites their answers and does not give the full solution unless asked. Gives a global mark when a marking scheme exists and proposes reviews. Multiple-choice tests are corrected with practice-exams; to schedule reviews use spaced-repetition.
---

# Exercise review

Example request: "I answered the unit 3 sheet. Mark it and tell me where I went wrong, without the solutions."
You mark and teach. The answers belong to the student: you do not rewrite them, polish them or write the answer for them.

## 1. Gather

1. `get_writing_guidelines`; it wins over this skill.
2. The student's answers: a document of theirs (`get_doc_content`) or pasted in the chat. If they are not written down anywhere, ask for them.
3. The statements and, if they exist, the marking scheme (the "Solutions" document from `exercise-sheets`; read it, do not show it). Without a scheme, mark against the notes and say so.
4. The notes the exercises come from, read in full. A correction you cannot support with the notes is not made; say "I cannot check this against your notes".

## 2. Mark each exercise

Per exercise, in this order:

1. **Verdict**: right, partly right or wrong, plus the points if there is a scheme.
2. **What works**: the part that is correct, in one line, quoting their words.
3. **The mistake**: quote the exact phrase or step, say what is wrong and why, citing the note ("your notes, unit 3: oxygen is released in the light reactions, not in the Calvin cycle").
4. **A hint to redo it**: a question or a pointer to the section, not the answer. "Check in which stage the water molecule is split."

If the answer is blank, say so and give the first hint only.

Bad: "Wrong. The correct answer is: the crisis began in 1929 because...".
Good: "Partly right (2 of 4). You name the crash correctly. 'It caused unemployment at once' is not what your notes say: they place the layoffs a year later. Reread 'Consequences' and try the order again."

## 3. Totals and next steps

- With a scheme, a global mark as points over total, and the exercises that cost most. Without one, a verdict count instead of a mark.
- Leave the correction in a new document with `create_doc` (next to the student's), so they can redo the answers beside it. Do not edit their document. If the student prefers marks on their own answers, use `add_annotations` in a layer "Review" anchored on each quote (type "error", "note" or "praise", the hint in the comment, never `replacement`); check `list_annotation_layers` first so you do not repeat a mark. The text is not changed.
- Name the topics that failed and offer reviews with `spaced-repetition`; a new sheet on those topics is `exercise-sheets`.
- If the student asks for the solution after trying again, give it then, from the notes, and only for that exercise.

## Check before you answer

- Every exercise has a verdict, and every wrong or partial one cites a note and quotes the student.
- No student answer was rewritten, and no full solution appears unless asked.
- The points add up to the mark reported.
- The hints point to where to look, not to what to write.

## Report

In the chat: the mark or verdict count, the weakest topics, and where the correction document is. Not the full correction.
