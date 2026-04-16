# Phase 4 — Writing

Goal: produce `outline.md`, then `draft.md`, then `report-{lang}.md`. User approves the draft structure (checkpoint #2).

## Inputs

- `research-plan.md`
- Chosen storyline file — `storylines/{chosen}.md`
- `source-index.md` + `sources/tier-a/*.md`

## Steps

### Step 4.1 — Outline

Write `outline.md` using the storyline's skeleton. Each section needs:
- **Section title**
- **Central claim** (1 sentence — what this section establishes)
- **Evidence slots** (bullet list of source IDs from index: "A03, A05, B02, ...")
- **Visual candidate** (which figure type if any — see figure catalog in [phases/5-pdf.md](5-pdf.md))
- **Failure slot** (optional — counterfactual case to include)

Show outline to user: "Вот скелет. Что правим?" Iterate until approved (checkpoint #2).

### Step 4.2 — Draft

Write section-by-section from the approved outline. **Do not batch all sections into one write** — write one section at a time, citing sources inline, then move on. This keeps each section focused.

Standard section structure (Playbook storyline — adapt per storyline):

```markdown
## {Section Title}

{Opening hook — 1-2 sentences. Must reference a specific, surprising data point.}

{Body — 3-6 paragraphs OR a structured case}

**Case: {Company X}.** {1 paragraph intro.}
- *What they did*: ...
- *First results*: ... [source-link]
- *What went wrong / what worked*: ... [source-link]
- *Outcome*: ... [source-link]

{Takeaway — 1 paragraph. Explicit, not implied.}
```

### Step 4.3 — Anti-slop rules (enforce every section)

1. **Every factual claim → inline link.** Use `[text](url)` (Markdown) or `#link("url")[text]` (Typst). No "according to research" / "studies show" without a specific study linked.
2. **Numbers with their sources.** "84% of companies" → "84% of companies ([Deloitte, 3,235 execs](link))". Never orphan a percentage.
3. **Named entities only.** "A major bank" → "BBVA" or drop the example. If source doesn't name, flag as weak.
4. **No recursive summaries.** If the section ends with a takeaway that just repeats the opening claim, cut it.
5. **Counterfactuals go beside successes.** In a playbook, a principle is stronger when paired with the failure it prevents. Klarna before Sierra, not after.
6. **No filler transitions.** Skip "In today's world..." / "With the rise of...". Start with the claim.
7. **Quote verbatim when the wording matters.** "CEO publicly admitted 'we went too far'" is stronger than paraphrase.
8. **Tables for 3+ comparable items.** Company-by-company data always goes in a table with a fixed column schema.
9. **One idea per paragraph.** If a paragraph covers two claims, split it.
10. **Appendices hold the stuff that doesn't fit** — methodology, glossary, full source list. Don't leave methodology in the body.

### Step 4.4 — Storyline discipline

- **Opening**: 1 shock number + 1 central question + 1 preview of findings. ~1 page.
- **Executive summary**: numbered key findings (usually 5), each with sources, + a summary table of patterns (one row per pattern, confidence column).
- **Body**: follows the storyline's mandated sections. Do not re-order without user sign-off.
- **Practical section** (for playbook/adoption): one section per function / domain. Each with ≥2 cases.
- **Operating model / conclusion section**: how to act on the findings. Specific, not abstract.
- **Appendices**: methodology, reference table, glossary, sources.

### Step 4.5 — Executive summary — specific rules

This is the most-read section. Standards:
- Max 1.5 pages
- One "central claim" sentence in bold near the top
- Exactly 5 key findings (not 4, not 7), numbered
- One summary table (4-7 columns, 8-15 rows) if there are enumerable patterns
- Every claim has a link
- Last paragraph: "How to read this report" — 2-3 sentences, skimmable vs. deep-read guidance

### Step 4.6 — Language passes (if bilingual)

- Each language gets its own writing pass from the same outline.
- **Not** a machine translation. Each language has its own tone, numeric conventions (RU: "3 235" with narrow space, decimal comma "5,5%"; EN: "3,235", decimal point "5.5%"), idioms.
- Terminology table at the top of outline for consistency (e.g., "guardrails" / "защитные барьеры", "eval pipeline" / "конвейер оценки").

### Step 4.7 — Pattern confidence table

Every research produces a summary pattern table:

| # | Pattern | Gist | Who confirms | Confidence |
|---|---------|------|--------------|-----------|
| 1 | Name | 1 sentence | Orgs list | Very high / High / Medium |

Confidence scale (reuse from Phase 2):
- **Very high**: 5+ independent primary sources
- **High**: 3-4 independent primary
- **Medium**: 2 primary + media
- **Low**: 1 source (flag, likely cut)

## Output of Phase 4

When user confirms draft:
- `report-ru.md` and/or `report-en.md` in `brain/researches/{topic-slug}/`
- Both are final Markdown, with every claim cited, every figure referenced by name (figures get rendered in Phase 5 for PDF).

If output format was "Markdown only" — skip Phase 5, this is the delivery.

## Token-saving tactics (if context is tight)

- Keep only `source-index.md` + the ~10 Tier-A notes relevant to the current section in context; avoid re-reading all sources.
- Write one section, save, drop it from your working memory, read it back only during final pass.
- Use `status.md` to track what's done: "Sections 1-3 drafted, section 4 in progress."
- If main context > 150K and more writing remains → commit to disk, let autocompact run, resume next session.

## Validation before Phase 5 (or delivery)

Run [checklists/storyline.md](../checklists/storyline.md) and [checklists/citations.md](../checklists/citations.md) against the draft. Fix any FAIL before moving on.
