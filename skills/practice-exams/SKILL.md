---
name: practice-exams
description: Use when the user asks Tintero for a practice test, quiz or multiple-choice exam from their notes (one topic, or a mock exam of the whole syllabus), or wants a test they took to be corrected and explained. Triggers on "a full practice exam", "test me on these notes", "quiz me", "correct my answers", "why was I wrong". To schedule and track reviews from test results, use spaced-repetition.
---

# Practice exams

Example request: "Give me a 20-question quiz over units 1 to 6, as hard as the final."
`create_practice_test` states its format rules and its quality rules. This skill is the work before and after: choosing what to ask, building each question, and checking the result.

## 1. Plan

1. `get_writing_guidelines`; it wins over this skill.
2. Read the notes in scope in full. A question you cannot point to in the notes is not asked.
3. Count what the user asked for (default 10 for a topic, 30 for a syllabus) and make the test that size. If the guide asks for five options, make the four-option test and say so.
4. For a syllabus, list the topics with their weight (the length and density of the notes) and assign questions before writing any: for 30 questions over 6 topics, 4 to 6 each, more where the topic is denser. Mix the order of topics, like a real exam.
5. Reserve at least a quarter of a mock exam for questions that need two topics at once ("which stage of cell respiration uses the oxygen that photosynthesis releases, and in which organelle does each happen?"). Each of those must be answerable from the notes of both.

## 2. Build each question

- Ask for what an exam asks. First list the key data of the topic (every date, figure, name and place the notes give weight to) and make sure most of them are asked, either as the question or inside it; then make at least a third ask for a cause, a consequence, a comparison or an order. A causal question still names its data ("the 1929 crash, which wiped out a third of share values, led to..."). Skip anecdotes.
- One answer is right according to the notes; no question where two options are defensible.
- **Distractors are mistakes a student would really make**, taken from the same notes: the date of a neighbouring event, the cause confused with the consequence, the actor of another topic, a true statement that answers a different question. Never an absurd option, a joke, "all of the above" or "none".
- **The four options have the same length and form.** Write the right option, then make the others the same length and with the same amount of detail. If the right one needs a qualification, give each distractor one.
- **Explanation:** one sentence why the answer is right, one sentence why the most tempting distractor is wrong, citing the fact from the notes. `quote` is literal.
- Do not repeat a fact in two questions with other words. Coverage over the topic, not three paragraphs.

Bad: "When was the crash? A) 1929 B) In New York, after years of buying shares on credit, prices collapsed C) Blue D) 1990".
Good: "What did the crash of 1929 lead to? A) A wave of bank failures, as depositors ran to withdraw their savings B) A rise in exports, as prices fell abroad C) Higher wages, as factories competed for workers D) A new stock exchange, built by the investors"; the explanation says why B is the tempting one.

## 3. Check before reporting

Read your own questions once and count: longest option equal to the right one in how many (should be well under half), questions of cause or comparison (a third or more), questions per topic, cross-topic questions. Fix with `update_practice_test` if you saved too early; it replaces the whole test, so use it only on your own test.

## 4. Correcting a test the student took

The app grades the test inside the document, but the agent cannot read the student's answers from it. Ask the student for their answers (or the questions they got wrong), read the test with `get_doc_content`, and compare with the key. Then create a document with `create_doc`: for each wrong answer, the question, what they chose, why it is wrong, why the right one is right, and the page of the notes to reread; at the top, the score and the topics that failed most. Do not use `update_practice_test` for this: it replaces the questions and clears the saved attempt. If they want to retake, make a new test focused on the failed topics with fresh distractors.

## 5. Report

In the chat: the name of the test, the number of questions per topic, and any difference from what was asked.
