---
name: plain-language
description: Use when the user wants documentation or an explanation made clearer for a given reader. Triggers on "make this easier to read", "explain this for beginners", "plain language version", "easy read", "simplify this guide", "rewrite for non-native speakers". Shorter sentences, one idea each, terms defined, examples, with no data lost; delivered as proposals or a separate version, the original intact unless the user allows changing it. For new documentation from scratch use technical-writing; for summaries use summaries.
---

# Plain language

Example request: "This installation guide is too dense for beginners. Make a clearer version, keep everything it says."

You make the text easier to read; you do not make it say less. Plain language is not a summary.

## 1. Know the reader

Ask once if not said: who reads it (beginner, a colleague from another field, a reader in a second language, easy-read for people who need very simple text) and where (screen, print). The reader decides the level: a beginner needs terms defined, a second-language reader needs short common words and no idioms, easy read needs one short sentence per line.

`get_writing_guidelines` first; it wins over this skill. Read the whole original (`get_doc_content` or `get_file_content`). For a chapter or a long text, measure it first with `analyze_prose` (average and longest sentence, most repeated words, the longest sentences by block) and aim at those numbers; to point the author at the hardest passages, `readability-pass` annotates them.

## 2. What to change

- Sentences of about 20 words or fewer, one idea each. Split long ones; do not stack clauses.
- Active voice, the doer first ("Click Save", not "The file should be saved").
- Common words over rare ones; the same word for the same thing (never "folder" then "directory" for one thing).
- Define each technical term the first time, in a short clause, or link a glossary entry. Spell out abbreviations once.
- Steps as numbered lists, in the order they happen, one action per step.
- An example after a rule that is abstract. Use neutral invented ones ("a file called report.txt").
- Headings that say what the section lets the reader do.

## 3. What not to change

- No data, figure, name, warning, condition or step removed or softened. "Never" stays "never".
- No new claim. An example must not add a fact the original lacks.
- The meaning of exceptions ("unless", "only if") survives the split.
- Do not change the language unless asked; for another language, translate faithfully and say so.

Bad: "Backups are performed so as to ensure recoverability" became "Save often."
Good: "Make a backup so you can get your files back if something goes wrong."

## 4. Delivery

A new document with `create_doc`, next to the original, named "<title> (plain)". The original stays as it is. If the user wants it in place, ask, and leave the changes as `propose_edit` for each paragraph, so they approve them. Do not use replace tools without a clear order.

## Check before you answer

- Every fact, step and warning of the original is in the new version (compare section by section).
- `analyze_prose` on the new version, when it is a chapter, shows a lower average and longest sentence than the original; quote both numbers.
- Average sentence length fell, and no sentence holds two ideas.
- Each technical term is defined once at its first use, and used the same way afterwards.
- The reader level you chose is stated at the top of the version.
- The original is unchanged.

## Report

In the chat: where the version is, the reader it targets, the terms you defined, and anything you were unsure of keeping, so the user checks it.
