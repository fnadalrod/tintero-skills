---
name: argument-check
description: Use when the user wants an essay, report, thesis chapter, proposal or documentation checked for logic and internal consistency. Triggers on "does my argument hold", "find unsupported claims", "check that the conclusions follow", "do my numbers match", "any contradictions in this report", "terms used inconsistently". Finds claims without support, conclusions that do not follow, terms with two meanings, contradictions and figures that disagree between sections, with literal quotes and a proposal for each; never rewrites without permission. Uses analyze_prose only for what it measures. For fiction, use continuity-review; for line-level style, use manuscript-review.
---

# Argument check

Example request: "Check my report for logic. Do the conclusions follow, and do the figures agree?"

The reader of a report asks "how do you know?" and "is it the same thing everywhere?". This checks those two questions, in the author's own text.

## 1. Set up

1. `get_writing_guidelines`; it wins over this skill.
2. Scope: the document or chapters the user names; otherwise `list_files` or `list_docs` and ask which ones. Read them in full with `get_chapter_text` or `get_doc_content`, in order.
3. `analyze_prose` only for what it counts (repeated key terms, longest sentences) to locate where a term is overloaded. Do not redo its work by hand or report its style numbers.
4. `list_sources` and `list_citations`: which claims already cite something.
5. `list_annotation_layers` and `get_annotations` on each document, so you do not repeat a mark the AI teacher or a plugin already left.

## 2. The five checks

1. Unsupported claim: a factual or causal statement with no citation, figure, example or reasoning, on which the argument depends. Skip common knowledge and the author's own stated opinion.
2. Conclusion that does not follow: a conclusion or recommendation that needs a premise nobody stated, or goes further than the evidence (one case turned into a rule, correlation into cause).
3. Term with two senses: the same word used for two things ("user" as buyer and as end user), or two words for one thing. List each sense with its quote.
4. Contradiction: two statements that cannot both be true, in different sections.
5. Figures that disagree: the same quantity with different values, totals that do not add up, percentages over a base that changed, units or periods that differ. Redo the arithmetic and show it.

## 3. Findings

Per finding: check type, section, verbatim quote (two for contradictions and figures), why it is a problem in one sentence, and a proposal (add a source, state the premise, define the term, which value to keep). Order by how much of the argument depends on it. If the fix depends on a fact only the author knows, ask, do not pick.

## 4. Where it goes

A new document with `create_doc`, or `add_annotations` with `layer` "Argument check" on the chapter, anchored on the quote (chapters and documents alike). Without `replacement`: these are remarks, not mechanical fixes. The text is not edited. If the user approves a specific fix, apply it with `propose_edit` or `replace_text` for that one passage.

## Check before you answer

- Every quote is verbatim and located by section.
- Every figure finding shows the numbers and the sum.
- Nothing is flagged for a claim that is supported two paragraphs later (read before flagging).
- No proposal changes the author's position.

Good: "Section 2: 'costs fell 12%'; section 5: 'costs fell by about a tenth'. Same claim, two values; keep one." Bad: "The argument is weak in places."

## Report

Counts by check type, the top three findings, and where the document is.
