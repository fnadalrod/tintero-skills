---
name: pdf-to-chapters
description: Use when the user wants a PDF (book, syllabus, class notes, manual) brought into Tintero split into chapters or documents. Triggers on "import this PDF", "turn this PDF into chapters", "split this book by chapter", "put my syllabus PDF in Tintero", "pass these notes to documents". Detects the structure, creates one chapter or document per section in order and in the right folder, and transcribes faithfully: no summarising, no rewording. Says so when the PDF is scanned or unreadable. For a single pasted excerpt, use ingest; for a citable source with quotes, use capture-source.
---

# PDF to chapters

Example request: "Here is the PDF of my course notes. Put it in Tintero, one document per topic."

You read the PDF with your own means (Tintero has no PDF import tool). The job is transcription and placement, not editing: the text that lands in the project is the text of the PDF.

## 1. Before you start

1. Ask once, only if not said: does the user have the right to use this material (their own text, a licence, a permitted copy)? Do not import a commercial book the user does not own or may not copy.
2. `get_writing_guidelines`; it wins over this skill (language, headings, format).
3. If the PDF has no selectable text (scanned pages, garbled characters, images of text), say so and stop. Offer to import only the pages that read well. Never fill gaps by guessing words.

## 2. Find the structure

1. Use the table of contents if there is one; otherwise the headings and the numbering ("1.", "1.1", "Chapter 2", "Unit 3").
2. Write the plan before creating anything: folder or unit, then the list of chapters with page ranges. Show it and wait for a yes when the PDF is long (more than about 10 sections) or the structure was a guess.
3. Chapters of a book that the author writes are `create_file`; notes, syllabus, manuals and reference material are `create_doc`. If unsure, ask: documents have no order and sort by name, so put the number in the title ("03 Cell membrane").
4. Units or parts become folders (`create_folder`); put each item in it with `parentId`. Check `list_folders` first so you do not duplicate one.

## 3. Transcribe faithfully

- One chapter or document per section, in the order of the PDF. Long ones: the first part with the create tool, the rest with `append_file_content` or `append_doc_content`.
- Write Markdown and let the tool convert it. Keep headings, lists, tables, footnotes and quotations as they are. A table stays a table; an unreadable one is flagged, not rebuilt from guesses.
- Clean only the print artefacts: line breaks inside a paragraph, a word split by a hyphen at the end of a line, running headers, footers and page numbers repeated on each page. A hyphen that belongs to the word ("well-known") stays.
- Do not summarise, shorten, correct, translate or modernise. A typo in the original stays; mention it in the chat if it looks like a conversion error.
- Images and figures: leave a line such as "[Figure 2: not imported]" at their place and list them in the chat.

Bad: a chapter reduced to three bullets, "intro" rewritten more clearly.
Good: the same paragraphs, joined where the page broke them, with the page numbers gone.

## Check before you answer

- The number of items created equals the number of sections in the plan, in the PDF order.
- No sentence of the original is missing or paraphrased: compare the first and last paragraph of each chapter and one at random.
- No header, footer, page number or end-of-line hyphen remains inside the text.
- Tables, lists and footnotes are present, or listed as flagged.
- Everything sits in the planned folder (`list_files` or `list_docs` show the `treePath`).

## Report

In the chat: how many items were created and where, the structure you detected, what you flagged (illegible pages, figures, doubtful tables), and the reminder that the original PDF is untouched. No pasted text.
