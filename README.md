# Deep Research — Claude Code skill

Structured deep-research methodology for Claude Code that produces a cited Markdown report (optionally compiled to PDF) with storyline, confidence-rated patterns, and optional failure counterfactuals.

Heavyweight, multi-phase pipeline (5 phases, multi-hour, sub-agents, 20–150 sources). Optimized against the failure modes observed in prior runs: neural-slop without narrative, missing TOC, orphan tables, figures overflowing margins, tight callouts, missing counterfactuals, token-starvation on source gathering.

## Installation

```bash
cd ~/.claude/skills
git clone https://github.com/gnikif/claude-deep-research.git deep-research
```

That's it. Restart Claude Code (or open a new session) and the skill will be available.

## Activation

The skill activates **only** on an explicit phrase:

- `хочу deep research`
- `сделай deep research`
- `do a deep research on X`
- `do deep research`

It will **not** trigger on lightweight asks like "сделай исследование", "посмотри про X", "расскажи про Y", "собери инфу" — by design. The pipeline is heavyweight and meant for serious research tasks only.

## What you get

| Phase | Artifact | User checkpoint |
|-------|----------|-----------------|
| 1. Interview | `research-brief.md` | implicit (user answers) |
| 2. Plan | `research-plan.md` + `token-budget.md` | **YES — user approves plan** |
| 3. Source gathering | `sources/` + `source-index.md` | no (done by sub-agents) |
| 4. Writing | `draft.md` with inline citations | **YES — user approves draft structure** |
| 5. Delivery | `report.md` (+ `report.pdf`) | **YES — final polish on output** |

## Storyline catalog

Pick one during interview:

- **playbook** — "X companies doing Y: what works, what fails, how to do it"
- **comparative** — "X vs Y": head-to-head across dimensions
- **trends** — "What's happening in market M": landscape + key shifts + outlook
- **failure-analysis** — "Why did X go wrong": root-cause, alternative paths

## Structure

```
deep-research/
├── SKILL.md                    # main entry point + critical rules
├── token-budget.md             # source budget formula
├── phases/                     # one file per phase (read before starting)
├── storylines/                 # 4 storyline templates
├── checklists/                 # run before each checkpoint
└── typst-template/             # PDF template (Typst)
```

## Requirements

- Claude Code
- For PDF output: [Typst](https://typst.app/) installed locally (`brew install typst` on macOS)

## License

MIT — use, fork, modify freely.
