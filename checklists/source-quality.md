# Checklist: Source quality

Run after Phase 3 (source gathering), before Phase 4 (writing). Auto-check, no user checkpoint.

## Tier A — Primary sources

A source is Tier A if it meets ≥ 2 of these:

- [ ] Published by the organization/entity that did the thing (e.g., company engineering blog, their earnings call transcript, their SEC filing)
- [ ] Contains first-party data not available elsewhere (internal metrics, benchmarks, deployment numbers)
- [ ] Written by the principal actor (CEO, CTO, engineering lead of the described system)
- [ ] Dated and verifiable (permalink, archived, signed)
- [ ] Technical depth consistent with the claim (not a PR blurb on a technical topic)

Typical Tier A: Stripe engineering blog on their own system, Meta's Llama paper, Apple's WWDC technical sessions, Deutsche Bank's annual report, SEC 10-K filings, court documents, official post-mortems.

## Tier B — Secondary analysis

A source is Tier B if:

- [ ] Published by a credible outlet with an editorial process (WSJ, FT, Bloomberg, Reuters, The Information, Fortune, The Register, Ars Technica, major academic journals)
- [ ] Cites primary sources or interviews named people on record
- [ ] Has a dated byline and retractable editorial process
- [ ] Adds analysis or synthesis beyond what a primary source gives

Typical Tier B: McKinsey/Deloitte reports with disclosed methodology, university research papers, investigative journalism, analyst reports with signed authorship.

## Tier C — Context / secondary synthesis

A source is Tier C if:

- [ ] Aggregates, repackages, or comments on other sources
- [ ] Newsletter, Substack, Medium post, podcast transcript, conference talk (unless the speaker IS the primary, then Tier A)
- [ ] Reddit / HN threads with multiple informed participants
- [ ] Can be useful for triangulation but NOT for founding a claim

Typical Tier C: "AI Report Weekly" newsletters, conference talk summaries, personal Substacks by well-known analysts (excepting cases where the analyst owns the data).

## Rules to enforce

### Rule 1: Per-claim evidence floor

Every pattern / finding in the summary table requires:
- ≥ 3 independent sources (different orgs, not just different URLs of same study)
- ≥ 1 of those must be Tier A

If any pattern has <3 sources or 0 Tier A → downgrade to "anecdote" or drop.

### Rule 2: Confidence levels

| Confidence | Minimum evidence |
|------------|------------------|
| Very high | 5+ independent primary (Tier A) sources |
| High | 3-4 independent primary sources |
| Medium | 2 primary + secondary confirmation |
| Low | 1 source (flag for cut or label as anecdote) |

Every pattern in the summary table must carry one of these labels.

### Rule 3: Recency cutoff

Any source older than the recency cutoff (from the brief) gets flagged. Allowed only if:
- It's foundational context (e.g., defining paper for a concept)
- There's no newer equivalent and you flag the staleness in the citation

### Rule 4: Failure/counterfactual coverage (if enabled)

If the brief specified failures as "essential":
- [ ] ≥ 10-15% of case studies are failures
- [ ] Failures have named entities and primary sources (usually harder to get — CEO admissions, court filings, investigative journalism)
- [ ] Each principle has at least one paired failure case

### Rule 5: Dedup

- [ ] No URL appears twice in source-index.md
- [ ] Multiple articles citing the same study count as ONE source for the study, not multiple

### Rule 6: Independence

Two sources are NOT independent if:
- One cites the other as its main evidence
- Both trace back to the same original press release or study
- Both are from the same organization's communications

Independence means: a skeptical reader would find the confluence meaningful.

## Auto-audit script (mental)

For each pattern in the plan:
1. How many sources support it?
2. How many of those are Tier A?
3. Are they actually independent?
4. Are any older than cutoff?
5. Is there a failure/counterfactual to pair with it?

If any answer is weak → dispatch a follow-up sub-agent OR cut/merge the pattern.

## Red flags in the wild

- A "study" with no linkable source — skip
- "According to reports" / "multiple sources" without names — find the actual source or drop
- Vendor whitepapers (they're marketing, not research) — Tier C at best, cite critically
- LinkedIn posts by company employees — Tier C unless the poster IS the system owner
- ChatGPT summaries of articles — never cite; find the original
