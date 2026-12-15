---
name: technical-writing
description: Use when the user asks Tintero to write or improve product documentation, a user manual, API docs, a how-to guide, a reference page, a decision record, a glossary or release notes, including in a project made from the Technical Documentation template. Triggers on "document this feature", "write a guide for", "write the reference for", "record this decision", "release notes for version", "set up the docs". To check a document for unsupported claims or figures that disagree, use argument-check.
---

# Technical writing

Example request: "Write the guide for exporting a project, and add the options to the reference."

The reader of documentation is looking for something, not reading for pleasure. Each page type answers one question, and mixing them is the usual failure.

## 1. Before writing

1. `get_writing_guidelines`; it wins over this skill.
2. `list_docs` and `list_folders` to see the structure (the Technical Documentation template has Getting Started, Guides, Reference, Decisions, Glossary, Release Notes and To Document). Put the page in its folder; reuse an existing page before creating one.
3. Get the facts from the source the user gave (code, notes, a spec). Do not document behaviour you did not read. If you cannot verify a detail (a default, a limit), write "to verify" in the page and say so in the chat.

## 2. Page types

- **Getting started.** The shortest route to a first result: what it is in two sentences, what you need, numbered steps, what you should see at the end. No options, no alternatives.
- **Guide per task.** Title is the task in the reader's words ("Export a project to PDF", not "Export module"). Prerequisites, numbered steps with one action each, expected result, what to do if it fails. Link to the reference for every option instead of listing them.
- **Reference.** Complete and dry, same shape for every item: name, what it does in one line, type or values, default, example. Alphabetical or by area. No narrative, no "how to".
- **Decision record.** One decision per document, numbered ("Decision 0007: ..."): Context (what forced the choice), Options considered (each with its cost), Decision (one sentence), Consequences (good and bad, what it makes harder). Status and date at the top. Never edit an old decision; write a new one that replaces it and link both.
- **Glossary.** Term, one-sentence definition, a link to where it matters. Terms the docs use that a newcomer would not know; alphabetical.
- **Release notes.** Per version: date, then Added, Changed, Fixed, Removed, each item one line in terms of what the user can now do. Breaking changes first, with what to do about them.

## 3. Style

- Active voice, present tense, second person. One idea per sentence, short paragraphs.
- Exact names of commands, buttons, files and parameters, in code format or bold as they appear in the product. Same term for the same thing throughout.
- Code and commands in blocks the reader can copy; show the expected output.
- No marketing language, no "simply" or "just".

## 4. Links between pages

Use internal links `[text](tintero://doc/<id>)`, with ids from `list_docs`. Every guide links to the reference entries it uses; every reference entry that has a task links back to its guide; a new term links to the glossary the first time. When you create a page, add its link from the page that should lead to it (the folder's index, "See also"), appending with `append_doc_content`; do not rewrite the page.

## 5. Report

Which pages you created or extended, where they are, and every detail you marked to verify.
