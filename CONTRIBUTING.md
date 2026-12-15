# Contributing

New skills, fixes to the ones here and reports of a skill doing the wrong thing are all welcome. Open an issue or a pull request.

## What makes a good skill here

Tintero's MCP server already explains its tools and how to use them well: where to save things, how to read a long manuscript, how to make a timeline or a practice test. A skill earns its place when it adds something the server does not:

- A workflow of several steps, in the right order (a weekly review, a study plan back from an exam date, a thesis schedule).
- The criteria that make a result good (what a useful summary leaves out, what makes a distractor plausible, when a review note is worth leaving).
- Something the agent does outside Tintero and brings in (a web page, a PDF, a paper) combined with what Tintero has.

If the server already gets the task right without your skill, the skill only costs context. That is why `experimental/` exists: skills that sounded useful but did not change the result.

Skills help, teach, check and organise. None of them writes the user's work for them: no "write my chapter" or "write my essay". Feedback goes as annotations, hints or a separate report, and what changes in the user's text is the user's decision.

## Test it against Tintero without the skill

Before opening a pull request, check that the skill solves the problem better than the agent does with Tintero alone. It does not need to be a big benchmark:

1. Pick two or three requests the skill is for, written the way a user would ask. Use a project of your own, not the skill's examples.
2. Run each request in a fresh session **without** the skill, and again **with** it. Two or three runs each, because the same model does not always do the same thing.
3. If you can, also try a smaller model (Haiku or similar). Small models are where skills tend to help most.
4. Look at what ended up in the project, not only at what the agent says: the document, the agenda entries, the annotations.

In the pull request, say what you asked, what happened without the skill and what happened with it. "Without the skill it wrote the plan as a document; with it, the dates went to the agenda (3 of 3 vs 0 of 3)" is enough.

A skill that does no better than Tintero alone can still go in `experimental/`, with a line saying what you saw.

## How to write one

- One folder per skill under `skills/`, with a `SKILL.md`. The frontmatter has `name` (the same as the folder) and `description` (under 1024 characters).
- The `description` decides when the agent loads the skill: say what the user asks for and a few phrasings they would use.
- Name Tintero's tools in backticks (`create_agenda_entry`). Only tools that exist: they are listed in `catalog.txt`. If your skill needs one that is not there, say so in the pull request.
- Keep it short. Do not repeat what the tool descriptions already say; say what the agent would get wrong without the skill.
- Write it in English. The agent answers in the user's language anyway.

Then run:

```
python3 scripts/check.py
```

It checks the frontmatter and that every tool name is in the catalog. CI runs it on every pull request.

## Fixing a skill

If a skill makes the agent do something wrong, an issue with the request, what the agent did and what you expected helps as much as a fix. If you send the fix, run the same request before and after.
