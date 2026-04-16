// CeTZ-based figures for AI-Native Organization report
// All 6 figures drawn natively in CeTZ (no external SVG dependency)

#import "@preview/cetz:0.4.2"
#import "@preview/cetz-plot:0.1.3"
#import "template.typ": c-text, c-text-2, c-text-3, c-line, c-accent, c-warn, c-ok, c-bg-soft, font-body

// ─────────── РИС-01: AI ROI gap funnel ───────────
// Four-stage funnel: 100% pilots → 95% don't scale → 42% abandoned → 5.5% measurable ROI
#let fig-01-funnel(lang: "ru") = {
  let labels = if lang == "ru" {
    (
      ("Запустили AI-пилоты", "100%"),
      ("Пилоты не масштабируются", "95%"),
      ("Свернули проекты", "42%"),
      ("Измеримый ROI", "5,5%"),
    )
  } else {
    (
      ("Started AI pilots", "100%"),
      ("Pilots did not scale", "95%"),
      ("Projects abandoned", "42%"),
      ("Measurable ROI", "5.5%"),
    )
  }

  cetz.canvas(length: 1mm, {
    import cetz.draw: *

    // Total canvas width 160mm — fits comfortably within 170mm text width with breathing room
    let funnel-W = 90.0
    let H = 70.0
    let widths = (90.0, 68.0, 46.0, 24.0)
    let colors = (
      rgb("#DBEAFE"),  // blue-100
      rgb("#BFDBFE"),  // blue-200
      rgb("#93C5FD"),  // blue-300
      rgb("#DC2626"),  // red-600 — final survivor
    )
    let step = H / widths.len()
    let cx = funnel-W / 2

    // Draw trapezoids stacked vertically
    for (i, w) in widths.enumerate() {
      let y-top = H - i * step
      let y-bot = y-top - step + 1.5
      let w-top = if i == 0 { widths.at(i) } else { widths.at(i - 1) }
      let w-bot = w

      // trapezoid
      line(
        (cx - w-top / 2, y-top),
        (cx + w-top / 2, y-top),
        (cx + w-bot / 2, y-bot),
        (cx - w-bot / 2, y-bot),
        close: true,
        fill: colors.at(i),
        stroke: 0.4pt + rgb("#CBD5E1"),
      )

      // percent label (right side, outside)
      let lab-y = (y-top + y-bot) / 2
      let (desc, pct) = labels.at(i)
      let pct-color = if i == widths.len() - 1 { rgb("#DC2626") } else { c-text }
      content(
        (funnel-W + 6, lab-y),
        anchor: "west",
        text(
          font: font-body,
          weight: 700,
          size: 13pt,
          fill: pct-color,
          pct,
        ),
      )
      content(
        (funnel-W + 22, lab-y),
        anchor: "west",
        text(
          font: font-body,
          weight: 400,
          size: 9pt,
          fill: c-text-2,
          desc,
        ),
      )
    }
  })
}

// ─────────── РИС-02: Klarna failure arc timeline ───────────
#let fig-02-klarna(lang: "ru") = {
  // Events spaced further apart; boxes narrower to avoid horizontal overlap.
  let events = if lang == "ru" {
    (
      (x: 18, label: "Q1 2024", title: "Запуск", sub: "Замена 700 операторов на AI-бота", kind: "up"),
      (x: 62, label: "Q3 2024", title: "Пик анонсов", sub: "$60M экономии; сокращение 5 500 → 3 422", kind: "up"),
      (x: 106, label: "2025", title: "Деградация", sub: "Рост повторных обращений, жалобы клиентов", kind: "down"),
      (x: 150, label: "Q1 2026", title: "Разворот", sub: "CEO: «мы зашли слишком далеко», возврат к найму людей", kind: "down"),
    )
  } else {
    (
      (x: 18, label: "Q1 2024", title: "Launch", sub: "700 agents replaced by AI bot", kind: "up"),
      (x: 62, label: "Q3 2024", title: "Peak headlines", sub: "$60M savings announced; 5,500 → 3,422 headcount", kind: "up"),
      (x: 106, label: "2025", title: "Decay", sub: "Repeat contacts rise, customer complaints", kind: "down"),
      (x: 150, label: "Q1 2026", title: "Reversal", sub: "CEO: \"we went too far\", humans rehired", kind: "down"),
    )
  }

  cetz.canvas(length: 1mm, {
    import cetz.draw: *

    let W = 170.0
    let axis-y = 36.0
    let box-w = 36.0

    // axis
    line(
      (0, axis-y),
      (W, axis-y),
      stroke: 1.5pt + c-text-2,
      mark: (end: ">"),
    )

    // events
    for ev in events {
      let marker-color = if ev.kind == "up" { c-accent } else { c-warn }

      // marker
      circle((ev.x, axis-y), radius: 1.6, fill: marker-color, stroke: none)

      // vertical tick
      if ev.kind == "up" {
        line((ev.x, axis-y), (ev.x, axis-y + 8), stroke: 0.8pt + c-line)
      } else {
        line((ev.x, axis-y), (ev.x, axis-y - 8), stroke: 0.8pt + c-line)
      }

      // date label under axis (pushed further to avoid overlapping next-row subs)
      content(
        (ev.x, axis-y - 5),
        anchor: "north",
        text(font: font-body, weight: 500, size: 8.5pt, fill: c-text-2, ev.label),
      )

      // title above/below
      let title-y = if ev.kind == "up" { axis-y + 14 } else { axis-y - 14 }
      let title-anchor = if ev.kind == "up" { "south" } else { "north" }
      content(
        (ev.x, title-y),
        anchor: title-anchor,
        text(font: font-body, weight: 700, size: 10pt, fill: marker-color, ev.title),
      )

      // sub-text with wrapping — more vertical spacing between title & sub
      let sub-y = if ev.kind == "up" { title-y + 6 } else { title-y - 6 }
      let sub-anchor = if ev.kind == "up" { "south" } else { "north" }
      content(
        (ev.x, sub-y),
        anchor: sub-anchor,
        box(
          width: box-w * 1mm,
          align(center,
            text(font: font-body, weight: 400, size: 8pt, fill: c-text, ev.sub)
          )
        ),
      )
    }
  })
}

// ─────────── РИС-03: Code quality paradox curve ───────────
#let fig-03-quality(lang: "ru") = {
  let labels = if lang == "ru" {
    (
      x: "Доля AI-сгенерированного кода, %",
      y: "Относительная частота ошибок",
      optimum: "Оптимум: 25–40%",
      peak-label: "×1,7 дефектов",
    )
  } else {
    (
      x: "Share of AI-generated code, %",
      y: "Relative defect rate",
      optimum: "Sweet spot: 25–40%",
      peak-label: "×1.7 defects",
    )
  }

  // Build a U-shaped curve:
  // baseline at 0% ≈ 1.0, dip to ~0.7 at 30%, rise to ~1.7 at 100%
  let xs = range(0, 101, step: 5)
  let curve = xs.map(x => {
    let xf = float(x)
    // piecewise quadratic: trough near 30, rising sharply after 40
    let y = if xf <= 40 {
      let t = (xf - 30) / 30
      0.72 + 0.28 * t * t
    } else {
      let t = (xf - 40) / 60
      0.72 + 0.98 * t * t + 0.15 * t
    }
    (xf, y)
  })

  cetz.canvas(length: 1mm, {
    import cetz.draw: *

    let W = 150.0
    let H = 64.0
    let pad-l = 20.0
    let pad-b = 16.0

    // axes box
    let ox = pad-l
    let oy = pad-b
    let right = ox + W - pad-l - 4
    let top = oy + H - pad-b - 4

    // Optimum band (25-40%) — DRAW FIRST so axes draw on top
    let band-x1 = ox + 0.25 * (right - ox)
    let band-x2 = ox + 0.40 * (right - ox)
    rect(
      (band-x1, oy),
      (band-x2, top),
      fill: rgb("#ECFDF5"),
      stroke: none,
    )

    // x-axis (drawn AFTER green band, so axis line is unbroken)
    line((ox, oy), (right, oy), stroke: 0.8pt + c-text-2)
    // y-axis
    line((ox, oy), (ox, top), stroke: 0.8pt + c-text-2)

    // x ticks & labels
    for (x, lab) in ((0, "0"), (25, "25"), (50, "50"), (75, "75"), (100, "100")) {
      let px = ox + (x / 100) * (right - ox)
      line((px, oy), (px, oy - 1.2), stroke: 0.6pt + c-text-2)
      content((px, oy - 3), anchor: "north",
        text(font: font-body, size: 8pt, fill: c-text-2, lab))
    }
    // x-axis title
    content(
      ((ox + right) / 2, oy - 10),
      anchor: "north",
      text(font: font-body, size: 8.5pt, fill: c-text-2, labels.x),
    )

    // y ticks
    let y-ticks = if lang == "ru" {
      ((0.5, "0,5"), (1.0, "1,0"), (1.5, "1,5"))
    } else {
      ((0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5"))
    }
    for (y, lab) in y-ticks {
      let py = oy + ((y - 0.4) / 1.4) * (top - oy)
      line((ox - 1.2, py), (ox, py), stroke: 0.6pt + c-text-2)
      content((ox - 2, py), anchor: "east",
        text(font: font-body, size: 8pt, fill: c-text-2, lab))
    }
    // y-axis title (rotated)
    content(
      (ox - 13, (oy + top) / 2),
      anchor: "center",
      angle: 90deg,
      text(font: font-body, size: 8.5pt, fill: c-text-2, labels.y),
    )

    // Dashed horizontal at y=1.0
    let y1-line = oy + ((1.0 - 0.4) / 1.4) * (top - oy)
    line((ox, y1-line), (right, y1-line), stroke: (paint: c-line, thickness: 0.5pt, dash: "dashed"))

    // Curve
    let to-canvas = ((xf, yf)) => {
      let px = ox + (xf / 100) * (right - ox)
      let py = oy + ((yf - 0.4) / 1.4) * (top - oy)
      (px, py)
    }
    let pts = curve.map(to-canvas)
    for i in range(0, pts.len() - 1) {
      line(pts.at(i), pts.at(i + 1), stroke: 1.8pt + c-accent)
    }

    // Optimum marker at x=32, y≈0.72 (on the curve)
    let opt-pt = to-canvas((32.0, 0.72))
    circle(opt-pt, radius: 1.6, fill: c-ok, stroke: 0.8pt + white)

    // Optimum label — positioned above+right of marker, no overlap with curve
    content(
      (opt-pt.at(0) + 6, opt-pt.at(1) - 7),
      anchor: "west",
      text(font: font-body, weight: 700, size: 9pt, fill: c-ok, labels.optimum),
    )

    // Peak marker at x=100
    let peak-pt = to-canvas((100.0, 1.7))
    circle(peak-pt, radius: 1.6, fill: c-warn, stroke: 0.8pt + white)
    // Peak label — pushed left and up, clearly outside the curve
    content(
      (peak-pt.at(0) - 4, peak-pt.at(1) + 4),
      anchor: "east",
      text(font: font-body, weight: 700, size: 9pt, fill: c-warn, labels.peak-label),
    )
  })
}

// ─────────── РИС-04: Infrastructure stack (top → bottom, reading order 1→6) ───────────
#let fig-04-stack(lang: "ru") = {
  let layers = if lang == "ru" {
    (
      ("1.", "LLM Gateway",         "единая точка доступа к моделям"),
      ("2.", "MCP / Tool protocol", "стандартный протокол инструментов"),
      ("3.", "Observability",       "мониторинг стоимости и качества"),
      ("4.", "Eval pipeline",       "автоматическое тестирование выходов AI"),
      ("5.", "Guardrails",          "защитные барьеры (PII, фактчек)"),
      ("6.", "AI-приложения",       "агенты · ассистенты · автоматизации"),
    )
  } else {
    (
      ("1.", "LLM Gateway",         "single point of access to models"),
      ("2.", "MCP / Tool protocol", "standard protocol for tools"),
      ("3.", "Observability",       "cost and quality monitoring"),
      ("4.", "Eval pipeline",       "automated testing of AI outputs"),
      ("5.", "Guardrails",          "protective barriers (PII, fact-check)"),
      ("6.", "AI applications",     "agents · assistants · automations"),
    )
  }

  cetz.canvas(length: 1mm, {
    import cetz.draw: *

    let W = 160.0   // box width
    let H = 12.0    // box height
    let gap = 1.5
    let N = layers.len()
    let total-h = N * H + (N - 1) * gap

    // Draw in reading order: layer 0 (LLM Gateway) at TOP, layer 5 (AI apps) at BOTTOM.
    // Visual row index: i=0 → top of stack.
    for (i, layer) in layers.enumerate() {
      let (num, title, sub) = layer
      // Flip y so that layer 0 is at top
      let row = N - 1 - i
      let y-bot = row * (H + gap)
      let y-top = y-bot + H
      let is-apps = i == N - 1  // AI applications — still the highlighted layer

      let bg = if is-apps { rgb("#DBEAFE") } else { rgb("#F9FAFB") }
      let border = if is-apps { rgb("#2563EB") } else { rgb("#CBD5E1") }
      let stroke-w = if is-apps { 1.2pt } else { 0.5pt }
      let title-color = if is-apps { rgb("#1E3A8A") } else { c-text }
      let title-weight = if is-apps { 700 } else { 600 }

      // box
      rect((0, y-bot), (W, y-top),
        fill: bg, stroke: stroke-w + border)

      // number (left)
      content((4, (y-bot + y-top) / 2), anchor: "west",
        text(font: font-body, weight: 700, size: 11pt, fill: title-color, num))

      // title
      content((12, (y-bot + y-top) / 2), anchor: "west",
        text(font: font-body, weight: title-weight, size: 11pt, fill: title-color, title))

      // subtitle (right side)
      content((W - 4, (y-bot + y-top) / 2), anchor: "east",
        text(font: font-body, weight: 400, size: 9.5pt,
          fill: if is-apps { rgb("#1E3A8A") } else { c-text-2 }, sub))

      // downward arrow connector between rows (points to next layer below)
      if i < N - 1 {
        let arrow-x = W / 2
        line((arrow-x, y-bot - 0.2), (arrow-x, y-bot - gap + 0.2),
          stroke: 0.7pt + rgb("#9CA3AF"),
          mark: (end: ">"))
      }
    }
  })
}

// ─────────── РИС-05: Hub-and-spoke organizational model ───────────
#let fig-05-hub-spoke(lang: "ru") = {
  let center-text = if lang == "ru" {
    ("Центральная", "AI-платформа", "4–8 человек", "инфраструктура · стандарты", "контроль стоимости")
  } else {
    ("Central AI", "Platform", "4–8 people", "infrastructure · standards", "cost control")
  }
  // 8 spokes — added Analytics and Marketing to cover all major functions
  let spokes = if lang == "ru" {
    ("Engineering", "Product", "Analytics", "Design", "Support", "Operations", "Sales", "Marketing")
  } else {
    ("Engineering", "Product", "Analytics", "Design", "Support", "Operations", "Sales", "Marketing")
  }
  let champion = if lang == "ru" { "AI Champion" } else { "AI Champion" }

  cetz.canvas(length: 1mm, {
    import cetz.draw: *

    let cx = 85.0
    let cy = 65.0
    let r-hub = 22.0
    let r-spoke-orbit = 58.0
    let spoke-w = 30.0
    let spoke-h = 13.0

    // 8 spokes, evenly spaced starting from top (90°) clockwise
    let angles = (
      90deg, 45deg, 0deg, -45deg, -90deg, -135deg, 180deg, 135deg,
    )

    // Draw connecting lines first (so they appear behind boxes)
    for (i, ang) in angles.enumerate() {
      let sx = cx + r-spoke-orbit * calc.cos(ang)
      let sy = cy + r-spoke-orbit * calc.sin(ang)
      let edge-x = cx + r-hub * calc.cos(ang)
      let edge-y = cy + r-hub * calc.sin(ang)
      let dx = sx - cx
      let dy = sy - cy
      let dist = calc.sqrt(dx * dx + dy * dy)
      let pull = 7.5
      let box-x = sx - (dx / dist) * pull
      let box-y = sy - (dy / dist) * pull
      line((edge-x, edge-y), (box-x, box-y),
        stroke: 1.3pt + c-accent)
    }

    // Hub circle
    circle((cx, cy), radius: r-hub,
      fill: rgb("#DBEAFE"),
      stroke: 1.2pt + c-accent)

    // Hub label — multi-line, manually positioned
    let line-h = 4.2
    let lines = center-text
    let n-lines = lines.len()
    let start-y = cy + (n-lines - 1) * line-h / 2
    for (i, ln) in lines.enumerate() {
      let y = start-y - i * line-h
      let weight = if i < 2 { 700 } else { 400 }
      let size = if i < 2 { 9.5pt } else { 8pt }
      let color = if i < 2 { rgb("#1E3A8A") } else { c-text-2 }
      content((cx, y), anchor: "center",
        text(font: font-body, weight: weight, size: size, fill: color, ln))
    }

    // Spoke boxes
    for (i, ang) in angles.enumerate() {
      let sx = cx + r-spoke-orbit * calc.cos(ang)
      let sy = cy + r-spoke-orbit * calc.sin(ang)
      rect(
        (sx - spoke-w / 2, sy - spoke-h / 2),
        (sx + spoke-w / 2, sy + spoke-h / 2),
        fill: rgb("#F9FAFB"),
        stroke: 0.6pt + rgb("#CBD5E1"),
      )
      content((sx, sy + 1.6), anchor: "center",
        text(font: font-body, weight: 600, size: 8.5pt, fill: c-text, spokes.at(i)))
      content((sx, sy - 2.4), anchor: "center",
        text(font: font-body, weight: 400, size: 7pt, fill: c-text-3, champion))
    }
  })
}

// ─────────── РИС-06: Maturity spectrum ladder ───────────
#let fig-06-maturity(lang: "ru") = {
  let steps = if lang == "ru" {
    (
      (label: "0", title: "Без AI", companies: "—"),
      (label: "1", title: "Эксперименты", companies: "95% компаний"),
      (label: "2", title: "Лицензии без\nинфраструктуры", companies: "Большинство крупных"),
      (label: "3", title: "Инфраструктура +\nчастичная перестройка", companies: "Shopify · Uber · OLX · Google"),
      (label: "4", title: "AI-native", companies: "Ramp · Stripe · Meta"),
    )
  } else {
    (
      (label: "0", title: "No AI", companies: "—"),
      (label: "1", title: "Experiments", companies: "95% of companies"),
      (label: "2", title: "Licenses without\ninfrastructure", companies: "Most large enterprises"),
      (label: "3", title: "Infrastructure +\npartial redesign", companies: "Shopify · Uber · OLX · Google"),
      (label: "4", title: "AI-native", companies: "Ramp · Stripe · Meta"),
    )
  }

  cetz.canvas(length: 1mm, {
    import cetz.draw: *

    let W = 170.0
    let N = steps.len()
    let step-w = W / N
    let base-h = 8.0
    let rise = 5.0

    // steps
    for (i, s) in steps.enumerate() {
      let x1 = i * step-w
      let x2 = (i + 1) * step-w
      let y1 = 0.0
      let y2 = base-h + i * rise

      let step-color = if i == N - 1 {
        rgb("#D1FAE5")  // emerald-100 — AI-native highlight
      } else if i == N - 2 {
        rgb("#DBEAFE")  // blue-100
      } else {
        rgb("#F3F4F6")  // gray-100
      }
      let border-color = if i == N - 1 { c-ok } else { c-line }

      rect(
        (x1, y1),
        (x2, y2),
        fill: step-color,
        stroke: 0.6pt + border-color,
      )

      // level number on top (with more padding from title)
      content(
        ((x1 + x2) / 2, y2 - 4.5),
        anchor: "center",
        text(font: font-body, weight: 700, size: 14pt, fill: c-text, s.label),
      )

      // title below number, inside step (more space from number)
      content(
        ((x1 + x2) / 2, y2 - 12),
        anchor: "center",
        box(width: (step-w - 3) * 1mm, align(center,
          text(font: font-body, weight: 500, size: 8pt, fill: c-text-2, s.title))),
      )

      // companies under step (with more padding)
      content(
        ((x1 + x2) / 2, -2),
        anchor: "north",
        box(width: (step-w - 3) * 1mm, align(center,
          text(font: font-body, size: 7.5pt, fill: c-text-3, s.companies))),
      )
    }
  })
}
