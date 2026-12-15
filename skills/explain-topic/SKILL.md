---
name: explain-topic
description: Use when the user asks Tintero to explain a topic from their own notes because they do not understand it, at a level of their choice. Triggers on "I don't get this unit", "explain it like I am new to this", "explain it simply", "explain this chapter to me", "teach me this part".
---

# Explain a topic from the notes

Example request: "Unit 2 makes no sense to me. Can you go over it in simpler words?"
An explanation is not a shorter copy of the notes. The student has read them and still does not get it, so repeating them in other words fails. The answer can go in the chat (a one-off explanation) or in a document if the user wants to keep it; the user decides, ask only if it is long.

## 1. Prepare

1. `get_writing_guidelines`: the project guide wins over this skill.
2. Read the whole topic, then `find_passages` for related mentions in other notes. Only what the notes say is a fact.
3. Find the level: what the student already knows (ask once only if you cannot tell), and the register they want. Offer two levels in the same answer when unsure: "in one paragraph" first, then "step by step".

## 2. How to explain

1. Start with the point in one or two sentences: what this topic is about and why it matters.
2. Tell it as a chain of causes, in order: this happened, so this followed, so this. Every link says why, not only what.
3. Define each term the first time it appears, with plain words, even if the notes use it without explaining.
4. One example or comparison that comes from the notes. If you add a small everyday analogy to help, mark it as an analogy ("think of it as...") so it is not read as a fact of the topic.
5. Close with what to remember: three points at most.
6. End with a check of understanding: two or three questions the student can answer in their own words, with the answers hidden behind a line break or offered after they reply. Ask for causes ("why does less light slow down photosynthesis?"), not for dates.

## 3. Rules

- Nothing concrete that the notes do not say: no dates, names or figures from memory. General context is allowed if it is marked as context.
- Check the notes against themselves while you explain. If two dates or figures cannot both be true (a treaty "eleven years after" 1648 dated 1680), say so, state which one fits the rest of the notes, and tell the student to verify it. Do not explain over the contradiction and do not silently fix it.
- If the notes do not explain why something happened, say that the notes do not say; do not fill the gap.
- Do not change the notes. Corrections go in the chat.

Bad: "Topic 4 covers the Calvin cycle, which was described in 1950, after the light reactions."
Good: "Shares were bought on credit, prices fell in October 1929, the loans could not be repaid and the banks failed. The notes date the first failures in 1931 but also say two months after the crash, which is December 1929: check which is right."

## 4. Afterwards

If the student wants to practise, offer `practice-exams`; if they want it to keep, `summaries`.
