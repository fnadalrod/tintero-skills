---
name: syllabus-outline
description: Use when the user wants a whole syllabus, course or subject outlined at once: the index of all topics, the key ideas of each and how topics relate. Triggers on "outline my whole syllabus", "overview of all the topics", "how do the topics connect", "a map of the entire subject", "index with the key ideas of each topic". Produces a flow map or a document linking each topic with tintero://doc links, with relations of cause, continuation and contrast. For summaries of topics, use summaries.
---

# Syllabus outline

Example request: "I have 12 topics for the exam. Give me one overview with the key ideas of each and how they connect."

The unit here is the whole syllabus. For the inside of a single topic, keep nodes short and label every arrow.

## 1. Gather

1. `get_writing_guidelines`; it wins over this skill.
2. Find every topic: `list_docs`, `list_files`, `list_folders` and the `treePath` order. Confirm the list with the user if the notes do not show clearly where a topic starts or ends.
3. Read each topic in full. A key idea you did not read is not listed.

## 2. Per topic

For each topic, three to five key ideas, each in one short line and each present in the notes, with the figure or name that anchors it ("Crash of 1929: stock prices lose a third"). Take the ideas the notes stress (headings, repetitions, definitions), not anecdotes. Keep the notes' order and numbering.

## 3. Relations between topics

Only relations the notes support, each with a label that reads as a sentence:

- **Cause**: topic 3 "leads to" topic 4.
- **Continuation**: topic 5 "continues" topic 4 (same process, later stage).
- **Contrast**: topic 6 "contrasts with" topic 2 (same question, other answer).

Skip a relation if you need to guess it. Fewer than about two per topic read better than a full web. Ask the user when two topics seem related and the notes are silent.

## 4. Which form

- **Flow map** (`create_flow_map_with_nodes`) when the relations are the point: one node per topic (number and name), labelled connections, and `linkedDocument` where the map comes from one document. The key ideas go in each node's `text`. With more than about 25 topics, split by block or unit.
- **Document** (`create_doc`) when the user wants to read, print or edit: one section per topic with the title as a link `[Topic 4](tintero://doc/<id>)`, its key ideas as bullets, and "Relates to" lines linking the other topics. Ids from the listings.
- Both only if asked.

Bad: a map of 12 nodes joined in a line with "then", and ideas copied from the headings.
Good: node "4 Photosynthesis" with "provides" toward "5 Cell respiration", and "contrasts with" toward "2 Fermentation".

## Check before you answer

- Every topic of the syllabus appears once, in order, and links to its document.
- Each topic has three to five key ideas, all found in its notes.
- Every relation has a label and a note that supports it.
- Nothing from outside the notes was added.

## Report

In the chat: where the overview is, how many topics and relations, and the topics whose boundaries or relations you were unsure about.
