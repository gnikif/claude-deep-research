# Storyline: Playbook

**When to use**: "How do companies do X? What works, what fails, and how should we do it?"

Examples: AI adoption patterns in large companies, remote work operating models, platform engineering adoption, cloud migration.

**Required evidence**: 15+ case studies, ≥20% failures/counterfactuals, primary sources (company blogs, earnings, post-mortems).

## Skeleton

```
1. Cover — shock number from the funnel (e.g., "Only 5.5% capture measurable ROI")
2. Contents (TOC)
3. Executive summary
   - Central claim (1 sentence, bold)
   - 5 key findings (numbered, each with link)
   - Summary pattern table (10+ patterns, confidence column)
   - "How to read this" — 2 sentences

Part 1. The TRAP — why most companies fail
   - Introduction with the funnel (Figure 1: attrition 100% → measurable ROI)
   - Trap 1: {e.g., Replacing people instead of augmenting}
     → primary failure case (Klarna-style), 1 secondary case, explicit diagnosis
   - Trap 2: {e.g., AI tools on top of old processes}
   - Trap 3, 4, 5 (typically 5 traps, derived from failure corpus)
   - Each trap = 1-2 pages, 2-3 cases, named entities, numbers

Part 2. The PRINCIPLES — what winners do differently
   - Principle 1: {inverse of main trap}
     → 2-3 success cases with numbers and sources
     → a diagram (Figure: stack / hub-spoke / maturity)
     → explicit rule in a callout
   - Principle 2, 3 (typically 3 principles — opposite of key traps)

Part 3. The PRACTICE — function by function
   - 3.1 {Function A} (e.g., Software engineering) — 2-3 cases + "automation ceiling" table
   - 3.2 {Function B} (e.g., Customer support) — with failure vs success pairing
   - 3.3-3.N: other functions from scope
   - Each function: cases table + takeaway paragraph + any cautionary callout

Part 4. The OPERATING MODEL — how to actually run this
   - Three structural models (centralized / decentralized / hub-and-spoke) with comparison table
   - Adoption-spread mechanism (e.g., Champions program — with stats)
   - Maturity spectrum diagram with companies placed
   - Realistic timelines (from the cases) — usually longer than people expect

Appendices
   - A. Methodology
   - B. Reference table of key metrics (across all cases, one row per case)
   - C. Glossary
   - D. Key sources (Tier A selection, ~10)
```

## Required visuals (pick 4-6)

- **Figure 1**: Funnel — attrition from starting N% to delivering M% (e.g., 100% → 5.5%)
- **Figure 2**: Arc timeline — a single prominent failure/success case, turning points over time
- **Figure 3**: Curve with optimum band — a paradox ("more AI ≠ better results", u-shape or sweet spot)
- **Figure 4**: Stack — the infrastructure/prerequisites hierarchy (what must exist before X works)
- **Figure 5**: Hub-spoke — the operating model (center team + embedded roles)
- **Figure 6**: Maturity spectrum — companies placed on a progression

## Typical section weights (for "standard" 20-30 pp)

| Section | Pages |
|---------|-------|
| Cover + TOC + ES | 3 |
| Part 1 (Traps) | 4-5 |
| Part 2 (Principles) | 3-4 |
| Part 3 (Practice) | 6-8 |
| Part 4 (Operating model) | 3-4 |
| Appendices | 3-4 |

## Anti-patterns for this storyline

- **No failure quota** → loses counterfactual power, reads as vendor marketing
- **Trap without name** → "companies make mistakes" fails; "Klarna fired 700 support agents and had to rehire" lands
- **Principles without infrastructure prerequisites** → readers think they can skip to the principle; infra must come first in Part 2
- **Practice section without tables** → case-by-case prose becomes unreadable; force a comparison table per function
- **Operating model as abstract framework** → must include specific team sizes (e.g., "4-8 people") not just diagrams
- **Timeline lies** → if cases show 2-4 years, write 2-4 years, not "quickly"

## Proven pattern: 5 Traps → 3 Principles mapping

Part 1's 5 traps should invert into Part 2's 3 principles (2 traps can share one principle). Common pattern:

| Trap | Inverse Principle |
|------|-------------------|
| Replace people with AI | Augment humans, don't replace |
| Tools on top of old processes | Infrastructure first, then applications |
| Automate existing work | Find unaddressed work |
| Underestimate cost & timeline | Realistic economics (goes into Part 4) |
| Theater / visibility without substance | (no principle — this is a diagnostic, not a fix) |
