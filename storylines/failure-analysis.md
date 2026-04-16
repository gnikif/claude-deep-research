# Storyline: Failure analysis

**When to use**: "Why did X go wrong? What should have happened instead?"

Examples: Why did FTX collapse, why did Quibi fail, post-mortem of a major outage, why Klarna's AI replacement failed.

**Required evidence**: primary accounts (court filings, internal docs if leaked, official post-mortems, founder interviews), contemporaneous reporting (to establish timeline), comparative cases (what similar organizations did differently).

## Skeleton

```
1. Cover — the failure stated starkly, with its cost (e.g., "$8B lost in 8 hours")
2. Contents
3. Executive summary
   - One-sentence thesis on why it failed (controversial/specific, not "multiple factors")
   - Timeline of the failure (compressed to 1 paragraph or a small graphic)
   - 5 root causes, numbered, ranked by causal weight
   - Counterfactual: "If they had done X at point Y, the outcome would have been Z" — one sentence

Part 1. The SETUP — how we got here
   - Background: the organization/system pre-failure (1-2 pp)
   - The promise / the appeal — why this path looked right at the time
   - Warning signs that were present but ignored (with dates)

Part 2. The FAILURE — what actually happened
   - Timeline arc (Figure 1) with turning points
   - Decision-by-decision breakdown: at each node, what was chosen, what alternatives existed, what information was available
   - Key quotes from involved parties (verbatim, cited)
   - Moment of no return: when could they have stopped, why didn't they

Part 3. The ROOT CAUSES — what really went wrong
   - Cause 1: {the deepest/most causally upstream} — evidence, how it compounded
   - Cause 2, 3, 4, 5: ranked by causal weight, not by visibility
   - For each cause: is this unique to this case, or a pattern seen elsewhere?

Part 4. The LESSONS — what others should do
   - Comparative cases: others who faced similar conditions and survived (with what they did)
   - Explicit rules derived from the analysis (3-5 rules, each with its evidence)
   - Who is currently at risk of the same failure (named, with why)

Appendices
   - A. Timeline in detail (full chronology, one row per event)
   - B. Dramatis personae (key players, roles, outcomes)
   - C. Methodology — especially important here because failure narratives are prone to bias
   - D. Sources (emphasize primaries — court docs, filings, official comms)
```

## Required visuals

- **Figure 1**: Arc timeline — the failure trajectory with labeled turning points
- **Figure 2**: Root cause tree / fishbone — causal structure
- **Figure 3**: Comparison with surviving counterparts (small table or matrix)

## Anti-patterns

- **"Multiple factors"** — cop-out. Rank the causes by weight. If you can't rank, you haven't done the analysis.
- **Hindsight bias** — treating "warning signs" as if they were obvious at the time. Establish information-available-at-the-time before judging decisions.
- **Blaming one person** — failures of systems are rarely individual failures. If one name keeps appearing, check whether that's truth or narrative convenience.
- **No counterfactual** — without "what should have happened instead", the analysis is just description.
- **Moralizing** — stay analytical. "They were greedy" is weaker than "the incentive structure rewarded X, which produced Y".

## Evidence quality matters extra here

Failure analyses attract post-hoc narratives. Required:
- Contemporaneous sources (dated at or before the failure) > retrospective analyses
- Primary actor accounts, but triangulated against adversaries/observers (they'll have different framings)
- Court filings, SEC complaints, official post-mortems — heavy weight
- Single-source journalism accepted only for side details, never for root cause claims

## Section weights (standard 20-30 pp)

| Section | Pages |
|---------|-------|
| Cover + TOC + ES | 3 |
| Part 1 (Setup) | 3-4 |
| Part 2 (Failure) | 5-7 |
| Part 3 (Root causes) | 4-5 |
| Part 4 (Lessons) | 3-4 |
| Appendices | 4-5 (timeline can be long) |
