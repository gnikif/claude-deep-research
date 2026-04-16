# Storyline: Comparative

**When to use**: "X vs Y across dimensions that matter" — head-to-head comparisons.

Examples: PostgreSQL vs MongoDB for use case Z, Kubernetes vs Nomad, GPT vs Claude for task T, remote vs hybrid for teams of N.

**Required evidence**: balanced (≥5 sources per side), direct comparison data (same benchmark, same use case), real-world deployments of each side.

## Skeleton

```
1. Cover — shock/tension number (e.g., "X is 3× faster but Y has 5× wider adoption")
2. Contents
3. Executive summary
   - Central question: "When should you pick X, when Y?"
   - TL;DR verdict (1 sentence — honest, not both-sides hedging)
   - 5 key differences, numbered
   - Decision matrix (small, 3-5 rows): "If you care about W → pick X; if V → pick Y"

Part 1. The DIMENSIONS that matter
   - Brief: which axes we compare on (5-8 axes max), why these
   - For each axis: 1 paragraph explaining what "better" means here

Part 2. HEAD-TO-HEAD comparison
   - One section per axis (5-8 sections), each containing:
     - X's performance on this axis (with sources)
     - Y's performance on this axis (with sources)
     - 1 concrete case deploying X successfully on this dimension
     - 1 concrete case deploying Y successfully
     - 1 case where the choice failed and the team switched — if available
     - Verdict on this axis: X wins / Y wins / tied / context-dependent

Part 3. The EDGE CASES where the obvious choice is wrong
   - 2-3 scenarios where the overall winner loses
   - Examples where the "weaker" option is actually better

Part 4. DECISION framework
   - Flowchart or decision tree (1 figure)
   - Migration cost considerations if switching
   - What to do if you're already committed to one and regretting it

Appendices
   - A. Methodology (benchmarks used, biases)
   - B. Full comparison table (all axes × both sides)
   - C. Version matrix (what versions/configs were compared)
   - D. Sources
```

## Required visuals

- **Figure 1**: Radar chart or bar comparison across 5-8 dimensions
- **Figure 2**: Decision tree or flowchart — how to choose
- **Figure 3**: Adoption timeline — how market share shifted over {N} years for both
- Optional: benchmark curve if quantitative performance matters

## Anti-patterns

- **False balance** — if X is simply better for most use cases, say so. Don't hedge to appear neutral.
- **Spec-sheet comparisons** — headline numbers without context. A feature matrix alone is not a research; it's a table.
- **Missing real deployments** — theoretical comparisons are worthless. Real teams using either side, under load, are the evidence.
- **No edge cases** — if Part 3 is empty, the comparison is probably superficial. Every real technology has situations where it loses.
- **Ignoring migration cost** — "just switch" is almost never true for infrastructure decisions. Cost of switching is part of the verdict.

## Section weights (standard 20-30 pp)

| Section | Pages |
|---------|-------|
| Cover + TOC + ES | 3 |
| Part 1 (Dimensions) | 1-2 |
| Part 2 (Head-to-head) | 10-14 |
| Part 3 (Edge cases) | 2-3 |
| Part 4 (Decision) | 2-3 |
| Appendices | 3-4 |
