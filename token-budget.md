# Token Budget Estimation

Used in Phase 2 (planning) to announce expected token usage. Critical: the user has hit limits in the past; surface estimates BEFORE gathering starts, not after.

## Rough formula

For a research with N sources:

| Component | Formula | Notes |
|-----------|---------|-------|
| Interview phase | ~5-10K | Q&A + writing brief |
| Plan phase | ~5-10K | This doc + iteration |
| Source gathering — sub-agents' contexts | N × 20-25K | Each sub-agent has its own context — FREE for main |
| Source gathering — compact returns to main | N × 0.5-1K | ~500 words per return |
| Outline | ~5-10K | Structure only |
| Writing (draft) | ~50-100K | Proportional to length (20-30 pp → 50-80K; 40+ pp → 100K+) |
| PDF conversion + verification | ~20-30K | Typst source + compile + screenshots |
| **Main context total** | **~90-180K** | depends on N |

## Examples

### Mini research (N = 20 sources, 10-15 pp output)

| Phase | Main context cost |
|-------|-------------------|
| Interview | 6K |
| Plan | 6K |
| Source gathering returns | 15K (20 × ~0.75K) |
| Outline | 5K |
| Draft | 40K |
| PDF | 15K |
| **Total** | **~87K** |

Fits comfortably in 1 session. Safe.

### Standard research (N = 60 sources, 20-30 pp output)

| Phase | Main context cost |
|-------|-------------------|
| Interview | 8K |
| Plan | 8K |
| Source gathering returns | 45K (60 × ~0.75K) |
| Outline | 10K |
| Draft | 70K |
| PDF | 25K |
| **Total** | **~166K** |

**Cutting it close.** One autocompact likely during writing. Need to commit draft to disk after each section so compact doesn't lose work.

### Max research (N = 150 sources, 40+ pp output)

| Phase | Main context cost |
|-------|-------------------|
| Interview | 10K |
| Plan | 10K |
| Source gathering returns | 110K (150 × ~0.75K) |
| Outline | 15K |
| Draft | 120K |
| PDF | 40K |
| **Total** | **~305K** |

**Does not fit one session.** Plan for 2-3 sessions with `claude --resume`:
- Session 1: phases 1-3 (ends after source gathering, draft not started)
- Session 2: phase 4 (writing) — can resume reading outline + source-index from disk
- Session 3 (optional): phase 5 (PDF)

State persists via files in `brain/researches/{slug}/` — resume is safe.

## What to announce to the user (Phase 2)

Template:

```
Token budget for this research:

- Source gathering via sub-agents: {N} agents × ~20K = {N×20}K tokens BUT consumed in their own contexts, so main context sees only compact returns (~{N×0.75}K).
- Main context total across all phases: ~{X}K
- Standard Claude context limit: 200K safe working (150K leaves compact buffer)

Verdict: {fits in one session / likely one autocompact / needs multi-session}

If multi-session:
- Session 1: intake + plan + source gathering ({hours} h)
- Session 2: outline + draft ({hours} h)  
- Session 3 (optional): PDF polish ({hours} h)

All state persists to `brain/researches/{slug}/` so resume is safe.

If you want to cut the budget: reduce source count to {K}. I recommend keeping at least {M} Tier-A sources.
```

## Strategies to save tokens

### During source gathering
- **Sub-agents return ≤ 500 words each.** Enforce in dispatch prompt.
- **Full source text goes to disk**, never returned to main.
- **Dedup before writing.** Multiple agents finding same source → one canonical entry.

### During writing
- **One section at a time.** Write, save, don't re-read.
- **Don't load all tier-A notes at once.** Only load the 3-8 relevant to the current section.
- **Use status.md** to track what's done without re-reading draft.
- **Appendices last.** They're heavy (long tables) and can be dropped if token-starved.

### During PDF
- **Don't render every page** for visual QA — render 5-8 key pages (cover, TOC, each figure, problem-prone tables).
- **Incremental compile.** Change one figure, recompile, re-render only that page.
- **Final proofread uses pdftotext** (cheap) rather than re-reading the .typ source.

## Warning signs the budget is blowing

During the research, if you notice:

- Single sub-agent returning > 1000 words → its dispatch was wrong, truncate and re-dispatch
- Context at 80% before writing starts → don't start draft yet, commit source-index and interview to disk, warn user
- Draft section exceeding 15K → it's probably bloat, tighten
- Re-reading the same source file multiple times in one session → summarize to a note, use the note

## Checkpoint: announce budget, get user ACK

User must explicitly acknowledge the budget estimate in Phase 2. Do not dispatch sub-agents until they say "OK / approve / поехали". If they ask to reduce → propose specific cuts (drop Tier C, shrink from 60 to 40 sources, etc.).
