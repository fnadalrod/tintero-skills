---
name: learn-preferences
description: Use whenever the author corrects, rejects or undoes something the agent did in Tintero (wording, format, structure, a habit), to record the correction in agent memory and, once the same correction repeats, to propose turning it into a rule in the project's agent guide. Triggers on "no, I told you", "don't do that", "I prefer", "stop using", "again?".
---

# Learn preferences

Example request: "No, again: in this project the summaries go in bullet points, not paragraphs."

A correction the author has to repeat is a rule nobody wrote down. This skill keeps a tally of corrections in the agent's memory and, when one comes back, offers to write it into the agent guide so every agent follows it from then on.

## When the author corrects you

1. Fix what they asked, first. The tally comes after.
2. Read `memory_get_all` and look under the key `prefs.corrections`: a JSON list of entries `{rule, count, firstSeen, lastSeen, example}`.
3. Phrase the correction as a short, general rule in the author's terms ("Summaries as bullet points", "No em dashes in dialogue"). If an existing entry says the same thing, increase its `count` and update `lastSeen`; if not, add one with `count` 1.
4. Save the list back with `memory_set` under `prefs.corrections`.

Do not record one-off content decisions (a name for this character, a fact in this topic). Only habits that would apply to the next task too.

## When a correction repeats (count 2 or 3)

1. Read the current guide with `get_writing_guidelines`. If the rule is already there, the problem is that you did not follow it: say so, and do not propose it again.
2. Otherwise, propose the rule to the author: the exact line you would add and the section where it would go. Ask with `ask_author` if they are not in the chat.
3. Only with a yes:
   - If there is a guide, add the line to that document with the smallest edit that fits (a literal insertion, not a rewrite of the guide).
   - If there is none, offer to create one: a new document with `create_doc` holding this rule, then mark it with `set_writing_guidelines_doc`. Both steps need the author's yes; creating the document does not imply marking it.
4. Mark the entry in `prefs.corrections` as `"promoted": true` so you do not propose it again.

If the author says no, keep the entry, mark it `"declined": true`, and do not ask about it again unless they bring it up.

## What not to do

- Never write to the guide, or create or mark one, without an explicit yes.
- Never rewrite or reorder the rest of the guide while adding a rule.
- Do not lecture: one sentence to propose, the line itself, and the question.
