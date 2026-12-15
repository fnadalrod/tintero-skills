---
name: lint
description: Use when the author asks Tintero for a health check of their notes, documentation or research (facts that contradict each other across documents, notes nobody links to, broken internal links, old notes that newer ones contradict, characters or entities never mentioned). Reports first and changes nothing unless the author approves each fix. Triggers on "do my notes disagree anywhere", "is my wiki consistent", "find orphan notes", "clean up the base". For logic and figures inside one document, use argument-check; for a novel, continuity-review.
---

# Lint

Example request: "Go through my notes and flag anything that clashes: dates, figures or names that disagree between notes. Report only."
A health check of the project as a knowledge base. By default it only reports. A contradiction is information for the author to settle; you do not know which side is right.

## 1. Scope and inventory

1. `get_writing_guidelines`: language and format of the report.
2. `list_docs` and `list_files`: ids, titles, `treePath`, `lastModified` and `links` of every note. In a study or research project the notes may be chapters.
3. If the author named a part ("only the topic notes", "the API docs"), stay inside it. If the base is large, say what you covered.

## 2. Checks

Run the ones that fit the request; "contradictions" alone means only the first.

- Contradictions: the same fact (a date, a figure, a name, who did what) given differently in two places. Read the notes in scope, list the concrete facts each states, and for each fact that appears more than once compare the values. `search_prose` with `in: "all"` on a name or a number finds every place that states it; `find_passages` with `in: "all"` finds the places that state it in other words. Quote both versions, each with its note.
- Stale notes: among the contradictions, mark the side whose note has the older `lastModified` when a newer note says otherwise. It is a hint for the author, not a verdict.
- Orphans: notes that nothing links to, by `list_backlinks` on each id. Leave out the obvious entry points (an index, the agent guide, the root of a folder).
- Broken links: entries in `links` whose id is no longer in the listings, and `tintero://doc/` links in the text pointing to an id that does not exist.
- Unmentioned entities: characters (`list_characters`) and worldbuilding entries (`list_worldbuilding`) whose name `search_prose` with `in: "all"` does not find anywhere.

## 3. Report

Grouped by check, most serious first (contradictions, then broken links, stale notes, orphans, entities). Each finding in one or two lines: what, where (note titles, and the exact wording for a contradiction), and the fix you would propose. If a check found nothing, say so in one line. No padding.

## 4. Fix only what is approved

Ask which findings to fix (with `ask_author` if the author is not in the chat). Change only those, with the smallest edit: one block with `edit_blocks`, a link added or removed, never a rewrite of a note. For a contradiction, change only the side the author says is wrong, to the value they give. Report what you changed.

## What to leave to the author

Which version of a fact is right, deleting or merging notes, and whether an orphan should be linked or removed.
