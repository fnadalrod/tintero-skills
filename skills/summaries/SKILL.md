---
name: summaries
description: Use when the user asks Tintero for a summary of a topic, a chapter or a technical document, a one-page review sheet, or a version at a given level (short summary, study summary, executive summary). Triggers on "summarise this unit", "make me a review sheet", "everything on one page", "an executive summary of this spec", "what is in this chapter, short".
---

# Summaries and review sheets

Example request: "A short summary of unit 2 to review on the bus."
The tool descriptions say where to save and that nothing outside the notes goes in. This skill is about what makes the summary good to use.

## 1. Before writing

1. `get_writing_guidelines`: the project guide wins over this skill.
2. Read the whole source (`find_document`, `get_doc_content` or `get_file_content`). `summarize_document` costs the user time and quota and compresses without your judgement: use it only for a very long document you could not read.
3. Pick the level. If the user did not say, choose from the purpose and tell them which you chose:
   - Short summary: 3 to 6 lines, the thesis and the one result that matters. A fifth of the source at most.
   - Study summary: a third of the source or less. Every fact the user can be asked about, with its why.
   - Executive summary: what was decided or found, why it matters, what is needed from the reader. No method, no background they already know.
   - One-page review sheet: the study summary cut to what fits one page (about 350 words), as a list of facts and causes.

## 2. What makes it good

- **Faithful.** Every figure, date, name and term is written exactly as in the source. Check each number against the text before saving. If two figures in the source contradict each other, keep both and flag it in the chat; do not choose.
- **Nothing added.** No general knowledge, no "this will be in the exam" unless the notes say so, no conclusion the source does not draw. A generalisation ("always", "the first") only if the source makes it.
- **Structured by ideas, not by the order of the text.** Group by cause, consequence, actors, definitions, or by question the reader will ask. Do not summarise paragraph by paragraph.
- **Keep the thread.** For topics with a process, each step says why it leads to the next ("the light reactions make the ATP the Calvin cycle spends"), not only a list of facts.
- **Drop the anecdotal.** Keep what has a date, a name, a cause or a consequence. Cut scene-setting and examples that only illustrate.
- **Dense phrases, short sections.** A heading per idea, one to three lines under it, key terms in bold.

Bad: a paragraph that retells the chapter in the same order, with "around the middle of the century" where the source says "1929".
Good: "Causes: shares bought on credit and farm overproduction. Trigger: the crash of October 1929. Result: bank failures and 25% unemployment by 1933."

## 3. Technical documents

Lead with what the reader can do or must decide. Keep exact names of commands, parameters, versions and limits in code format. Put warnings and breaking changes first, not in order of appearance.

## 4. Save and report

Create a new document with `create_doc`, named for what it is ("Topic 2 summary"), next to its source, and link the source at the top with `[text](tintero://doc/<id>)`. Never edit the source. In the chat: where it is, the level you chose, anything you flagged as contradictory or unclear. Do not paste the summary back.
