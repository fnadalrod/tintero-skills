---
name: ask-the-base
description: Use when the author asks Tintero a question to be answered only from what their own project says (notes, documents, research, chapters), with each point traced to the note it comes from. Triggers on "answer only from my notes", "what do my notes say about", "according to my documents", "where did I write that". To write a synthesis note with outside sources, use research-question.
---

# Ask the base

Example request: "How does photosynthesis feed cell respiration? Use my notes and cite them."
Answer from the project and nothing else. What the agent knows from elsewhere stays out, even when it is true: the author wants to know what their base says, gaps included.

## 1. Search

1. Split the question into the facts it needs (for "how does photosynthesis feed cell respiration?": what each process makes, where, what one takes from the other).
2. `find_passages` with `in: "all"` for each part, written with the words the notes would use. Then `search_prose` with `in: "all"` for the exact names, dates and terms the first hits give you: it finds the other places that mention them.
3. Read around each useful hit (a few blocks before and after) so you quote it in context, and note its title.
4. Stop when every part has a source or you have searched it two or three ways without one.

`summarize_document` costs the author time and quota; use it only if they ask for an overview of a long document.

## 2. Answer

- Short, in the language of the question.
- Every statement carries its source in a way the author recognises: "(Topic 4)", "(Meeting minutes, 3 March)". Use the note's title, as it appears in the project.
- Names, dates and figures exactly as the notes give them. Quote briefly when the wording matters.
- Connect facts only as far as the notes do. If two notes give a cause and an effect but none says one led to the other, say that the notes do not state the link.
- If the notes contradict each other, give both versions with their sources.
- What is not in the base, say so plainly ("Your notes don't say how much ATP each glucose gives"). Do not fill the gap; you may offer to search further or suggest where it would fit.

## 3. Change nothing

This skill only reads. If you spot an error or a gap worth noting, mention it in one line at the end; the author decides.
