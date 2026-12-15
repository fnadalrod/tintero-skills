---
name: fact-check
description: Use when the user wants the claims of a document checked against the sources and notes of the project. Triggers on "fact-check this chapter", "are these dates right", "check my claims against my sources", "verify the figures", "is this supported by my notes". Marks each claim as confirmed, contradicted (with the source) or without source, in a separate report, leaving the document untouched; goes outside the project only if the user allows it. For internal logic use argument-check.
---

# Fact check

Example request: "Fact-check chapter 4 of my report against my sources and notes. Don't change the text."

You compare claims with sources. You do not decide what is true beyond what the sources say.

## Who does what

- `fact-check` (this): claims of one document against the project's sources, notes and, if allowed, outside sources.
- `argument-check`: whether the document is consistent with itself.
- Notes that disagree with each other: report that and do not pick one silently.

## 1. Gather

1. `get_writing_guidelines`; it wins over this skill.
2. Read the document (`get_doc_content` or `get_file_content`).
3. The sources: `list_sources`, `get_source`, and the notes (`find_passages` with `in: "all"`, `list_docs`). Read the passage, not only the title.
4. Outside the project (web, other files) only if the user says yes. Ask once. Without it, "without source" means "not in the project".

## 2. Extract the claims

Take the checkable ones: dates, figures, names, places, quotations, causal statements ("X caused Y"), attributions. Skip opinions, plans and rhetoric. Number them in document order, each with the literal quote.

## 3. Verdicts

One of three per claim:

- **Confirmed**: a source says it. Give the source and the passage.
- **Contradicted**: a source says otherwise. Quote both, say which source and where. Do not decide who is right when two sources disagree; show both.
- **No source**: nothing in the project (or allowed places) supports or denies it. Say what was searched.

A partly supported claim is split ("the year is confirmed, the figure has no source"). Never mark confirmed from memory.

## 4. Output

A new document with `create_doc` next to the original: a count by verdict, then the table or list of claims in order, then the contradicted ones first in a short section. Link the sources with `tintero://doc` links where they are documents. Do not edit the original. If the user wants the marks on the page, add the contradicted and unsupported claims with `add_annotations` in a layer "Fact check" (type "error" or "note", the source in the comment, no `replacement`), after reading `list_annotation_layers` so you do not repeat existing marks; the text stays unchanged. If the user asks to fix, propose the changes, one per contradicted claim, and wait.

Bad: "Looks mostly accurate."
Good: "Claim 7, 'the enzyme works best at 60 °C': contradicted. Source 'Lab notes unit 2': 'optimum near 37 °C'."

## Check before you answer

- Every claim has a verdict and a quote; every confirmed or contradicted one has a source and passage.
- The counts add up to the number of claims.
- Nothing is confirmed without having read the passage.
- The original document is unchanged.

## Report

In the chat: the counts, the most serious contradictions, and where the report is.
