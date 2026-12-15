---
name: ai-contributions-report
description: Use when the user wants to know, or declare, what the AI changed in their project, for a period or a session. Triggers on "what did the AI change", "report of AI use for my editor", "declare AI use in my thesis", "which documents did you edit", "show me your changes". Builds a faithful per-document report from the history Tintero keeps and says how to undo each change; it never invents changes and says what it cannot see. For restoring from backups use the backup tools; for a review of the text use manuscript-review.
---

# AI contributions report

Example request: "I must tell my publisher how the AI was used on the manuscript. Give me a report of what you changed in November."

Transparency, not a defence. State only what the project's records show.

## What can and cannot be known

Be clear about this in the report.

- **Visible**: for each chapter or document, the local history (`list_file_history`): entry, time, label and who replaced that text (`by`: agent, plugin, author or app), plus whether it was in this session. Snapshots of a chapter (`list_file_snapshots`). Annotation layers and who launched them (`list_annotation_layers`, `get_annotations`). Backups (`list_backups`).
- **Not visible**: the call log of the connected agent is kept only in memory, only for the open project, and is not readable through the tools. Edits made in another session by another agent appear in the history only as "agent". Text that the author typed after pasting AI output looks like the author's. Brainstorming that never reached the project is not recorded.

Say these limits in the report; do not fill them with guesses.

## 1. Gather

1. `get_writing_guidelines`; it wins over this skill.
2. Ask the period if not given (default: since the last report, or the last 30 days). Read `memory_get` for an earlier report date.
3. `list_files` and `list_docs`; for each item, `list_file_history` and keep entries in the period whose `by` is agent or plugin.
4. For chapters, `list_annotation_layers` for layers the agent or a plugin launched in the period.
5. `list_notes`, `list_agenda_entries` and the other items you created only if the user wants those too.

## 2. Report

A new document with `create_doc`, "AI contributions: <period>":

1. Scope: project, period, date of the report, what was checked and what cannot be seen.
2. Per document, only those with entries: link `[title](tintero://doc/<id>)`, number of agent entries with times and labels, size before and after in words when the history gives it, and the kind of change in plain words only if you can tell from the entry.
3. Annotations and other layers: what was left as remarks, not text.
4. How to undo: per document, `restore_file_history` with the entry that precedes the first AI change; or `undo_agent_changes` if the change is from this session. The report only says how; it does not undo.
5. A draft statement of use the author can edit, built from the facts and nothing else ("the agent edited 4 documents between 2 and 28 November, see detail"). The author decides what to declare.

Bad: "The AI helped with most chapters."
Good: "Chapter 3: 2 agent entries, 12 Nov 10:14 and 10:20, 3,120 to 3,240 words. Restore point: entry before 10:14."

## Check before you answer

- Every line comes from a history entry, a layer or a snapshot you read; nothing is inferred.
- The limits are stated, and the period matches the request.
- Each document listed has its undo path.
- No change was undone or made while building the report.

## Report

In the chat: the period, how many documents have AI entries, where the report is, and what could not be known.
