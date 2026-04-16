# Checklist: PDF polish

Run after Phase 5 compile, before user checkpoint #3.

Render pages at 130 DPI via PyMuPDF (`fitz`) and inspect:
- Cover (page 1)
- TOC (page 2)
- 1 page per section (3-5 pages)
- Any page with a figure
- Any page with a large table

## Cover checklist

- [ ] Accent color band bleeds to edge (not contained inside margin)
- [ ] Big shock number is ≤ 140pt (not the original 180pt — we reduced this)
- [ ] Number doesn't overlap the hook text below it (critical — decimals overhang if font too large)
- [ ] Tracking is negative (~-3pt) so the number looks dense
- [ ] Hook line below number: source attributed ("— Deloitte State of AI 2026")
- [ ] Thin divider line above the title block
- [ ] Title has a left accent bar (4pt × 30pt colored rectangle)
- [ ] Subtitle indented to align past the accent bar
- [ ] Footer at bottom with date · N cases · N sources · N failures
- [ ] No page header on cover (`header: none`)

## TOC checklist

- [ ] "Содержание" / "Contents" heading at top, 22pt bold
- [ ] Horizontal rule under heading
- [ ] H1 entries: bold, 11pt, `c-text`
- [ ] H2 entries: normal weight, 10pt, `c-text-2` (lighter gray), indented 1.2em under H1
- [ ] Dot leaders connecting title to page number
- [ ] Page numbers right-aligned
- [ ] Numbers match actual pages (re-verify after any content change)
- [ ] Executive Summary appears on page 3 (not page 2 — TOC bumped it)
- [ ] No H3 entries (depth: 2 only)

## Page header (all pages from 3+)

- [ ] Format: "{Title} · {page-num}" (space-separator)
- [ ] Color `#9CA3AF` (light gray)
- [ ] Font size 8pt
- [ ] No header on cover or TOC (counter(page) > 1 check, adjusted if TOC adds page)

## Body typography

- [ ] Line leading 0.68em (not tight)
- [ ] Paragraph spacing 1.15em
- [ ] Paragraphs justified
- [ ] No runaway hyphenation (more than 3 consecutive hyphenated lines — adjust if found)
- [ ] H1 triggers pagebreak (`pagebreak(weak: true)`)
- [ ] H2 has v(1.9em, weak: true) before and v(1.0em) after
- [ ] H3 has v(1.4em) before, v(0.7em) after

## Callouts

- [ ] Every callout uses `breakable: false`
- [ ] v(0.6em, weak: true) above the callout
- [ ] v(0.7em, weak: true) below the callout
- [ ] Callout title in the accent color (matches kind: info=blue, warning=red, principle=green)
- [ ] Callout body is a single block, not split across pages
- [ ] No callout immediately adjacent to another callout (needs text between)

## Figures

- [ ] Canvas width ≤ 170mm for A4 with 20mm margins (effective text width is 170mm)
- [ ] Figure 1 (funnel) ≤ 90mm wide (narrower because of labels to the right)
- [ ] Labels inside figure don't overlap each other
- [ ] Labels don't overlap data marks (e.g., dot markers should be on the curve, not behind labels)
- [ ] For curves with highlighted bands: band drawn BEFORE axes (prevents axis gap)
- [ ] Arrows in stack/flow diagrams point in the semantically correct direction (top-down for reading order)
- [ ] Fig number + caption beneath: `fig-caption(N, [title])`
- [ ] Source line beneath caption: `fig-source([...])`
- [ ] v(1.0em) below fig-source (prevents next paragraph pinning)
- [ ] Entire figure + caption + source wrapped in `fig-block[...]` (breakable: false) so it never splits

## Tables

- [ ] Column count ≤ 6 (if more, redesign or split)
- [ ] Headers bold, 9.5pt, with `c-bg-soft` background
- [ ] Body cells 10pt (default)
- [ ] Cell inset (x: 7pt, y: 6pt)
- [ ] Top and bottom border (1pt + c-line)
- [ ] No vertical rules (open style)
- [ ] `table.header([...])` used so headers repeat on page-break
- [ ] Small tables (≤ 5 rows) wrapped in `keep-together[...]` to prevent orphan row at page bottom
- [ ] Long tables allowed to split only if header repeats

## Links

- [ ] Every `[text](url)` / `#link()` renders in accent color
- [ ] Links clickable in the PDF (verify by clicking in viewer)
- [ ] No broken URLs (spot-check 5 random links — should all resolve)
- [ ] URL itself not printed (text only) — unless URL is a reference in the sources appendix

## Numbers / language

- [ ] RU: decimal comma ("5,5%"), narrow non-breaking space in thousands ("3 235")
- [ ] EN: decimal point ("5.5%"), comma in thousands ("3,235")
- [ ] Currency symbols correct locale (EN: "$60M", RU: "\\$60 млн")
- [ ] Dates: RU "апрель 2026", EN "April 2026"

## Bilingual consistency

- [ ] Same number of pages ± 1 (structural equivalence)
- [ ] Same figure numbers across both
- [ ] Same section numbering
- [ ] Same tables with same companies in same order

## Orphan / widow control

- [ ] No H2 heading as last element on a page (should trigger break)
- [ ] No 1-line paragraph at top of next page after a break
- [ ] No table row orphaned from its table
- [ ] No caption orphaned from its figure

## Final sanity check

- [ ] PDF opens without warnings in Preview/Adobe
- [ ] File size reasonable (typical: 300-600 KB for 20-25 pp with vector figures)
- [ ] All fonts embed correctly (check with `mdls -name kMDItemFonts` on macOS or `pdffonts` on Linux)
- [ ] Selectable text (not rasterized)

## If something fails

See `phases/5-pdf.md` §"Common breakages and fixes" table for lookup. Most issues are solved by:
1. Adjusting v() spacing in template.typ
2. Widening/narrowing figure canvas
3. Adding keep-together to tables
4. Reordering draw commands in figures (axes after bands)

After fix: recompile, re-render, re-check only the affected page(s).
