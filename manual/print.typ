// Cross Bore CCTV Operator Manual - Print Version
// Compiles to: _PRINT.pdf
// No cover (printed separately), plain links, chapters on odd pages

#import "lib/templates/styles.typ": manual, toc-section

// Version - can be overridden via CLI: --input version="2601-01"
#let version = sys.inputs.at("version", default: "DEV")
#let title = "Cross Bore CCTV Operator Manual"

// No cover - printed separately on different stock

// Table of Contents with roman numeral page numbers
#show: toc-section.with(title: title, version: version)
#outline(
  title: [Table of Contents],
  indent: auto,
  depth: 3,
)

// Main content with chapter headers/footers
// Reset page counter to 1 for chapter content
#counter(page).update(1)

#show: manual.with(
  title: title,
  version: version,
  print-mode: true,
)

// Chapters
#include "chapters/01_introduction.typ"
#include "chapters/02_safety.typ"
#include "chapters/03_job_requests.typ"
#include "chapters/04_vehicle.typ"
#include "chapters/05_jobsite_management.typ"
#include "chapters/06_traffic_control.typ"
#include "chapters/07_documentation.typ"
#include "chapters/08_locating.typ"
#include "chapters/09_aries_crawlers.typ"
#include "chapters/10_ibak_crawlers.typ"
#include "chapters/11_crawler_procedures.typ"
#include "chapters/12_push_equipment.typ"
#include "chapters/13_push_procedures.typ"
#include "chapters/14_glossary.typ"
#include "chapters/15_training_acknowledgment.typ"
