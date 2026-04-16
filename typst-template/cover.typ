// Cover page for AI-Native Organization report
// Spec: pdf-pipeline-plan.md §5

#import "template.typ": c-text, c-text-2, c-text-3, c-line, c-accent, c-warn, font-body

#let cover(
  big-number: "5,5%",
  hook-line-1: "столько компаний из 3 235",
  hook-line-2: "фиксируют измеримый ROI от AI",
  hook-source: "— Deloitte State of AI 2026, опрос в 24 странах",
  title: "AI-Native организация",
  subtitle: "как компании трансформируются с помощью AI\nи что из этого работает",
  footer: "Апрель 2026 · 85 кейсов · 80 источников · 18 задокументированных провалов",
) = {
  page(
    margin: (top: 0mm, bottom: 28mm, left: 26mm, right: 26mm),
    header: none,
    footer: none,
    {
      // ─── Top color band with thin accent rule ───
      block(
        width: 100% + 52mm,  // bleed into margin
        height: 6mm,
        fill: rgb("#2563EB"),
        spacing: 0em,
      )
      v(-6mm)
      block(
        width: 100% + 52mm,
        height: 1mm,
        fill: rgb("#DC2626"),
        spacing: 0em,
      )

      v(34mm)

      // ─── Big number — shock opener (smaller, with color accent on %) ───
      block(
        text(
          font: font-body,
          weight: 700,
          size: 140pt,
          tracking: -3pt,
          fill: c-text,
          big-number,
        )
      )

      v(10mm)

      // ─── Decorative accent line before hook ───
      block(
        above: 0em,
        below: 3mm,
        {
          box(width: 28mm, height: 3pt, fill: rgb("#2563EB"))
        }
      )

      block(
        text(font: font-body, weight: 400, size: 15pt, fill: c-text, hook-line-1)
      )
      block(
        above: 0.4em,
        text(font: font-body, weight: 400, size: 15pt, fill: c-text, hook-line-2)
      )

      v(4mm)
      block(
        text(font: font-body, style: "italic", size: 10.5pt, fill: c-text-3, hook-source)
      )

      // Big empty space — visual pause
      v(1fr)

      // Thin line divider
      line(length: 100%, stroke: 0.8pt + c-line)

      v(10mm)

      // Title block at the bottom — accent bar on left
      block(
        {
          box(
            width: 4pt,
            height: 30pt,
            fill: rgb("#2563EB"),
            baseline: 20pt,
          )
          h(10pt)
          text(font: font-body, weight: 700, size: 24pt, fill: c-text, title)
        }
      )
      v(1.5mm)
      block(
        inset: (left: 14pt),
        text(font: font-body, weight: 400, size: 13pt, fill: c-text-2, subtitle)
      )

      v(8mm)
      block(
        inset: (left: 14pt),
        text(font: font-body, size: 9pt, fill: c-text-3, footer)
      )
    }
  )
}
