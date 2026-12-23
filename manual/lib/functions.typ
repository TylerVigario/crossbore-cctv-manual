// Utility functions for manual content
// Chapters import these directly

// Colors
#let text-muted = rgb("#666666")
#let border-light = rgb("#D0D0D0")
#let primary-blue = rgb("#1F4E79")
#let info-blue = rgb("#5B9BD5")
#let muted-color = rgb("#595959")

// ANSI safety colors (Z535.1 standard)
#let danger-red = rgb("#C8102E")
#let warning-orange = rgb("#FF8200")
#let caution-yellow = rgb("#FFD100")
#let notice-blue = rgb("#0072CE")
#let safety-green = rgb("#007B5F")

// Checkbox for checklists
#let checkbox(checked: false) = {
  box(
    width: 0.85em, height: 0.85em,
    stroke: 1pt + text-muted,
    radius: 2pt,
    baseline: 0.15em,
  )[
    #if checked {
      align(center + horizon)[#text(size: 0.65em, fill: primary-blue, weight: "bold")[✓]]
    }
  ]
}

// Photo placeholder
#let photo(description) = {
  block(
    width: 100%,
    fill: rgb("#F5F5F5"),
    inset: 25pt,
    stroke: 1.5pt + border-light,
    radius: 6pt,
  )[
    #set text(fill: text-muted, style: "italic", size: 10pt)
    #align(center)[#description]
  ]
}

// Tip box - informational callout (lighter style)
#let tip(title: "Tip", body) = {
  block(
    width: 100%,
    fill: rgb("#F0F7FF"),
    inset: 12pt,
    stroke: (left: 4pt + info-blue),
    radius: (right: 3pt),
  )[
    #text(fill: info-blue, weight: "bold", size: 10pt)[#upper(title): ]
    #text(fill: rgb("#1A4A7A"))[#body]
  ]
}

// Policy - links to company policy docs
#let policy(description) = {
  block(
    width: 100%,
    inset: 10pt,
    stroke: 1pt + muted-color,
    fill: rgb("#FFFFF0"),
  )[
    #text(fill: muted-color, weight: "bold", size: 9pt)[📋 POLICY REFERENCE: ]
    #text(size: 10pt)[#description]
  ]
}

// ANSI-compliant safety callouts

// DANGER - Immediate hazard WILL cause death/serious injury
#let danger(body) = {
  block(
    width: 100%,
    fill: white,
    stroke: 2pt + danger-red,
  )[
    #block(width: 100%, fill: danger-red, inset: 6pt, below: 0pt)[
      #text(fill: white, weight: "bold", size: 11pt)[⛔ DANGER]
    ]
    #block(inset: 10pt, above: 0pt)[#body]
  ]
}

// WARNING - Hazard COULD cause death/serious injury
#let warning(title: "Warning", body) = {
  block(
    width: 100%,
    fill: white,
    stroke: 2pt + warning-orange,
  )[
    #block(width: 100%, fill: warning-orange, inset: 6pt, below: 0pt)[
      #text(fill: white, weight: "bold", size: 11pt)[⚠️ #upper(title)]
    ]
    #block(inset: 10pt, above: 0pt)[#body]
  ]
}

// CAUTION - Hazard COULD cause minor/moderate injury
#let caution(title: "Caution", body) = {
  block(
    width: 100%,
    fill: white,
    stroke: 2pt + rgb("#C5A000"),
  )[
    #block(width: 100%, fill: caution-yellow, inset: 6pt, below: 0pt)[
      #text(fill: black, weight: "bold", size: 11pt)[⚡ #upper(title)]
    ]
    #block(inset: 10pt, above: 0pt)[#body]
  ]
}

// NOTICE - Important info, not safety-related
#let notice(body) = {
  block(
    width: 100%,
    fill: white,
    stroke: 2pt + notice-blue,
  )[
    #block(width: 100%, fill: notice-blue, inset: 6pt, below: 0pt)[
      #text(fill: white, weight: "bold", size: 11pt)[ℹ️ NOTICE]
    ]
    #block(inset: 10pt, above: 0pt)[#body]
  ]
}

// Procedure step with checkbox (for field checklists)
#let step(body) = {
  grid(
    columns: (auto, 1fr),
    column-gutter: 8pt,
    checkbox(),
    body,
  )
}
