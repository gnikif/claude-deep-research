---
name: deep-research
description: Structured deep-research methodology that produces a cited Markdown report (optionally compiled to PDF) with storyline, confidence-rated patterns, and optional failure counterfactuals. TRIGGER ONLY on explicit phrase "хочу deep research", "сделай deep research", "do a deep research", "do deep research on X", or equivalent explicit request. DO NOT trigger on lightweight asks like "сделай исследование", "посмотри про X", "расскажи про Y", "собери инфу" — skill is heavyweight (multi-hour, sub-agents, 20-150 sources). Also supports internal-only research via Avito MCP (paas_curiosity, paas_docs_search) as an optional slot.
---

# Deep Research

Heavyweight, multi-phase research pipeline. Produces a cited, storyline-driven report as Markdown (default) or Markdown + PDF. Optimized against the specific failure modes observed in prior runs: neural-slop without narrative, missing TOC, orphan tables, figures that overflow margins, tight callouts, missing counterfactuals, token-starvation on source gathering.

## Activation Rule

Activate ONLY if the user explicitly says some variant of "deep research" ("хочу deep research", "сделай deep research", "do a deep research on X"). If the user asks for a lightweight research/summary/overview without the word "deep", DO NOT activate — handle as a regular question. If unsure, ask the user once: "Запускаю full deep-research pipeline (5 фаз, часы работы, суб-агенты, 20-150 источников) или хватит короткого ответа?"

## Five Phases — overview

| Phase | Artifact | User checkpoint |
|-------|----------|-----------------|
| 1. Interview | `research-brief.md` | implicit (user answers) |
| 2. Plan | `research-plan.md` + `token-budget.md` | **YES — user approves plan** |
| 3. Source gathering | `sources/` + `source-index.md` | no (done by sub-agents) |
| 4. Writing | `draft.md` with inline citations | **YES — user approves draft structure** |
| 5. Delivery | `report.md` (+ `report.pdf`) | **YES — final polish on output** |

Exactly three user checkpoints. Do not ask user to validate raw sources or confidence lists — user approved this explicitly.

## Critical Rules (enforce in every phase)

1. **Never trigger without explicit "deep research" phrase.**
2. **Always persist artifacts to disk** under `brain/researches/{topic-slug}/` — survives autocompact. All intermediate state lives in files, not in context.
3. **Always use sub-agents for source gathering.** Raw WebFetch/curiosity calls for 20+ sources will blow the context budget. Dispatch `general-purpose` sub-agents with narrow queries; each returns ≤500-word compact bullets with inline links.
4. **Language per interview answer** — if user said "RU" generate RU-only, if "EN" → EN only, if "both" → parallel RU + EN files. Never assume.
5. **Inline citations, never "according to research".** Every claim → `#link()` or `[text](url)` to the actual source. Exec summary + tables can repeat the same link.
6. **Storyline first, not a source-dump.** Pick one of the 4 storylines (see [storylines/](storylines/)) during interview. A research without a clear through-line reads as "neural slop" — this was the #1 regression to prevent.
7. **Failures & counterfactuals are ad-hoc, not mandatory.** Ask the user at interview time whether the topic has documented failure cases worth including (for playbook/adoption-pattern topics — yes; for pure trend/tech-explainer — usually no).
8. **Token budget is announced up front.** After the interview, before the plan, tell the user: "Estimated N sources × M tokens each ≈ X total. Expected wall-clock Y hours over Z sessions. If you want to cut the budget, reduce sources to K." See [token-budget.md](token-budget.md) for the formula.
9. **Proactively propose the scope** — don't ask "сколько источников нужно?". Propose: "For this topic I recommend ~50 sources (20 Tier A primary, 30 Tier B secondary). You can say mini (~20), standard (~50-80), or max (~150+)."
10. **PDF template is our default**, but user can override `accent-color`, `warn-color`, `ok-color`, `font-body` at plan time. Everything else (layout, callouts, figure styling) is fixed — we already iterated on it.

## Phase-by-phase instructions

**Always read the phase file before starting that phase.** Each phase file is ≤ 200 lines.

- [phases/1-interview.md](phases/1-interview.md) — question bank (~15-20 questions in 5 blocks), AskUserQuestion pattern
- [phases/2-planning.md](phases/2-planning.md) — plan template + validation checklist, token-budget announcement
- [phases/3-sources.md](phases/3-sources.md) — sub-agent dispatch, Tier A/B/C classification, source-index format
- [phases/4-writing.md](phases/4-writing.md) — anti-slop rules, storyline application, citation patterns
- [phases/5-pdf.md](phases/5-pdf.md) — Markdown → Typst → PDF pipeline, figures catalog, QA checklist

## Storyline catalog

- [storylines/playbook.md](storylines/playbook.md) — "X companies doing Y: what works, what fails, how to do it" (Trap → Principle → Practice → Operating model). **Default for adoption-pattern research.**
- [storylines/comparative.md](storylines/comparative.md) — "X vs Y": head-to-head across dimensions.
- [storylines/trends.md](storylines/trends.md) — "What's happening in market M": landscape + key shifts + outlook.
- [storylines/failure-analysis.md](storylines/failure-analysis.md) — "Why did X go wrong": root-cause, alternative paths.

## Checklists (run before each checkpoint)

- [checklists/source-quality.md](checklists/source-quality.md) — Tier A/B/C, ≥3 independent sources per pattern
- [checklists/storyline.md](checklists/storyline.md) — intro hook, clear question, body, conclusion, no orphan claims
- [checklists/pdf-polish.md](checklists/pdf-polish.md) — cover, TOC, header, callouts breathing, no orphan tables, figures ≤ 90mm

## Storage convention

```
brain/researches/{topic-slug}/
├── research-brief.md          # phase 1 output
├── research-plan.md           # phase 2 output (user-approved)
├── token-budget.md            # phase 2 output
├── sources/
│   ├── source-index.md        # flat list with Tier + 1-line summary + link
│   ├── tier-a/                # one .md per primary source: notes + excerpts
│   ├── tier-b/
│   └── tier-c/
├── outline.md                 # phase 4 output (user-approved)
├── draft.md                   # phase 4 output
├── report-ru.md               # or report-en.md, or both
├── report/
│   ├── typst/                 # copied + customized from skill template
│   ├── assets/
│   └── report-{lang}.pdf
└── status.md                  # running log of phases completed, sub-agent dispatches, token usage
```

## Starter message to the user

When skill activates, say exactly this (adapt language to user's):

> Запускаю deep-research pipeline. 5 фаз, ~X часов работы, source gathering через суб-агенты.
> Сначала интервью — ~15-20 вопросов в 5 блоках (тема и scope / аудитория / storyline / формат / бюджет). Удобнее голосом — накидывай ответы в любом порядке, я соберу.

Then read [phases/1-interview.md](phases/1-interview.md) and start.

## What this skill deliberately does NOT do

- **No auto-generated figures from data.** Figures are hand-picked from a 5-type catalog (funnel, arc, stack, hub-spoke, maturity-spectrum) during phase 5. See [phases/5-pdf.md](phases/5-pdf.md).
- **No slide output.** If user asks for slides, direct them to a separate workflow.
- **No Confluence auto-publish.** If user asks to publish, hand off to `paas_confluence_upload_page` as a separate step, post-delivery.
- **No automatic translation.** If user wants both languages, they say so at interview; each language gets its own writing pass (not a machine translation of the other).
