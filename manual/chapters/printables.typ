// Printable Quick Reference Sheets
// Content for truck use (laminate these)
// Imported by manual/printables.typ entry point

#import "../lib/functions.typ": checkbox

// ====================
// CHECKLISTS
// ====================

#align(center)[
  #text(size: 16pt, weight: "bold")[Daily Checklists]
]

#v(0.5em)

#columns(2, gutter: 0.3in)[

== Morning

*Vehicle*

- #checkbox() Walk around - damage, flat tires, leaks
- #checkbox() Fluid levels (oil, coolant, washer)
- #checkbox() Fuel level (minimum 1/4 tank)
- #checkbox() Lights working
- #checkbox() Mirrors adjusted
- #checkbox() Backup camera/sensors working
- #checkbox() Cargo secured

*Equipment*

- #checkbox() Gas meter bump tested
- #checkbox() Camera system tested
- #checkbox() Push bucket stocked
- #checkbox() Traffic control counted
- #checkbox() All required equipment present

*Job Prep*

- #checkbox() Job request reviewed
- #checkbox() Map/schematics ready

#colbreak()

== Per Inspection

*Video*

- #checkbox() Recording started/stopped properly
- #checkbox() Header visible and correct
- #checkbox() Observations coded at footage

*Documentation*

- #checkbox() Log entry complete with result
- #checkbox() Map updated
- #checkbox() C/A attempts logged (if applicable)
- #checkbox() Incomplete work documented

== End of Day

*Site*

- #checkbox() All manholes covered
- #checkbox() Traffic control retrieved
- #checkbox() Site clean

*Vehicle & Equipment*

- #checkbox() Generator shut down
- #checkbox() Equipment secured and cleaned
- #checkbox() Batteries charging

*Documentation*

- #checkbox() Header on every log sheet
- #checkbox() Scan uploaded and emailed
- #checkbox() Video files backed up to USB

]

#pagebreak()

// ====================
// ABBREVIATIONS
// ====================

#align(center)[
  #text(size: 16pt, weight: "bold")[Abbreviations]
]

#v(0.5em)

#columns(2, gutter: 0.3in)[

#table(
  columns: (auto, 1fr),
  table.header([*Abbrev.*], [*Meaning*]),
  [ABN], [Abandoned],
  [B], [Branch],
  [C/A], [Customer Access],
  [CAP], [Capped],
  [CB], [Catch Basin],
  [CO], [Cleanout],
  [EWZ], [End of Work Zone],
  [F], [Foundation],
  [HDD], [Horizontal Directional Drilling],
  [JHA/JSA], [Job Hazard/Safety Analysis],
  [L], [Lateral (L1, L2, etc.)],
  [M], [Mainline connection],
  [MH], [Manhole],
  [ML], [Mainline],
)

#colbreak()

#table(
  columns: (auto, 1fr),
  table.header([*Abbrev.*], [*Meaning*]),
  [N/R], [Not Required],
  [OL], [Overlap],
  [PL], [Property Line],
  [PM], [Project Manager],
  [QA], [Quality Assurance],
  [SDMH], [Storm Drain Manhole],
  [Septic], [Septic tank],
  [SSMH], [Sanitary Sewer Manhole],
  [SWR], [Sewer],
  [TCP], [Traffic Control Plan],
  [VCP], [Vitrified Clay Pipe],
)

#v(1em)

== Result Codes

- ✓ = Successful
- ? = Questionable (PM review)
- ✗ = Unsuccessful (notes required)

]

#pagebreak()

// ====================
// MAP REFERENCE
// ====================

#align(center)[
  #text(size: 16pt, weight: "bold")[Map Colors & Symbols]
]

#v(0.5em)

#columns(2, gutter: 0.3in)[

== Colors

- *Green* = Sewer
- *Blue* = Storm
- *Black* = Either/General
- *Red* = Unsuccessful section

== Line Types

- *Solid* = Inspected
- *Dotted* = Located only

#colbreak()

== Symbols

- ● (solid circle) = Cleanout
- ○ (hollow circle) = Manhole
- ▢ (square) = Catch Basin
- △ (triangle) = P-Trap
- ✗ = Obstruction

== Surface Mark Symbols

- ↔ = Traverse (label SS/SD/SL)
- • = Dot (no label)
- T = Tap or branch
- X = Unpassable obstruction
- ○ = Buried cleanout/manhole

]

#v(1em)

#line(length: 100%, stroke: 0.5pt)

#v(0.5em)

== Common Failure Reasons

#table(
  columns: (auto, 1fr),
  table.header([*Notation*], [*Meaning*]),
  [Roots], [Root intrusion blocking passage],
  [Debris], [Material blocking pipe],
  [Offset], [Pipe misalignment preventing passage],
  [Protruding tap], [Tap connection blocking mainline],
  [Angle too great], [Sharp bend camera cannot navigate],
  [Collapsed], [Pipe structure failure],
  [Requires push], [Crawler cannot pass, push camera needed],
)

#pagebreak()

// ====================
// ACCESS POINTS
// ====================

#align(center)[
  #text(size: 16pt, weight: "bold")[Access Point Types]
]

#v(0.5em)

#table(
  columns: (auto, auto, 1fr),
  table.header([*Abbrev.*], [*Type*], [*Description*]),
  [MH], [Manhole], [Standard sewer access, typically in street],
  [SDMH], [Storm Drain MH], [Access to storm drain system],
  [CB], [Catch Basin], [Surface drainage inlet],
  [CO], [Cleanout], [Property-level access point],
  [F], [Foundation], [Point where pipe enters building],
  [PL], [Property Line], [Back of sidewalk (front), fences (sides/back)],
  [M], [Mainline], [Point where lateral connects to main],
  [OL], [Overlap], [Where another inspection stopped],
  [B], [Branch], [Connection point within a lateral],
  [CAP], [Capped], [Visually confirmed pipe termination],
  [EWZ], [End of Work Zone], [Scope boundary (mainlines only)],
)

#v(1em)

== Naming Conventions

*Mainline Access Points:* Type + Asset ID (e.g., MH 931, SDMH 205)

*Laterals:* Address + Lateral ID (e.g., 100 Drury Ln L1)

*Branches:* Lateral + Branch ID (e.g., 100 Drury Ln L1 B1)

#v(1em)

== Common Lateral Segments

- M-F = Mainline to Foundation (full lateral)
- M-PL = Mainline to Property Line
- CO 1-M = Cleanout 1 to Mainline
- F-B3 = Foundation to Branch 3

#pagebreak()

// ====================
// TRUCK INVENTORY
// ====================

#align(center)[
  #text(size: 16pt, weight: "bold")[Truck Inventory Checklist]
]

#v(0.5em)

#columns(2, gutter: 0.3in)[

== Inspection Equipment

- #checkbox() Launcher crawler
- #checkbox() Mini crawler
- #checkbox() Large push reel
- #checkbox() Mini push reel
- #checkbox() Push bucket (stocked)
- #checkbox() Locator

== Traffic Control

- #checkbox() Cones (20+)
- #checkbox() Road Work Ahead signs (4)
- #checkbox() Portable sign stands (4)
- #checkbox() Barricades (2)
- #checkbox() Keep Right signs (2)
- #checkbox() Right Only sign (1)
- #checkbox() Left Only sign (1)

== Safety Equipment

- #checkbox() Gas meter with sampling hose
- #checkbox() Gas recharge tank (full setup)
- #checkbox() Spare gas recharge tank
- #checkbox() Manhole safety gate
- #checkbox() Disposable gloves (box)

#colbreak()

== Tools

- #checkbox() Walkie-talkies (2)
- #checkbox() 3" pipe with 45° street elbow
- #checkbox() Garden hose (3/4", 50')
- #checkbox() Walk-wheel (measuring wheel)
- #checkbox() Manhole pick
- #checkbox() Sledgehammer
- #checkbox() Mini-sledgehammer
- #checkbox() Hand-guarded chisel
- #checkbox() Socket set (metric)
- #checkbox() Socket set (American)
- #checkbox() Bit driver set
- #checkbox() Test plugs 4" (4)
- #checkbox() Test plugs 3" (3)

#v(1em)

#line(length: 100%, stroke: 0.5pt)

#v(0.5em)

*Checked by:* #box(width: 1.5in, stroke: (bottom: 0.5pt))

*Date:* #box(width: 1in, stroke: (bottom: 0.5pt))

]
