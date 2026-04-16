# Phase 5 — PDF delivery

Goal: convert `report-{lang}.md` to a polished PDF using the vetted Typst pipeline. User approves final output (checkpoint #3).

**Skip this phase if format was "Markdown only".**

## Why Typst (not LaTeX, not Pandoc defaults)

We iterated this pipeline on the AI-Native Org research. Typst:
- Native PDF, fast compile (~2s for 20 pages)
- Clean syntax for design control (callouts, figures, tables)
- Supports CeTZ / cetz-plot for hand-crafted diagrams (no D2 compile, no external tools)
- Page-aware typesetting — `breakable: false` blocks actually work

## Pipeline

```
report-{lang}.md
    ↓ (manual port — Claude writes Typst source)
report/typst/report-{lang}.typ
    + report/typst/template.typ        ← skill template (override accent/font here)
    + report/typst/cover.typ           ← skill template (parametrized)
    + report/typst/figures.typ         ← skill template + custom figures for this report
    ↓ (typst compile)
report/ai-native-org-report-{lang}.pdf
```

## Setup

1. Copy skill templates into the research folder:
   ```bash
   mkdir -p brain/researches/{slug}/report/typst
   cp ~/.claude/skills/deep-research/typst-template/*.typ brain/researches/{slug}/report/typst/
   ```
2. Apply design overrides from Phase 1 brief to `template.typ` (only the `#let c-accent = rgb("#...")` etc. lines at the top).
3. Write `report-{lang}.typ` importing the template:
   ```typst
   #import "template.typ": *
   #import "figures.typ": *
   #import "cover.typ": cover

   #cover(
     big-number: "5.5%",
     hook-line-1: "of X companies surveyed",
     hook-line-2: "report Y",
     hook-source: "— {Primary source name}",
     title: "{Title}",
     subtitle: "{Subtitle}",
     footer: "{Date · N cases · N sources · N failures}",
   )

   #show: doc => setup(doc, lang: "en", title: "{Title}")

   // TOC block — required
   #block(below: 1.2em,
     text(weight: 700, size: 22pt, [Contents]))
   #line(length: 100%, stroke: 1pt + c-line)
   #v(1.0em)
   #show outline.entry.where(level: 1): set text(weight: 700, size: 11pt, fill: c-text)
   #show outline.entry.where(level: 2): set text(weight: 400, size: 10pt, fill: c-text-2)
   #show outline.entry: it => { v(0.35em, weak: true); it }
   #outline(title: none, depth: 2, indent: 1.2em)
   #pagebreak()

   // ... body from Markdown, using template helpers ...
   ```

## Markdown → Typst conversion rules

- `# Heading 1` → `= Heading 1`
- `## Heading 2` → `== Heading 2`
- `**bold**` → `*bold*`
- `*italic*` → `_italic_`
- `[text](url)` → `#link("url")[text]`
- `| table |` → `#table(columns: ..., ...)` with `table.header(...)`
- Lists stay similar (`- item` ≈ `- item` in Typst)
- Code blocks → triple-backtick ``` (same)
- Images / figures → use `figures.typ` helpers, NOT raw image embeds — this research style hand-draws visuals

## Required elements (non-negotiable)

1. **Cover** — shock number ≤ 140pt, accent band, blue accent rule, title with left accent bar, footer line with date / case count / source count.
2. **TOC** — `outline(depth: 2)` on page 2, with the show rules above. H1 bold, H2 light-gray indented. Dot leaders, right-aligned page numbers.
3. **Page header** from page 3 onward — "{Title} · {page-num}" using the `set page(header: context {...})` already in template.
4. **Executive summary** — 5 numbered findings, then a summary pattern table.
5. **Inline links** via `#link(...)` — visible in the accent color.
6. **Callouts** for key takeaways / warnings / principles via `callout(kind: "info"|"warning"|"principle", title: "...")`. Every callout must use `breakable: false` (already set in template).
7. **Figures** in `#fig-block { ... #fig-caption(n, [...]); #fig-source([...]) }` wrappers — these keep caption + source with the figure and add breathing space.
8. **Keep-together wrappers** (`keep-together[...]`) around any small (≤5-row) table to prevent orphan rows at page bottom.

## Figure catalog (5 vetted types)

Copy from `figures.typ` and adapt data. Do NOT invent new figure types without careful testing — every one of these has been debugged for spacing, overflow, and readability.

| Type | Use for | Function | Max width |
|------|---------|----------|-----------|
| **Funnel** | Conversion / attrition through stages | `fig-01-funnel(lang: "...")` | 90mm |
| **Arc (timeline)** | Event sequence with turning points | `fig-02-arc(lang: "...")` | 170mm |
| **Curve + band** | Paradox / optimum zone | `fig-03-curve(lang: "...")` | 170mm |
| **Stack (layered)** | Architecture / hierarchy | `fig-04-stack(lang: "...")` | 170mm |
| **Hub-spoke** | Org / network around center | `fig-05-hub-spoke(lang: "...")` | 170mm |
| **Maturity spectrum** | Progression across levels | `fig-06-maturity(lang: "...")` | 170mm |

### Adaptation

For a new research, start from `figures.typ` and:
- Keep the structure of each `#let fig-XX-...` function
- Swap content: labels, numbers, positions
- Test compile after each swap — layout is fragile
- For RU: use decimal comma "1,7", narrow non-breaking space in thousands "3 235"
- For EN: "1.7", "3,235"
- Labels that would collide: push further apart BEFORE increasing canvas size

## Compile & verify

```bash
cd brain/researches/{slug}/report
typst compile typst/report-ru.typ ai-native-org-report-ru.pdf
typst compile typst/report-en.typ ai-native-org-report-en.pdf
```

Render key pages for visual QA:
```python
import fitz
doc = fitz.open("report.pdf")
for p in [0, 1, 4, 8, 15]:  # cover, TOC, figure pages, table pages
    pix = doc[p].get_pixmap(dpi=130)
    pix.save(f"/tmp/qa-p{p+1:02d}.png")
```

Read screenshots and check against [checklists/pdf-polish.md](../checklists/pdf-polish.md).

## PDF polish checklist (short version — full in checklists/)

- [ ] Cover: number doesn't overlap hook, accent band bleeds to edge, title has left bar
- [ ] TOC on page 2, H1 bold, H2 light indented, dot leaders, page numbers match body
- [ ] Header "Title · N" on pages 3+, not on cover/TOC
- [ ] No figure overflows left/right margins
- [ ] Every figure has caption + source, extra space below
- [ ] Every callout has `breakable: false`, v(0.6em) above, v(0.7em) below
- [ ] No table row orphaned at page bottom (wrap small tables in `keep-together[...]`)
- [ ] No heading at page bottom with body on next page (template's `v(1.9em, weak: true)` before H2 handles most cases)
- [ ] All inline links render in accent color and are clickable
- [ ] Figure labels don't collide with each other or with data points
- [ ] RU: decimal comma + narrow space thousands; EN: decimal point + comma thousands
- [ ] Page numbers in TOC match actual pages (re-verify after any content change)

## Common breakages and fixes

| Symptom | Cause | Fix |
|---------|-------|-----|
| Figure overflows right margin | Canvas too wide for A4 text width (170mm) | Reduce canvas width in figure function; add `#align(center, ...)` wrapper |
| Text in figure collides with other text | Labels too close for font size | Increase x-spacing between events, not font shrink |
| Callout stuck to next paragraph | Missing v() after block | Ensure template's callout helper adds v(0.7em, weak: true) below |
| Small table splits across pages | Missing keep-together wrapper | `#keep-together[#table(...)]` |
| Heading at page bottom | Weak break not strong enough | Increase v(1.9em) before H2 in template |
| TOC page numbers wrong | Typst needs recompile | Rerun `typst compile` — outline is built on compile |
| Axis gap where band overlaps | Band drawn after axis line | Reverse draw order: rect first, lines second |

## Final hand-off

1. Re-render all pages (or at least cover + TOC + 3 key body pages) at 130 DPI → show to user.
2. Ask: "Подтверждаешь финальный PDF? Или правки?"
3. On approval: report delivery paths (Markdown + PDF files) and close session.

If user asks for Confluence upload or other downstream — that's a separate action, not part of this skill.
