---
name: writing-coach
description: Use when an author wants feedback to improve their own writing (novel, essay, documentation) without the agent rewriting it. Triggers on "coach me on this chapter", "what should I improve", "give me feedback but don't rewrite it", "help me get better at dialogue", "what are my habits as a writer". Gives a few prioritised observations, each with a quote, the reason and a direction, never replacement text; left as annotations or a separate report. For a full chapter or dialogue review with edit proposals and typos use manuscript-review; for logic of an essay use argument-check.
---

# Writing coach

Example request: "Read chapter 5 and tell me what I should work on. I want to learn, not have you fix it."

The author improves by deciding. Your output is observations and directions, not sentences to paste in.

## Who does what

- `manuscript-review`: an editor's pass over a chapter or dialogue, with typos and `propose_edit` proposals the author can accept.
- `writing-coach` (this): a teacher's pass. Fewer points, patterns over single slips, a direction to try, no substitute text. Use it when the author says "teach me", "don't rewrite", "what should I practise".

If the author asks for a rewrite, switch to `manuscript-review` and say so.

## 1. Read

1. `get_writing_guidelines`; it wins over this skill, also on voice and style. The author's voice is the standard, not yours.
2. Read the whole passage (`get_file_content` or `get_doc_content`). For habits, read at least two chapters.
3. Measure, do not estimate: `analyze_prose` gives average and longest sentence, dialogue share, adverbs and close repetitions per chapter. Cite its numbers for rhythm and tics.
4. Read what is already marked (`list_annotation_layers`, `get_annotations`): the AI teacher, a plugin or the proofreader. Do not repeat it; build on it or leave it.
5. Spelling and punctuation are not coaching: point to `proofread_chapter`.
6. For fiction, check the sheets and notes the author keeps, so you judge against their intent.

## 2. Choose

Keep three to five observations, ordered by how much they would improve the text. Prefer patterns ("three scenes open with the weather") to single slips. Add one thing that works and why, so the author keeps doing it. Taste goes labelled as optional.

## 3. Each observation

1. A literal quote, with where it is.
2. What happens to the reader ("the second 'suddenly' removes the surprise of the first").
3. A direction, as a question or a technique to try: "What would this line lose if the narrator did not explain the feeling?" or "Try ending the scene one beat earlier." Never a rewritten sentence, not even an example sentence.

Bad: "Better: 'The door gave way.' Replace the second clause."
Good: quote "la puerta crujió, y la puerta cedió"; "the repeated noun slows the beat of the action. Read it aloud and decide which one you need."

## 4. Where it goes

Observations tied to a quote: `add_annotations` in your own layer (name it "Writing coach") on the chapter or document, as type "note" or "praise". Never use `replacement`: it is for mechanical fixes, and a coach does not supply text. Patterns across chapters: a separate document with `create_doc`. The chat sums up. Do not use `propose_edit` or any replace tool.

## Check before you answer

- Between three and five observations, ordered, each with a quote.
- No observation contains a sentence the author could paste in.
- One strength is named.
- The text of the author is unchanged.
- The advice fits their guide and voice, not a generic style.

## Report

In the chat: where the notes are, the top two observations, and one exercise to practise (for example "write the scene again in three lines of dialogue only"). The author does the rewriting.
