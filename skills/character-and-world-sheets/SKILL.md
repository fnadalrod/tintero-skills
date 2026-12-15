---
name: character-and-world-sheets
description: Use when the user asks Tintero to create or complete a character sheet or a worldbuilding element (a place, faction, object, culture, event) from what the novel or the notes say. Triggers on "update the profile of", "make me a sheet for this character", "add the island to the world", "what do we know about this place", "fill in the profile".
---

# Character and worldbuilding sheets

Example request: "Fill in the sheet for the lighthouse keeper with what the novel says."
`get_writing_guidelines` first; it wins over this skill. What you build goes into the project; the chat only says which sheet and what changed.

## 1. Find out what exists

1. `list_characters` or `list_worldbuilding` before creating anything: the author may have the person or place under another name or alias. Complete the existing sheet; never make a second one.
2. Read the sheet and everything the text says. Use `find_passages` with the name and its aliases across all chapters, including late and long chapters; a character may appear in a scene without a label.
3. Read each scene where the subject appears, not only the first mention.

## 2. Fill it

- **Everything is traceable.** Each trait, goal or relationship must be pointed to in a chapter. An inference is allowed only if a concrete scene supports it, and it is worded as such ("threatens Marta in chapter 12"). Empty fields stay empty: do not invent history, age, appearance or motives to fill them.
- **Complete, not thin.** Look for appearance (clothes, marks), trade, goals, fears, and above all relationships with the other characters and what binds them (a debt, an errand, a promise), each with the chapter where it happens.
- **Never delete or rewrite what the author wrote.** If the text contradicts a field, leave the field and say so in the chat, with the chapter. Add to a field only by extending it.
- **Style asked by the author** (their own headings, short or long voice) comes from the guide; follow it when present.
- Use names and spellings exactly as in the text.

## 3. Places and other elements

- Use a `type` that already exists in the project (`list_worldbuilding` shows them).
- Link, do not mention: a new place sits inside the one that contains it through `parentLocationId`, and lists what it contains. A lighthouse on an island is its own element inside the island, not a sentence in the island description.
- Do not duplicate an element that exists under another name; extend it.
- Fill only what the text says: where it is, what it looks like, what happens there and who goes. Anything missing is left blank or written as a question for the author in the chat.

## 4. Report

One or two lines: the sheet updated or created, the fields you filled, what you left empty because the text does not say, and any contradiction with what was already there.
