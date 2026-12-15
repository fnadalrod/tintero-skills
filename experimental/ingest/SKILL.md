---
name: ingest
description: Use when the author hands Tintero a source to keep (pasted text, class notes, meeting minutes, an excerpt from a web page or a PDF) and wants it filed in their project, either added to an existing note or as a new document linked to the related ones. Triggers on "save this in my notes", "add this to unit 2", "file these minutes", "keep this with the rest". To extract a citable source with quotes, use capture-source; for meeting minutes, decisions and tasks, use meeting-notes.
---

# Ingest

Example request: "Here are my notes from today's lab on enzymes (they go with unit 2). Keep them with the rest."

Put one source where the author will find it again, tidied and linked to what it relates to. Order it; do not add to it. Every name, date and figure stays as the author gave it.

## 1. Find its place

1. `get_writing_guidelines`: format and language for what you write.
2. Where the notes live: `list_docs` and `list_files` (in a study or research project the notes may be chapters, often in a folder). Read the `treePath` to see how the author organises them.
3. The related notes: the ones the author named, plus `find_passages` with `in: "all"` on the main subject of the source. Read the best match before deciding.

Then decide, in this order:

- The author named a note ("they go with unit 2"), or one note clearly covers the subject: add to it at the end (`append_file_content` for a chapter, `append_doc_content` for a document), under a short heading such as the date or the occasion ("Class of Thursday"). Add only; never rewrite what was there.
- Nothing covers it: a new document with `create_doc`, in the same folder or under the note it belongs to, with a title that says what it is.
- If two places fit equally, ask once, with the two options.

## 2. Tidy, do not invent

- Turn the raw text into short paragraphs or bullets grouped by subject, in the order of the source.
- Keep every fact; drop only filler ("um", "as I said"). No conclusions, context or dates that the source does not have. If something is unclear (a name half written, a number that looks wrong), keep it as written and point it out in the chat.
- Link the related notes inline with `[text](tintero://doc/<id>)`, with ids from the listings: in a new document, link the note it belongs to; when adding to an existing note, link any other note the new part mentions. A new document should also be reachable: add one link to it from the note it belongs to (a "See also" line at the end), not a rewrite.

## 3. Sources

If the material comes from something citable (a book, an article, a web page, a report) and the author gave its details, check `list_sources` and add it with `create_source` only if it is not there. Name the source in the text; Tintero's citations go in where the author places the cursor, so offer `insert_citation` rather than typing one.

## 4. Characters, places and other entities

Update character or worldbuilding sheets only if the author asked for it. Otherwise, mention in one line which sheets the new material touches.

## 5. Report

In two or three lines: where it went (new document or which note, and the heading), what it links to, and anything you flagged as unclear. Do not paste the content back.

## What to leave to the author

Merging or reorganising existing notes, deleting the raw version, and any correction of their facts.
