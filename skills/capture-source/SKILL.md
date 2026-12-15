---
name: capture-source
description: Use when the user gives a URL, a PDF, a paper, an article or pasted text and wants it kept as a citable source with reading notes inside Tintero. Triggers on "save this paper", "add this article to my sources", "read this link and take notes", "summarize this PDF with quotes", "cite this web page later". Creates the source with only the data the source states, then a reading note with ideas and verbatim quotes with page or section, linked to related notes. For text with no citation needs, just file it.
---

# Capture source

Example request: "Read this article (URL) and keep it with my notes on sleep and memory."

Two results: a source with citation data, and a reading note. Tintero cites from the source, so a wrong field becomes a wrong citation everywhere.

## 1. Read it

1. `get_writing_guidelines`; it wins over this skill.
2. Read the material with your own means (fetch the URL, open the PDF or file, or use the pasted text). If you cannot read it, say so; do not write notes from the title or from memory.
3. `list_sources`: if it is already there (same DOI, URL or title), reuse it and skip to step 3.

## 2. Create the source

Call `create_source` with what the source itself shows: title, authors, year, journal or site, publisher, volume, issue, pages, DOI, URL.

- A field the source does not give stays empty. No guessed year, no "et al." authors, no DOI built from memory. Say in the chat which fields are missing so the author can fill them.
- For a web page, set `accessedAt` to today and `kind` to the web page type.
- Put in `notes` only what helps the author find it again (where it came from), not your summary.

## 3. Write the reading note

A new document with `create_doc`, titled with the author and short title of the source. Sections, in this order:

1. Core idea: two or three sentences, in your words, of what the source claims.
2. Key points: bullets, one claim each, with its figure or name exactly as written.
3. Quotes: each verbatim between quotation marks, followed by its locator (`p. 23`, `section 3.2`, or the heading). A quote without a locator is not allowed: if a PDF has no page numbers, use the nearest heading.
4. What the source does not say or leaves open (limits, sample, date of the data).
5. Related notes: links `[title](tintero://doc/<id>)`.

## 4. Link it to the project

Find related notes with `find_passages` on the main subject and `list_docs`. Add a link in the new note to each strong match. To make the new note reachable, add a single "See also" line at the end of the best related note with `append_doc_content`; do not rewrite anything else.

## Check before you answer

- Every quote appears word for word in the material.
- Every quote has a locator.
- No source field is filled that the material does not show.
- The source exists once in `list_sources`.

Good: `"Participants slept 7.2 hours on average" (p. 4)`. Bad: a paraphrase inside quotation marks, or a quote with no page.

## Report

In the chat, three lines: the source created (or reused) and the fields missing, the note and where it lives, and the notes it links to. Do not paste the note. Offer `insert_citation` in the place the author chooses; do not type citations by hand.
