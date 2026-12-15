---
name: readability-pass
description: Use when the user wants to know how hard a chapter or document is to read and where, for an easy-read version or a given audience. Triggers on "how complex is my text", "is this too hard for teenagers", "find the long sentences", "readability of each chapter", "where is my text dense", "easy read check". Measures with analyze_prose per chapter and annotates the densest passages with a reason and a direction; never rewrites. It does not rewrite; for spelling use the proofread_chapter prompt.
---

# Readability pass

Example request: "My guide is for first-year students. Tell me which chapters and passages are too dense."

It finds where a text is hard and says why. Simplifying it is the author's job, or a separate simpler version if they ask for one.

## 1. Fix the audience

Ask once if not said: who reads it (age, level, second-language readers) and the target. If the author gives none, use a plain default: sentences of about 20 words on average, none above 40, and say that it is a default. `get_writing_guidelines` first; it wins over this skill.

## 2. Measure

1. `analyze_prose` (mode "style") over the chapters in scope. It counts without AI: average and longest sentence, dialogue share, adverbs, most repeated words, close repetitions and the longest sentences with chapter and `blockIndex`. Do not estimate these by eye.
2. A table per chapter: words, average sentence, longest sentence, and whether each is over the target.
3. Read the passages it points to (`get_file_content` with format "blocks", or `get_doc_content`) before judging them. A long sentence that is a clean list is fine; a short one with three negations is not. What is hard besides length (undefined terms, nested clauses, abstract nouns) you judge from the text and mark as your reading.

## 3. Annotate

Read `list_annotation_layers` and `get_annotations` first so you do not repeat existing marks. Then `add_annotations` in your own layer ("Readability"), up to 24 per document, the worst first. Each mark: a verbatim `quote`, type "note", a comment with the measure ("52 words, target 25") and the direction ("two ideas: where would a full stop go?"). No `replacement`: it is for mechanical fixes, and a sentence split is the author's decision. For a text with no editor view, a separate document with `create_doc`.

Bad: "Too complex." Good: quote "Cuando el sistema, que se había configurado antes de la migración, falla, ..."; "46 words and a clause inside a clause. Which is the main idea?"

## Check before you answer

- Every number comes from `analyze_prose`, per chapter, with the target stated.
- Each annotation has a verbatim quote, a measure or reason, and a direction, and no replacement text.
- Existing layers were read and not repeated.
- The text of the author is unchanged.

## Report

In the chat: the table summary (chapters over target), the three hardest passages, and where the annotations are. Offer a separate simpler version, and measure again after the author edits.
