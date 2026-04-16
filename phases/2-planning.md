# Phase 2 — Planning

Goal: produce `research-plan.md` + `token-budget.md`. User approves the plan before any source gathering starts. This is checkpoint #1.

## Inputs

- `research-brief.md` (from Phase 1)
- Storyline file from `storylines/{chosen}.md`

## Steps

1. Read the chosen storyline file — it gives the required sections and evidence types.
2. Draft the plan using the template below.
3. Calculate the token budget using [token-budget.md](../token-budget.md).
4. Save both files.
5. Present to user: "Вот план + бюджет. Что правим?" — iterate until approved.
6. Only after user says "OK / поехали / approve" → move to Phase 3.

## research-plan.md template

```markdown
# Research Plan — {Topic Title}

## 1. Central question & sub-questions
- Central: {from brief}
- Sub-questions (3-6): what does the body need to answer to satisfy the central?
  1. ...
  2. ...

## 2. Storyline structure
{paste the section skeleton from the chosen storyline file — Parts 1/2/3/4, Appendices, roughly what each answers}

## 3. Source strategy
- **Target**: N total sources = A Tier-A + B Tier-B + C Tier-C
- **Per-topic distribution**: which sub-questions get how many sources
- **Search terms**: 5-10 core terms + synonyms (for sub-agent queries)
- **Known-good sources**: any seed list from user, plus obvious anchors (e.g., Deloitte State of AI, MIT Sloan, company engineering blogs)
- **Recency rule**: drop anything older than {cutoff}
- **Internal MCP usage**: {list of Avito tools to use, if any}

## 4. Evidence-per-claim rule
Every main pattern / finding needs ≥3 independent sources (independent = different organizations, not just different URLs citing the same study). Confidence levels:
- Very high: 5+ independent primary sources
- High: 3-4 independent primary sources
- Medium: 2 primary + media confirmation
- Low: 1 source, flagged as anecdote

## 5. Failure / counterfactual quota
{From brief — either "essential, aim for 15-20% of cases" or "opportunistic" or "not applicable"}

## 6. Sub-agent dispatch plan
- ~{N/10} sub-agents, each covering a sub-topic
- Each agent gets: search terms, 1-3 anchor URLs, instruction to return ≤500 words compact bullets + inline links
- Agents do NOT return full source text to main context. Full text goes into `sources/tier-{a/b/c}/{slug}.md` on disk.
- See [phases/3-sources.md](3-sources.md) for dispatch template.

## 7. Deliverables
- `draft.md` (checkpoint #2)
- `report-{ru,en}.md` (final)
- `report/report-{ru,en}.pdf` if PDF requested
- All inline-linked, no "according to research" phrasing

## 8. Timeline
| Phase | Est. wall-clock | Est. tokens |
|-------|-----------------|-------------|
| Sources (sub-agents) | {X} h | {tokens via formula} |
| Outline | {X} min | ~10K |
| Draft | {X} h | ~50-80K |
| Polish + PDF | {X} h | ~30K |
| **Total** | **{X} h** | **{X}K** |

## 9. Risks & contingencies
- If {specific source} unavailable → fallback {alt}
- If token budget breached → drop Tier C, trim scope from N to N×0.6
- If topic has fewer real cases than expected → switch to more-narrow angle (confirm with user)

## 10. What this plan will NOT cover
Be explicit. E.g., "Cost modeling, ROI formulas, vendor comparison matrices — outside the central question."
```

## token-budget.md template

```markdown
# Token Budget — {Topic Title}

Formula from skill template; see [../token-budget.md](../token-budget.md) for details.

## Breakdown

| Phase | Activity | Token cost | Source |
|-------|----------|------------|--------|
| 1. Interview | Q&A + brief | ~5-8K | main context |
| 2. Plan | This doc + review | ~5-10K | main context |
| 3. Sources | {N_agents} sub-agents × ~15K each + compact returns | ~{N×15}K spent, ~{N}K returned | sub-agent context (free) + main for returns |
| 4. Writing | Outline + draft iteration | ~50-80K | main context |
| 5. PDF | Typst compilation, verify | ~20-30K | main context |
| **Main context total** | | **~{X}K** | |

## Sustainability check
- Standard Claude context: 200K tokens
- Safe working limit: ~150K (leave 50K for autocompact buffer)
- This research fits in: {1 session / 2 sessions / 3+ sessions}
- If multi-session: all state persists to `brain/researches/{slug}/` — resumable.

## Red flags to surface to the user
{Before approval, if the plan risks overrun, say so explicitly:}

- ⚠️ "Standard 50-source plan writes ~80K main context, plus 50K compact returns from sub-agents. With brief/plan/outline/draft we'll hit ~180K. This will trigger one autocompact. You'll need to approve the outline + draft BEFORE compact — after compact I may need to re-read the brief."
- ⚠️ "Max 150-source plan will definitely need 2-3 sessions. You'll run `claude --resume` once or twice."
```

## Validation before moving to Phase 3

Run this checklist with the user:
- [ ] Central question in plan matches brief
- [ ] Sub-questions cover all 3-6 arcs of the storyline
- [ ] Source target number is specific
- [ ] Per-claim ≥3 sources rule acknowledged
- [ ] Failure quota decided
- [ ] Token budget read and accepted
- [ ] User said "OK / approve / поехали" explicitly

If any checkbox is unchecked → stay in Phase 2. Do not dispatch sub-agents until approval.
