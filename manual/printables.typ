// Cross Bore CCTV Operator Manual - Printable Quick Reference
// Compiles to: _PRINTABLES.pdf
// Entry point only - content lives in chapters/printables.typ

// Minimal page setup for printables - no watermark, simple header
#set page(
  paper: "us-letter",
  margin: (top: 0.75in, bottom: 0.75in, left: 0.75in, right: 0.75in),
  header: context {
    set text(size: 9pt, fill: rgb("#666666"))
    [Quick Reference]
    h(1fr)
    [Page #counter(page).display("1 of 1", both: true)]
  },
  footer: none,
)

#set text(font: "Arial", size: 10pt)
#set par(leading: 0.5em, justify: false)

// Compact list spacing for checklists
#set list(indent: 0.2in, body-indent: 0.1in, spacing: 0.4em, marker: [])
#set enum(indent: 0.2in, body-indent: 0.1in, spacing: 0.4em)

// Tables - clean, no frills
#set table(
  stroke: 0.5pt + rgb("#333333"),
  inset: 6pt,
)
#show table.cell.where(y: 0): set text(weight: "bold", size: 9pt)
#set table.header(repeat: true)

// Content
#include "chapters/printables.typ"
