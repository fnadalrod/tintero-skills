---
name: relink
description: Use when the author wants the notes, documents or chapters of a Tintero project linked to each other so they can jump between related topics, or wants every unlinked mention of one document or entity turned into an internal link. Changes only links, never the visible text. Triggers on "link my notes together", "connect related topics", "link every mention of X", "make my notes navigable".
---

# Relink

Example request: "My research notes are islands. Add links where one note mentions what another covers."
Turn plain mentions into internal links, so the base can be walked. The visible text stays exactly as it was: only the link mark is added.

## 1. Targets and mentions

1. `list_docs` and `list_files`: ids, titles and the `links` each note already has. In a study or research project the notes may be chapters.
2. Decide the targets. For one named document or entity, that one. For "link my notes", every note in scope.
3. For each target, the names a reader would use for it: its title without numbering ("Unit 2. Photosynthesis" → "photosynthesis"), the main subject it covers, a character's or place's name. Read the start of each target if the title is not enough.
4. Find the mentions with `search_prose` with `in: "all"` for each name; it gives the note and the `blockIndex`. `find_passages` with `in: "all"` finds mentions in other words, but only an exact phrase can become a link.

## 2. Choose which to link

- At most one link per target per note, on the first mention. At most about ten new links per note.
- For "link my notes", spread the links: go through every target and link it from each note that mentions it, instead of piling links onto one popular target. A base where only one note is reachable has not been linked.
- Skip a note's mentions of itself, mentions inside headings, and notes that already link to that target.
- Link only where the mention means the target (the process of unit 2, not any passing use of the word "light"). When in doubt, skip.

## 3. Write the links

For each note, read the blocks with the mentions, then replace each block with the same text where the mention becomes `[mention](tintero://doc/<id>)`, all in one `edit_blocks` call per note. Copy the text character for character: same words, punctuation and emphasis. If a block changed since you read it, read it again; do not force it.

Do not add "See also" lines or any new text unless the author asked for it.

## 4. Report

Per note: which words now link to which note. Then the targets that no note mentions, in case the author wants to link them by hand. Keep it to a short list.

## What to leave to the author

Links where the mention was ambiguous (list them), and any rewording to make a mention linkable.
