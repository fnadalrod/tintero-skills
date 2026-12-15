---
name: vault-migration
description: Use when the author wants to bring notes from Obsidian (or another Markdown vault with [[wikilinks]]) into a Tintero project, pasted in the chat or read from disk when the agent has file access, keeping the links between notes working inside Tintero. Triggers on "move my Obsidian notes", "import my vault", "bring these notes over with their links".
---

# Vault migration

Example request: "I'm moving from Obsidian. Here is a note with [[wikilinks]] and a tag; bring it over so the links work."
One note becomes one document. Wikilinks become internal links. The text is otherwise moved as it is: no rewriting, merging or summarising.

## 1. Inventory

1. Collect the notes: the ones pasted (each title is the file name without `.md`), or the files you can read. If the vault is large, say how many notes and folders, and agree on the scope before creating anything.
2. For each note: title, body, frontmatter (`tags`, `type`, aliases) and every wikilink: `[[Note]]`, `[[Note|alias]]`, `[[Note#Heading]]`.
3. `list_docs`: notes whose title already exists in the project. Do not create a duplicate; ask whether to skip it or link to the existing one.
4. `get_writing_guidelines`, and ask once where the notes go if the author did not say (a new folder with the vault's name is a good default; `create_folder`).

## 2. Create every document first

Create all the documents with `create_doc`, named exactly as the notes, keeping the vault's folders as folders. Create them with the text but without wikilinks yet, or empty; what matters is having every id before writing any link. Keep a map: note title → document id.

## 3. Rewrite the links

For each note, replace every wikilink in its body and write the full text with `update_doc_content`:

- `[[Note]]` → `[Note](tintero://doc/<id>)`.
- `[[Note|alias]]` → `[alias](tintero://doc/<id>)`: the alias is the visible text.
- `[[Note#Heading]]` → a link to the document; the heading part is lost, so mention it in the report.
- A wikilink to a note that did not come along → plain text (the alias, or the title), and list it in the report.
- Embeds (`![[...]]`) and attachments: plain text with the file name, and list them.

When done, no `[[` should remain in any migrated document.

## 4. Metadata and sheets

- Frontmatter `tags` → the document's keywords with `update_doc_metadata`. Drop the frontmatter block from the text.
- Notes typed as a character, a place or another entity: offer to create a character or worldbuilding sheet as well, and do it only with a yes. The document is still created.

## 5. Report

A short list: documents created (and folder), links made, wikilinks left as plain text and why, anything skipped as a duplicate.

## What to leave to the author

Deleting or changing anything in the vault, merging notes, and creating sheets they did not ask for.
