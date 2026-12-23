// Shared variables for manual content

// Image directory path - use with: image(img_dir + "file.jpg", width: 4in)
#let img_dir = "/manual/images/"

#let photo-needed = block(width: 100%, height: 1.4in,
  stroke: (paint: rgb("#595959"), dash: "dashed", thickness: 0.7pt), radius: 2pt)[
  #align(center + horizon)[#text(size: 9pt, fill: rgb("#595959"), style: "italic")[PHOTO NEEDED]]
]

// Placeholder that holds the position of removed branding, so an adapter sees
// where their own mark belongs instead of an unexplained gap.
#let slot(width, height, label, color: rgb("#595959")) = block(
  width: width, height: height,
  stroke: (paint: color, dash: "dashed", thickness: 0.7pt), radius: 2pt)[
  #align(center + horizon)[
    #text(size: 7.5pt, fill: color, style: "italic", tracking: 0.1em)[#label]
  ]
]
