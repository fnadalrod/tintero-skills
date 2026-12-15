# Experimental skills

Not part of the plugin. In our tests (the same task with and without the skill, with Sonnet and Haiku) these did not improve the result, or could not be tested:

| Skill | Sonnet without / with | Haiku without / with | Why it is here |
| --- | --- | --- | --- |
| `ask-the-base` | 3/3, 3/3 | 3/3, 3/3 | Same result: Tintero already does it |
| `ingest` | 3/3, 3/3 | 2/3, 2/3 | Same result |
| `lint` | 3/3, 3/3 | 0/3, 0/3 | Same result |
| `meeting-notes` | 6/6, 6/6 | 6/6, 6/6 | Same result |
| `outlines-and-flowmaps` | 3/3, 3/3 | 0/3, 0/3 | Same result |
| `study-pack` | 6/6, 6/6 | 6/6, 6/6 | Same result |
| `relink` | 3/3, 3/3 | 3/3, 2/3 | Slightly worse with Haiku |
| `plain-language` | 6/6, 4/6 | 1/6, 2/6 | Worse with Sonnet |
| `technical-writing` | 6/6, 6/6 | 1/6, 0/6 | Never triggered; same result |
| `pdf-to-chapters` | not measured | not measured | The bench cannot hand the agent a file |
| `ai-contributions-report` | not measured | not measured | The bench cannot seed the change history |

Copy any of them by hand to `.claude/skills/` if you want to try it.
