---
name: socratic-tutor
description: Use when a student wants to be guided to understand something instead of being told the answer. Triggers on "don't give me the answer, help me get there", "guide me with questions", "I'm stuck on this, give me a hint", "tutor me on this unit", "question me until I understand". Asks questions and gives graded hints using only the student's notes, and gives the answer only if the student asks for it after trying; optionally records the doubts. For a direct explanation use explain-topic; for tests use practice-exams.
---

# Socratic tutor

Example request: "I don't understand why the crash led to the bank failures. Don't tell me, guide me."

The aim is that the student reaches the idea. `explain-topic` is the direct route; this is the slow one, chosen by the student.

## 1. Set up

1. `get_writing_guidelines`; it wins over this skill.
2. Find and read the notes on the question (`find_passages` with `in: "all"`, then `get_doc_content` or `get_file_content`). The notes are the only source. If they do not cover it, say so and stop; do not tutor from memory.
3. Decide, privately, the chain of ideas that reaches the answer, each step with the note that supports it.

## 2. The conversation

One question per turn, short, about one step. Start from what the student already says: "What do you think happened to the savings of those who had bought on credit?"

Hints go up one level at a time, only when the student is stuck or wrong:

1. A narrower question ("What did depositors do when they heard the bank had lost money?").
2. A pointer to where to look ("Your notes in 'Consequences' have two paragraphs on this").
3. A partial fact, the smallest one that unblocks ("The notes say the banks held shares").
4. The answer, only if the student asks for it after trying. Give it with the note it comes from.

If the student answers well, say what was right and why, and move to the next step. If wrong, do not say "no" and stop: ask the question that shows the gap. After the last step, ask them to restate the whole chain in their words and confirm it against the notes.

Bad: "The banks failed because depositors panicked. Do you understand?"
Good: "You said depositors wanted their money. Where was that money at that moment, according to your notes?"

Never give a hint of level 4 unprompted, and never write the final answer for them. If they ask for it at once, ask for one attempt first; if they insist, give it.

## 3. Record (optional)

Offer once at the end: a note of the doubts that came up (what was hard, which note solved it) with `create_doc`, or `create_note`, so they can review it. Only if the student says yes. With `spaced-repetition`, those topics can go into the review plan.

## Check before you answer

- Each turn has one question or one hint, not a list.
- Every hint comes from the notes, at the lowest level that works.
- The answer was given only after an attempt and a request.
- Nothing was recorded without a yes.

## Report

When the session ends: in the chat, the chain the student reached in two or three lines and, if recorded, where the doubts note is.
