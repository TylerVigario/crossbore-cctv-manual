// Cross Bore CCTV Operator Manual - Template
// This file contains ONLY styling: page setup, show/set rules, template wrappers
// For utility functions (checkbox, warning, etc.), see ../functions.typ

// Industry-standard color scheme
#let header-color = rgb("#1F4E79")
#let accent-color = rgb("#0066CC")
#let text-color = rgb("#1A1A1A")
#let muted-color = rgb("#595959")
#let notice-blue = rgb("#0072CE")

#let chapter-title = state("chapter-title", none)

#let manual(
  title: "Cross Bore CCTV Operator Manual",
  version: "DEV",
  print-mode: false,
  body,
) = {
  // Gutter margin for bound print copies (inside edge needs more space)
  let print-margin = (top: 1in, bottom: 0.85in, inside: 1.15in, outside: 0.9in)
  let digital-margin = (top: 1in, bottom: 0.85in, left: 0.9in, right: 0.9in)

  set page(
    paper: "us-letter",
    margin: if print-mode { print-margin } else { digital-margin },
    // Industry standard: minimal headers, document ID prominent
    header: context {
      set text(size: 8pt, fill: muted-color)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left, center, right),
        [v#version],
        text(weight: "medium")[#chapter-title.get()],
        [],
      )
      v(0.2em)
      line(length: 100%, stroke: 1pt + header-color)
    },
    footer: context {
      line(length: 100%, stroke: 0.5pt + rgb("#CCCCCC"))
      v(0.2em)
      set text(size: 8pt, fill: muted-color)
      grid(
        columns: (1fr, auto),
        align: (left, right),
        [John 3:16],
        [Page #counter(page).display("1 of 1", both: true)],
      )
    },
    background: {
      // Watermark slot. A branded build placed a 5in logo here, with this rect
      // washing it back so body text stayed legible:
      //   place(center + horizon, image("../../images/<logo>.png", width: 5in))
      //   place(center + horizon, rect(width: 5in, height: 5in, fill: white.transparentize(3%)))
      // Left empty deliberately — a visible placeholder on every page would
      // print, and the wash rect alone does nothing without a logo behind it.
      none
    },
  )

  // Typography - optimized for field use (larger base size)
  set text(font: "Arial", size: 11pt, fill: text-color)
  set par(leading: 0.65em, justify: false)  // Ragged right for field reading

  // Lists - clear hierarchy for procedures
  set enum(
    indent: 0.35in,
    body-indent: 0.1in,
    spacing: 0.5em,
    numbering: "1.a.i.",  // Industry standard nested numbering
  )
  set list(indent: 0.35in, body-indent: 0.1in, spacing: 0.5em, marker: [▸])

  set heading(numbering: "1.")

  // H1 - Chapter with prominent visual break
  show heading.where(level: 1): it => {
    chapter-title.update(it.body)
    if print-mode { pagebreak(to: "odd") } else { pagebreak(weak: true) }

    // Full-width header bar (industry standard for chapters)
    block(
      width: 100%,
      fill: header-color,
      inset: (x: 15pt, y: 12pt),
      radius: 0pt,
    )[
      #set text(font: "Arial", fill: white, size: 16pt, weight: "bold")
      #if it.numbering != none {
        [SECTION #counter(heading).display("1") — ]
      }
      #upper(it.body)
    ]
    v(0.5em)
  }

  // H2 - Major procedure sections
  show heading.where(level: 2): it => {
    v(0.5em)
    set text(font: "Arial", fill: header-color, size: 13pt, weight: "bold")
    if it.numbering != none {
      counter(heading).display(it.numbering)
      h(0.3em)
    }
    it.body
    v(0.4em)
  }

  // H3 - Sub-procedures
  show heading.where(level: 3): it => {
    v(0.35em)
    set text(font: "Arial", fill: text-color, size: 11pt, weight: "bold")
    if it.numbering != none {
      text(fill: muted-color)[#counter(heading).display(it.numbering)]
      h(0.25em)
    }
    it.body
    v(0.2em)
  }

  // Links - subtle in print, visible in digital
  // Note: @references are already clickable; styling them requires show-set on ref which
  // doesn't support fill. Links (URLs) can be styled.
  if not print-mode {
    show link: it => text(fill: accent-color, it)
  }

  // Tables - industry standard (bold borders, clear headers, repeating headers on page breaks)
  set table(
    stroke: 1pt + rgb("#333333"),
    inset: 8pt,
    fill: (_, y) => if y == 0 { header-color } else { white },
  )
  show table.cell.where(y: 0): set text(weight: "bold", fill: white, size: 10pt)
  // When tables use table.header(), headers repeat on page breaks
  set table.header(repeat: true)

  // Blockquotes as procedure notes
  show quote: it => {
    block(
      width: 100%,
      fill: rgb("#F0F0F0"),
      inset: 10pt,
      stroke: (left: 3pt + notice-blue, rest: 0.5pt + rgb("#CCCCCC")),
      it.body,
    )
  }

  body
}

// TOC section with roman numeral page numbers
#let toc-section(title: "Cross Bore CCTV Operator Manual", version: "DEV", body) = {
  set page(
    paper: "us-letter",
    margin: (top: 1in, bottom: 0.85in, left: 0.9in, right: 0.9in),
    header: context {
      set text(size: 8pt, fill: muted-color)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left, center, right),
        [v#version],
        text(weight: "medium")[Table of Contents],
        [],
      )
      v(0.2em)
      line(length: 100%, stroke: 1pt + header-color)
    },
    footer: context {
      line(length: 100%, stroke: 0.5pt + rgb("#CCCCCC"))
      v(0.2em)
      set text(size: 8pt, fill: muted-color)
      grid(
        columns: (1fr, auto),
        align: (left, right),
        [John 3:16],
        [Page #counter(page).display("i")],
      )
    },
    background: {
      // Watermark slot. A branded build placed a 5in logo here, with this rect
      // washing it back so body text stayed legible:
      //   place(center + horizon, image("../../images/<logo>.png", width: 5in))
      //   place(center + horizon, rect(width: 5in, height: 5in, fill: white.transparentize(3%)))
      // Left empty deliberately — a visible placeholder on every page would
      // print, and the wash rect alone does nothing without a logo behind it.
      none
    },
  )
  counter(page).update(1)
  set text(font: "Arial", size: 11pt)
  body
}
