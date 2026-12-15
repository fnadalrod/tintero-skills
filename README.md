# Tintero skills

[Leer en español](README.es.md)

Skills for AI agents (Claude Code, Codex, Cursor) connected to the MCP server of Tintero for desktop. They help you use Tintero as a second brain for writing, documentation, study and research, not only for novels.

Tintero's MCP server already explains its tools and how to use them well. These skills add what it does not do by itself: multi-step workflows, and the criteria that make a result good (summaries, tests, outlines, documentation, sheets, reviews). What to read first and in what order, what the agent keeps in its own memory, what it leaves to you, and when it asks before acting.

## Requirements

- Tintero for desktop, with the MCP server turned on in Settings > Advanced > MCP.
- An agent connected to that server. Each skill uses only the tools you allow; if one is missing, the agent says so and skips that step.
- Some skills write to the agenda, the goals or the agent guide. They ask you first, so the "Ask the author" permission (`ask_author`) helps but is not required: without it they ask in the chat.

## Skills

### Second-brain workflows

| Skill | What it does |
| --- | --- |
| `session-briefing` | At the start of a session, a short briefing: what changed since last time, goals, overdue and upcoming agenda, pending notes. At the end, it leaves a mark for the next one. |
| `review` | Daily, weekly or monthly review: words and minutes, goals, agenda, documents touched, and one next step you can add to the agenda. |
| `goal-cascade` | Breaks a long-term objective with a deadline into dated milestones and writing goals, and creates them only after you approve the plan. |
| `learn-preferences` | Records each correction you make to the agent; when the same one comes back, it proposes adding it as a rule to the project's agent guide. |
| `vault-migration` | Brings Obsidian notes into Tintero: one note per document, `[[wikilinks]]` turned into internal links, frontmatter tags into keywords. |

### Quality of results

| Skill | What it does |
| --- | --- |
| `summaries` | Summaries of a topic, a chapter or a technical document at the level you need (short, study, executive, one-page review sheet): faithful to the source, exact figures and names, structured by ideas. |
| `practice-exams` | Multiple-choice tests, per topic or a mock exam of the whole syllabus: plausible distractors, balanced options, cause and comparison questions, explanations; and how to correct a test you took. |
| `explain-topic` | Explains a topic from your notes at the level you ask, as a chain of causes with an example and a comprehension check, using only what the notes say. |
| `character-and-world-sheets` | Completes or creates character sheets and worldbuilding elements from the text, without inventing and without deleting what you wrote; places linked to what contains them. |
| `timelines-grids-maps` | Timelines, plot grids and structure maps of a story: lanes, plots as columns, cells that say what changes, arrows only where there is a cause. |
| `manuscript-review` | Reviews of a chapter or a dialogue left as annotations and edit proposals, typo fixes, and beta reader reports as a separate document; never rewrites your text. |

### New capabilities on top of Tintero

These combine what the agent does outside (read a web page, a PDF or a file, search the internet, write files) with what Tintero already has (sources and citations, agenda, timelines, goals, internal links, project memory).

| Skill | What it does |
| --- | --- |
| `capture-source` | A URL, PDF, paper or pasted article becomes a source with citation data (only what the source states) and a reading note with ideas and verbatim quotes with page or section, linked to related notes. |
| `research-question` | Investigates a question in your notes and, if you allow it, outside. The synthesis note separates what your notes say from what is new, cites each outside claim, and lists what stays open. |
| `spaced-repetition` | A review plan in the agenda with growing intervals (1, 3, 7, 14, 30 days, fitted to the exam date). Each result reschedules the topic by Leitner boxes, kept in project memory, with no duplicated reminders. |
| `thesis-planner` | For a thesis, final project or long report: chapter structure with word budgets, a schedule back from the deadline (goals, agenda), the bibliography in the configured style, and review milestones. |
| `continuity-review` | A continuity review of a novel on top of the server's `continuity_check`: who knows what and when, ages and dates against the timeline and story calendar, objects and wounds, renames. Each finding with two quotes; report in a separate document. |
| `argument-check` | Logic of an essay, report or documentation: unsupported claims, conclusions that do not follow, terms with two meanings, contradictions, figures that disagree between sections. Quotes and proposals; it never rewrites without permission. |

### Ethical uses: learn and review, the AI does not write for you

These help, teach, check and organise. None of them writes your work for you: they give observations, hints and reports, and what changes in your text is your decision. When they leave marks on a chapter or document, they go as annotations (a layer of their own, after reading the ones already there) that never change the text.

| Skill | What it does |
| --- | --- |
| `exercise-sheets` | Development exercises, problems or cases from your notes, graded by difficulty, with the solutions and a marking scheme in a separate document so you do not see them. Multiple-choice is `practice-exams`. |
| `exercise-review` | Corrects your answers to a sheet: right, partly right or wrong per exercise, with the reason citing your notes, the exact mistake and a hint. It does not rewrite your answers or hand you the solution unless you ask. |
| `syllabus-outline` | An overview of a whole syllabus: index, key ideas of each topic and relations (cause, continuation, contrast), as a flow map or a document with links to every topic. |
| `socratic-tutor` | Guides you with questions and graded hints, only from your notes. It gives the answer only if you ask after trying. |
| `writing-coach` | Feedback so you improve your own text: a few prioritised observations with a quote, the reason and a direction, never replacement text. |
| `readability-pass` | Measures the complexity of each chapter with `analyze_prose` and annotates the densest passages for an easy-read version or a given audience; it does not rewrite. |
| `fact-check` | Checks the claims of a document against your sources and notes: confirmed, contradicted (with the source) or without source, in a separate report. |

Each `SKILL.md` includes an example request.

## Experimental skills

`experimental/` holds eleven more skills that are not in the plugin: in our tests they did not do better than the agent with Tintero alone, or we could not test them. They are `ask-the-base`, `ingest`, `lint`, `meeting-notes`, `outlines-and-flowmaps`, `study-pack`, `relink`, `plain-language`, `technical-writing`, `pdf-to-chapters` and `ai-contributions-report`. Install them with `--experimental`, or copy them by hand.

## Install

### Claude Code (recommended: as a plugin)

```
/plugin marketplace add fnadalrod/tintero-skills
/plugin install tintero-skills@tintero
```

To update: `/plugin marketplace update tintero`. While the repository is private, Claude Code clones it with your git credentials, so you need access to it (for example a `gh auth login` session).

### With the installer (Claude Code without the plugin, Codex, Cursor or any folder)

Clone the repository and run the installer. It copies the skills into the folder each agent reads skills from:

```
git clone https://github.com/fnadalrod/tintero-skills.git
cd tintero-skills
./install.sh claude              # ~/.claude/skills, every project
./install.sh claude --project .  # .claude/skills, that project only
./install.sh codex               # ~/.codex/skills
./install.sh cursor --project .  # .cursor/skills
./install.sh --dir PATH          # any other folder
```

- `--link` symlinks instead of copying, so `git pull` updates them.
- `--experimental` also installs the ones in `experimental/`.
- `--uninstall` removes them.

On Windows, the same with `.\install.ps1 claude`, `.\install.ps1 cursor -Project .` or `.\install.ps1 -Dir PATH`.

Codex and Cursor have changed their skills folder before. If your version reads another one, use `--dir`. If it does not read skills, paste the content of a `SKILL.md` into a project rule.

### Connect the agent to Tintero

In Tintero, open **Settings > Advanced > MCP**, turn on **Enable the MCP server** and press **Apply**. Under **Connect your agent**, **Connect** sets up Claude Code, Cursor or Claude Desktop, with no port or token to copy. For Codex or another agent, put the address from **Listening at** (with `/mcp` at the end) and the **Access token** from the **Advanced** section into its MCP server settings. Then restart the agent.

## For contributors

Contributions are welcome. Before sending a skill, test that it does better than the agent with Tintero alone: how, and what makes a good skill here, in [CONTRIBUTING.md](CONTRIBUTING.md).

`catalog.txt` lists the tool and prompt names of Tintero's MCP server. Skills may only name tools that exist there.

```
python3 scripts/refresh_catalog.py [path-to-tintero/src/app/application/services/mcp]
python3 scripts/check.py
```

`check.py` checks the frontmatter of each skill (`name` equal to its folder, `description` present and under 1024 characters) and that every tool name in backticks is in the catalog. It exits with 1 and lists what is wrong.

## License

MIT. See [LICENSE](LICENSE).
