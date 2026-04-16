# Phase 3 — Source gathering via sub-agents

Goal: populate `sources/` directory with Tier-classified source notes and a `source-index.md`. **No user checkpoint here** — user approved this step to happen unattended in Phase 2.

## Why sub-agents (critical)

Direct WebFetch of 50+ sources will destroy the main context:
- 50 sources × 6-10K tokens per page = 300-500K tokens
- Main context can't hold that
- Even if it could, writing after that leaves zero room for revision

Sub-agents solve this:
- Each agent runs in its own context
- Returns ≤500 words of compact bullets + inline links back to main
- Full text of important sources → written to disk, not returned
- Main context only accumulates compact summaries + disk paths

## Tier classification — source quality

See [checklists/source-quality.md](../checklists/source-quality.md) for full criteria.

- **Tier A (primary)**: company engineering blogs, earnings calls, SEC filings, official technical docs, executive posts on official channels. Evidence value: very high.
- **Tier B (secondary analysis)**: major outlets (WSJ, FT, NYT, Fortune, Bloomberg, The Information, The Register), consulting reports (Deloitte, McKinsey, BCG, Gartner), academic papers. Evidence value: high, but may have interpretation bias.
- **Tier C (secondary synthesis)**: aggregator newsletters, personal Substacks, podcast transcripts, Medium posts from non-primaries. Evidence value: useful for context, but requires corroboration.

**Rule**: every main pattern needs ≥3 independent sources, at least 1 of which is Tier A.

## Sub-agent dispatch pattern

### Planning the dispatch

From `research-plan.md §6`, you have a list of sub-topics. For each:
1. Assign one sub-agent.
2. Give it 3-5 anchor URLs if known, plus 5-10 search terms.
3. Target: 5-15 sources per sub-agent.
4. Budget: each sub-agent burns ~15-25K of its own context, returns ≤500 words.

### Dispatch prompt template

When spawning a sub-agent (via `Agent` tool, `subagent_type: general-purpose`):

```
You are a research sub-agent gathering sources on: **{sub-topic}**.

CONTEXT: This is part of a larger deep-research project on "{central question}". Other sub-agents are covering other sub-topics in parallel — stay in your lane.

QUERIES to run (pick best 3-5 that actually retrieve):
- {query 1}
- {query 2}
...

ANCHOR URLS to fetch if findable:
- {url 1} — {why}
- {url 2} — {why}

DELIVERABLES (what you return to main):
Return a single Markdown block with up to 15 sources. For each:
- **Title** — Org — {date}
- **Tier**: A / B / C (use [tier criteria])
- **URL**: {inline link}
- **1-line finding**: {claim}
- **Confidence**: High / Medium / Low (based on primary vs. secondary)

DO NOT return the full article text. Instead, for each Tier A source, write the full notes to a file at:
`brain/researches/{topic-slug}/sources/tier-a/{source-slug}.md`

The file should contain:
- Source metadata (title, org, author, date, URL)
- Verbatim key quotes with page/section markers
- Your 1-paragraph synthesis of what this source establishes
- Any numbers / dates / entities worth pulling into the main report

REJECT sources that are:
- Older than {recency cutoff}
- Behind paywalls with no archive.org / cached version
- Obvious rehashes without new data
- Single-blogger opinions with no sourcing of their own (unless the blogger IS the primary, e.g., a CEO on their own blog)

If you find gold — a primary source with unique data — flag it with **⭐** in the compact return.

Budget: ~20K tokens of your context. Return in one response.
```

### Running dispatches

- Dispatch **all sub-agents in parallel** — one message with multiple `Agent` tool calls. ~{N/10} agents at once.
- Save the compact returns to `brain/researches/{topic-slug}/sources/agent-returns/agent-{sub-topic-slug}.md`.
- After all agents finish, aggregate into `source-index.md` (next section).

### Dedup

Multiple agents may find the same source. Dedup by URL. Keep the Tier-A agent's notes over Tier-B's for the same source.

## source-index.md format

```markdown
# Source Index — {Topic Title}

Total: {N} sources ({A} Tier-A, {B} Tier-B, {C} Tier-C)
Last updated: {date}

## Tier A (primary, {A} sources)

| # | Title | Org | Date | 1-line finding | URL |
|---|-------|-----|------|----------------|-----|
| A01 | ⭐ {title} | {org} | {date} | {claim} | [link]({url}) |
| A02 | ... | ... | ... | ... | ... |

## Tier B (secondary analysis, {B} sources)

...

## Tier C (context, {C} sources)

...

## Sources by sub-topic

- **Sub-topic 1**: A01, A03, B02, B07, C12
- **Sub-topic 2**: A02, A05, B01, B03

## ⭐ Highlights (unique primary data)

- A01: {what makes it unique}
- A05: ...
```

## Validation before Phase 4

Auto-check (no user checkpoint):
- [ ] ≥ 1 Tier-A source per sub-topic
- [ ] No source older than recency cutoff
- [ ] source-index.md generated and committed
- [ ] For each planned pattern in the storyline, at least 3 independent sources exist in the index

If a sub-topic has zero Tier A → either dispatch a targeted follow-up agent, or surface to user: "Sub-topic X has only Tier B/C sources, evidence is thin. Continue or drop?"

## Failure modes to avoid

- **Agent returning full article text** → you burn context. The dispatch prompt must say explicitly "do not return full text".
- **Agents exceeding scope and returning 30+ sources** → dedup gets messy. Cap explicitly in prompt: "max 15 per agent".
- **Agents producing slop summaries** ("AI is transforming business") → insist on claim-level 1-liners with numbers and entities.
- **Skipping Tier-A targets** → agents prefer easy-to-summarize blog posts. Force anchor URLs in the prompt.
- **Parallel-dispatch overlap** → two agents hit the same primary source. Acceptable; dedup in aggregation.

## When to stop gathering

- All sub-topics have ≥ required sources
- Diminishing returns: last 2 agents added <3 unique sources each
- Token budget hit — check main-context budget before dispatching more

Once done, move to Phase 4.
