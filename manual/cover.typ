// Cross Bore CCTV Operator Manual - Cover Page
// Compiles to: _COVER.pdf

#let version = sys.inputs.at("version", default: "DEV")
#let heading-blue = rgb("#1F4E79")
#import "lib/variables.typ": slot

#set page(
  paper: "us-letter",
  margin: 0pt,
  header: none,
  footer: none,
)

// Top color band
#place(top + left, rect(width: 100%, height: 2.5in, fill: heading-blue))

// Logo slot, in the band
#place(top + center, dy: 0.75in, slot(1.8in, 0.8in, "LOGO", color: white.darken(12%)))

// Organisation name slot, just below the band
#place(top + center, dy: 2.68in, slot(3.2in, 0.28in, "ORGANISATION NAME", color: heading-blue.lighten(35%)))

// Main title area
#place(center + horizon, dy: 0.5in)[
  #set text(font: "Franklin Gothic", fill: heading-blue)
  #align(center)[
    #text(size: 42pt, weight: "bold")[Cross Bore CCTV]
    #v(-0.1in)
    #text(size: 42pt, weight: "bold")[Operator Manual]
  ]
]

// Bottom section with version
#place(bottom + center, dy: -1.5in)[
  #set text(font: "Franklin Gothic", fill: heading-blue)
  #align(center)[
    #text(size: 12pt)[Version #version]
    #v(0.2in)
    #text(size: 10pt, fill: rgb("#666666"))[Operator Training Manual]
  ]
]

// Accent line
#place(bottom + left, dy: -0.8in, dx: 1in,
  line(length: 6.5in, stroke: 2pt + heading-blue)
)
