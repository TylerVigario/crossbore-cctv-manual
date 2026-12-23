// Cross Bore CCTV Operator Manual - Digital Version
// Compiles to: _DIGITAL.pdf
// Includes cover page, styled links, chapters on next page

#import "lib/templates/styles.typ": manual, toc-section

// Version - can be overridden via CLI: --input version="260118"
#let version = sys.inputs.at("version", default: "DEV")
#let title = "Cross Bore CCTV Operator Manual"

// PDF metadata for digital distribution
#set document(
  title: title,
  author: "Tyler Vigario",
  keywords: ("CCTV", "cross bore", "sewer inspection", "training manual", "operator guide"),
  date: datetime.today(),
)

// Cover page
#include "cover.typ"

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
  print-mode: false,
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
