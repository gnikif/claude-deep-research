// Design system for AI-Native Organization report
// See report/pdf-pipeline-plan.md §6 for rationale

// ─────────── Palette ───────────
#let c-text       = rgb("#1A1A1A")  // main body / headings
#let c-text-2     = rgb("#4B5563")  // slate-600 — sub-headings, captions heavy
#let c-text-3     = rgb("#6B7280")  // slate-500 — captions, sources
#let c-line       = rgb("#E5E7EB")  // gray-200 — dividers, table borders
#let c-bg-soft    = rgb("#F9FAFB")  // table header bg
#let c-accent     = rgb("#2563EB")  // blue-600 — key numbers, data accents
#let c-warn       = rgb("#DC2626")  // red-600 — anti-pattern, failure
#let c-ok         = rgb("#059669")  // emerald-600 — principle, optimum
#let c-bg-warn    = rgb("#FEF2F2")  // callout warning bg
#let c-bg-info    = rgb("#EFF6FF")  // callout info bg
#let c-bg-ok      = rgb("#ECFDF5")  // callout principle bg

// ─────────── Fonts ───────────
#let font-body = ("Aeroport", "Helvetica Neue", "Arial")
#let font-mono = ("Menlo", "Courier New")

// ─────────── Page / Body ───────────
#let setup(doc, lang: "ru", title: "") = {
  set document(title: title)
  set page(
    paper: "a4",
    margin: (top: 22mm, bottom: 22mm, left: 20mm, right: 20mm),
    header-ascent: 10mm,
    footer-descent: 10mm,
  )
  set text(
    font: font-body,
    size: 10.5pt,
    lang: lang,
    fill: c-text,
    hyphenate: true,
  )
  set par(
    leading: 0.68em,
    spacing: 1.15em,
    justify: true,
    first-line-indent: 0pt,
  )

  // Headings — disable justify so titles don't get stretched
  show heading: set par(justify: false, leading: 0.45em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(0pt)
    block(
      below: 1.5em,
      above: 0em,
      text(font: font-body, weight: 700, size: 22pt, fill: c-text, it.body),
    )
    // decorative line under H1
    line(length: 100%, stroke: 1pt + c-line)
    v(1.1em)
  }
  show heading.where(level: 2): it => {
    v(1.9em, weak: true)
    block(
      below: 1.0em,
      text(font: font-body, weight: 700, size: 15pt, fill: c-text, it.body),
    )
  }
  show heading.where(level: 3): it => {
    v(1.4em, weak: true)
    block(
      below: 0.7em,
      text(font: font-body, weight: 500, size: 12.5pt, fill: c-text, it.body),
    )
  }
  show heading.where(level: 4): it => {
    v(1.0em, weak: true)
    block(
      below: 0.5em,
      text(font: font-body, weight: 500, size: 11pt, fill: c-text-2, it.body),
    )
  }

  // Links — subtle underline, accent color
  show link: it => text(fill: c-accent, it)

  // Lists
  set list(indent: 1.2em, body-indent: 0.55em, marker: ([•], [◦]))
  set enum(indent: 1.2em, body-indent: 0.55em)

  // Default table style — used by #table()
  set table(
    stroke: none,
    inset: (x: 7pt, y: 6pt),
    fill: (_, y) => if y == 0 { c-bg-soft } else { none },
  )
  show table.cell.where(y: 0): set text(weight: 700, size: 9.5pt)
  show table: it => {
    v(0.3em)
    block(
      stroke: (top: 1pt + c-line, bottom: 1pt + c-line),
      it
    )
    v(0.3em)
  }

  // Header on pages 2+ (not on cover)
  set page(
    header: context {
      let page-num = counter(page).get().first()
      if page-num > 1 {
        block(
          below: 0.4em,
          text(
            size: 8pt,
            fill: rgb("#9CA3AF"),
            if lang == "ru" {
              [AI-Native организация #h(1fr) #page-num]
            } else {
              [AI-Native organization #h(1fr) #page-num]
            }
          ),
        )
      }
    },
  )

  doc
}

// ─────────── Callout blocks ───────────
#let callout(kind: "info", title: none, body) = {
  let (border, bg) = if kind == "warning" {
    (c-warn, c-bg-warn)
  } else if kind == "principle" {
    (c-ok, c-bg-ok)
  } else {
    (c-accent, c-bg-info)
  }
  v(0.6em, weak: true)
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3pt + border),
    inset: (x: 14pt, y: 12pt),
    radius: 0pt,
    breakable: false,
    {
      if title != none {
        text(weight: 700, size: 10pt, fill: border, title)
        v(0.5em, weak: true)
      }
      body
    }
  )
  v(0.7em, weak: true)
}

// ─────────── Figure block — keeps caption + source with figure ───────────
#let fig-block(body) = {
  v(1.2em, weak: true)
  block(
    breakable: false,
    body
  )
  v(1.0em, weak: true)
}

// ─────────── Figure caption ───────────
#let fig-caption(num, title) = {
  v(0.7em, weak: true)
  block(
    above: 0.9em,
    below: 0.4em,
    {
      text(weight: 700, size: 9.5pt, fill: c-text, [Рис. #num. ])
      text(weight: 400, size: 9.5pt, fill: c-text, title)
    }
  )
}

#let fig-caption-en(num, title) = {
  v(0.7em, weak: true)
  block(
    above: 0.9em,
    below: 0.4em,
    {
      text(weight: 700, size: 9.5pt, fill: c-text, [Fig. #num. ])
      text(weight: 400, size: 9.5pt, fill: c-text, title)
    }
  )
}

#let fig-source(body) = {
  block(
    above: 0.3em,
    below: 1.0em,
    text(size: 8.5pt, style: "italic", fill: c-text-3, body)
  )
}

// ─────────── Keep-table-together helper (avoid orphan tables at page bottom) ───────────
#let keep-together(body) = {
  block(breakable: false, body)
}

// ─────────── Horizontal rule / soft divider ───────────
#let soft-divider = {
  v(0.6em)
  line(length: 100%, stroke: 0.5pt + c-line)
  v(0.6em)
}

// ─────────── Lead paragraph (Executive summary etc.) ───────────
#let lead(body) = {
  block(
    above: 0.6em,
    below: 0.9em,
    text(size: 11.5pt, fill: c-text, body)
  )
}

// ─────────── Number / stat chip (big number inline) ───────────
#let stat(n, label: none) = {
  box({
    text(weight: 700, size: 13pt, fill: c-accent, n)
    if label != none [ #text(size: 9.5pt, fill: c-text-3, label)]
  })
}
