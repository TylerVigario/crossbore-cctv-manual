// Cross Bore CCTV Operator Manual - Refined Template
// Improvements over current: better visual hierarchy, improved callouts,
// enhanced readability, warning/caution boxes for safety content
//
// This file contains ONLY styling: page setup, show/set rules, template wrappers
// For utility functions (checkbox, warning, etc.), see ../functions.typ

// Colors - refined palette
#let primary-blue = rgb("#1F4E79")
#let secondary-blue = rgb("#2E75B6")
#let text-dark = rgb("#333333")
#let text-muted = rgb("#666666")
#let border-light = rgb("#D0D0D0")
#let bg-light = rgb("#F5F5F5")

// Safety colors
#let warning-red = rgb("#C00000")
#let caution-yellow = rgb("#ED7D31")
#let info-blue = rgb("#5B9BD5")

// State for tracking current chapter title
#let chapter-title = state("chapter-title", none)

// Main manual template
#let manual(
  title: "Cross Bore CCTV Operator Manual",
  version: "DEV",
  print-mode: false,
  body,
) = {
  set page(
    paper: "us-letter",
    margin: (top: 0.9in, bottom: 0.9in, left: 1in, right: 1in),
    header: context {
      set text(size: 9pt, fill: text-muted)
      stack(dir: ltr,
        [#title],
        h(1fr),
        text(weight: "medium")[#chapter-title.get()],
      )
      v(0.25em)
      line(length: 100%, stroke: 0.75pt + border-light)
    },
    footer: context {
      line(length: 100%, stroke: 0.75pt + border-light)
      v(0.25em)
      set text(size: 9pt, fill: text-muted)
      stack(dir: ltr,
        [Rev. #version],
        h(1fr),
        [#counter(page).display("1")],
      )
    },
    background: {
      // Watermark slot. A branded build placed a 4.5in logo here, with this rect
      // washing it back so body text stayed legible:
      //   place(center + horizon, image("../../images/<logo>.png", width: 4.5in))
      //   place(center + horizon, rect(width: 4.5in, height: 4.5in, fill: white.transparentize(4%)))
      // Left empty deliberately — a visible placeholder on every page would
      // print, and the wash rect alone does nothing without a logo behind it.
      none
    },
  )

  // Typography - slightly larger line height for readability
  set text(font: "Calibri", size: 11pt, fill: text-dark)
  set par(leading: 0.7em, justify: true)

  // List styling with better spacing
  set enum(indent: 0.3in, body-indent: 0.15in, spacing: 0.6em)
  set list(indent: 0.3in, body-indent: 0.15in, spacing: 0.6em, marker: [•])

  set heading(numbering: "1.")

  // H1 - Chapter titles with decorative underline
  show heading.where(level: 1): it => {
    chapter-title.update(it.body)
    if print-mode { pagebreak(to: "odd") } else { pagebreak(weak: true) }

    set text(font: "Franklin Gothic", fill: primary-blue, size: 20pt, weight: "bold")
    v(0.3em)
    stack(dir: ltr,
      if it.numbering != none { counter(heading).display(it.numbering) + h(0.3em) },
      it.body,
    )
    v(0.2em)
    line(length: 2in, stroke: 2pt + primary-blue)
    v(0.6em)
  }

  // H2 - Section headers
  show heading.where(level: 2): it => {
    set text(font: "Franklin Gothic", fill: primary-blue, size: 14pt, weight: "bold")
    v(0.6em)
    stack(dir: ltr,
      if it.numbering != none { counter(heading).display(it.numbering) + h(0.2em) },
      it.body,
    )
    v(0.35em)
  }

  // H3 - Subsections
  show heading.where(level: 3): it => {
    set text(font: "Franklin Gothic", fill: text-dark, size: 12pt, weight: "bold")
    v(0.4em)
    stack(dir: ltr,
      if it.numbering != none {
        text(fill: text-muted)[#counter(heading).display(it.numbering)]
        h(0.2em)
      },
      it.body,
    )
    v(0.25em)
  }

  // Links
  if print-mode {
    show link: it => it
  } else {
    show link: it => {
      set text(fill: secondary-blue)
      underline(stroke: 0.5pt + secondary-blue, offset: 2pt, it)
    }
  }

  // Tables - cleaner design with subtle header, repeating headers on page breaks
  set table(
    stroke: (x, y) => (
      top: if y == 0 { 1pt + border-light } else { 0.5pt + border-light },
      bottom: 0.5pt + border-light,
      left: none,
      right: none,
    ),
    inset: (x: 10pt, y: 8pt),
    fill: (_, y) => if y == 0 { rgb("#F0F0F0") } else if calc.odd(y) { rgb("#FAFAFA") } else { white },
  )
  show table.cell.where(y: 0): set text(weight: "bold")
  // When tables use table.header(), headers repeat on page breaks
  set table.header(repeat: true)

  // Block quotes - refined callout style
  show quote: it => {
    block(
      width: 100%,
      fill: rgb("#F8F9FA"),
      inset: (left: 15pt, right: 12pt, top: 10pt, bottom: 10pt),
      stroke: (left: 4pt + info-blue),
      radius: (right: 3pt),
    )[
      #set text(size: 10.5pt)
      #it.body
    ]
  }

  body
}

// TOC section
#let toc-section(title: "Cross Bore CCTV Operator Manual", version: "DEV", body) = {
  set page(
    paper: "us-letter",
    margin: (top: 0.9in, bottom: 0.9in, left: 1in, right: 1in),
    header: context {
      set text(size: 9pt, fill: text-muted)
      [#title]
      h(1fr)
      text(weight: "medium")[Table of Contents]
      v(0.25em)
      line(length: 100%, stroke: 0.75pt + border-light)
    },
    footer: context {
      line(length: 100%, stroke: 0.75pt + border-light)
      v(0.25em)
      set text(size: 9pt, fill: text-muted)
      [Rev. #version]
      h(1fr)
      [#counter(page).display("i")]
    },
    background: {
      // Watermark slot. A branded build placed a 4.5in logo here, with this rect
      // washing it back so body text stayed legible:
      //   place(center + horizon, image("../../images/<logo>.png", width: 4.5in))
      //   place(center + horizon, rect(width: 4.5in, height: 4.5in, fill: white.transparentize(4%)))
      // Left empty deliberately — a visible placeholder on every page would
      // print, and the wash rect alone does nothing without a logo behind it.
      none
    },
  )
  counter(page).update(1)
  set text(font: "Calibri", size: 11pt)
  body
}
