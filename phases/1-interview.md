# Phase 1 — Interview

Goal: produce `research-brief.md` that unambiguously defines the research. No plan, no sources yet.

## How to run

1. Announce: "Сначала интервью. ~18 вопросов в 5 блоках. Можешь отвечать голосом в любом порядке — я соберу в бриф, в конце покажу и попрошу подтвердить."
2. Run the question bank below. **Use `AskUserQuestion` for questions with a finite answer set** (4 options max per question). For open-ended ones (central question, topic scope), ask in text.
3. **Don't flood** — dispatch questions in 3-4 rounds (batched), not all 18 at once. Let the user answer a batch, then move on.
4. After all answers, write `research-brief.md` to `brain/researches/{topic-slug}/research-brief.md` and show it back. Ask: "Подтверждаешь бриф? Что поправить?" Loop until confirmed.
5. Determine `topic-slug` from the topic (kebab-case, ASCII, ≤30 chars). Create `brain/researches/{topic-slug}/` now.

## Question bank (5 blocks)

### Block A — Topic & central question (open text)

1. **Central question.** One sentence. "The research answers: _________". If user gives a topic without a question, pull it out: "On topic X, what exactly do you want to know?"
2. **Scope boundaries.** What's IN, what's OUT. Time period? Geo? Industry/company size?
3. **Why now / use of results.** One sentence. "I'll use this to: _________" (pitch to boss / internal playbook / external publication / personal decision).

### Block B — Audience & storyline (AskUserQuestion)

4. **Audience.** Choose one: ①Technical peers ②Executives / non-technical ③Mixed ④External public.
5. **Storyline archetype** (see [storylines/](../storylines/)). Choose one:
   - **Playbook** ("how X does Y, what works/fails") — default for adoption / transformation / operating-model topics.
   - **Comparative** ("X vs Y") — head-to-head across dimensions.
   - **Trends** ("what's happening in market M") — landscape + shifts + outlook.
   - **Failure analysis** ("why X went wrong") — root-cause driven.
6. **Tone.** ①Neutral-analytical ②Opinionated (author has a view) ③Dry-reference ④Narrative/journalistic.
7. **Include failure cases?** ①Yes, essential ②Yes, if topic supports it ③No, topic doesn't have meaningful failures. (If user picked Playbook or Failure-analysis, default to ①.)

### Block C — Depth & breadth (mixed)

8. **Scope size** (propose, don't open-ask). "I recommend ~N sources for this topic. Choose: **mini** (~20), **standard** (~50-80), **max** (~150+), or **custom N**." Base the recommendation on topic breadth — hot technology areas with many public case studies → standard/max; niche internal topics → mini.
9. **Source tiers acceptable.** ①Tier A only (primary: company blogs, earnings, filings) ②Tier A+B (add major media analysis) ③All tiers (+ aggregators). Default ②.
10. **Recency cutoff.** When does "too old" start? (E.g., for AI topics — anything older than 18 months is suspect.)
11. **Internal Avito sources?** ①No, public only ②Yes, also `paas_curiosity_search` / `paas_docs_search` / `paas_confluence_search` ③Internal only.

### Block D — Format & delivery (AskUserQuestion)

12. **Output format.** ①Markdown only ②Markdown + PDF ③Markdown + PDF (both languages).
13. **Language(s).** ①RU only ②EN only ③Both in parallel.
14. **PDF design overrides.** ①Use default design (blue accent, Aeroport, red/green callouts) ②Customize. If ②: ask accent color, warn color, ok color, body font.
15. **Expected length.** ①Brief (10-15 pp) ②Standard (20-30 pp) ③Long (40+ pp). This shapes what level of detail makes it into the body vs. appendices.

### Block E — Budget & constraints (open)

16. **Time budget.** "When do you need this?" — 1 day / 3 days / 1 week / flexible. Affects how aggressive sub-agent dispatching is.
17. **Token / session constraints.** "Any hard limits? E.g., you want to finish inside one session without compact, or it's OK to run across multiple sessions?" Mention autocompact: "Standard research with 50+ sources will likely span 2-3 sessions with artifacts persisted to disk."
18. **Anything pre-existing.** Any notes / half-drafts / source lists the user already has? If yes, ingest them into `brain/researches/{topic-slug}/input/` before planning.

## research-brief.md template

```markdown
# Research Brief — {Topic Title}

**Slug:** `{topic-slug}`
**Created:** {YYYY-MM-DD}

## Central question
{one sentence}

## Scope
- In: {bullet list}
- Out: {bullet list}
- Recency: {cutoff}
- Geo / industry: {list}

## Use of results
{one sentence — pitch / playbook / external / decision}

## Audience & storyline
- Audience: {technical / executives / mixed / external}
- Storyline: {playbook / comparative / trends / failure-analysis}
- Tone: {neutral / opinionated / reference / narrative}
- Failure cases: {yes-essential / yes-if-topic / no}

## Depth & breadth
- Sources target: {N} ({mini/standard/max})
- Source tiers: {A / A+B / all}
- Internal Avito sources: {no / yes-supplemental / internal-only}

## Format
- Output: {md-only / md+pdf / md+pdf-bilingual}
- Language: {ru / en / both}
- Length: {brief / standard / long}
- Design: {default / custom}
  - accent-color: {#...}
  - warn-color: {#...}
  - ok-color: {#...}
  - body-font: {...}

## Budget
- Wall-clock: {1d / 3d / 1w / flex}
- Token strategy: {single-session / multi-session}
- Pre-existing materials: {list of files if any}

## Checklist before moving to Phase 2
- [ ] Central question is one sentence, answerable with sources
- [ ] Storyline chosen
- [ ] Audience + tone chosen
- [ ] Language(s) chosen
- [ ] Source target is a specific number, not "as many as possible"
- [ ] User confirmed brief verbatim
```

## Anti-patterns in interview

- **Don't ask 18 questions at once** — batch 4-5 per round.
- **Don't accept vague central questions.** "Tell me about AI in companies" is not answerable. Force it to "Which AI-integration patterns produce measurable ROI in enterprise companies, and which fail?"
- **Don't skip storyline.** If user says "just collect info", push back — research without storyline becomes slop. Pick the closest archetype even if loose.
- **Don't assume language.** Even if user writes in Russian, always ask output language — sometimes RU user wants EN report for external audience.
