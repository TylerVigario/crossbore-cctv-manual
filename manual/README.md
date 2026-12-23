# Manual Content Guide

This folder contains all editable content for the Cross Bore CCTV Operator Manual.

## Entry Points

| File           | Output           | Description                                      |
|----------------|------------------|--------------------------------------------------|
| `digital.typ`  | `_DIGITAL.pdf`   | Includes cover, styled links, for on-screen use  |
| `print.typ`    | `_PRINT.pdf`     | No cover, chapters on odd pages for dual-side    |
| `cover.typ`    | `_COVER.pdf`     | Standalone cover for separate print stock        |

## Templates

Templates live in `lib/templates/`:

| File           | Description                                      |
|----------------|--------------------------------------------------|
| `styles.typ`   | Default template - industry SOP style            |
| `original.typ` | Original template - clean, modern styling        |

To switch templates, change the import in `digital.typ` and `print.typ`.

## Chapters

Chapters are numbered Typst files in `chapters/` that get combined into the final document.

### Foundation (1-2)

- `01_introduction.typ` - Introduction, cross bore basics, roles, expectations
- `02_safety.typ` - Safety, PPE, gas detection, confined space

### Planning & Site Preparation (3-7)

- `03_job_requests.typ` - Job Requests & Cross Bore Identification
- `04_vehicle.typ` - Vehicle Operations & Maintenance
- `05_jobsite_management.typ` - Site assessment, customer interaction, access
- `06_traffic_control.typ` - Traffic Control (CA MUTCD)
- `07_documentation.typ` - Daily log, mapping, submission

### Equipment & Procedures (8-13)

- `08_locating.typ` - Locating & Surface Marking (foundation skill)
- `09_aries_crawlers.typ` - Aries LETS & Pathfinder
- `10_ibak_crawlers.typ` - IBAK T76/LISY & T66
- `11_crawler_procedures.typ` - Universal crawler procedures
- `12_push_equipment.typ` - Push reels, camera heads, vCam-6
- `13_push_procedures.typ` - Lateral inspection procedures

### Wrap-Up (14-15)

- `14_training_acknowledgment.typ` - Key takeaways, signature page
- `15_appendices.typ` - Pipe materials, abbreviations, checklists

To add a new chapter:

1. Create `chapters/XX_name.typ`
2. Add `#include "chapters/XX_name.typ"` to both `digital.typ` and `print.typ`

## Writing Conventions

### Headings

Use `=` for headings. Numbering is automatic.

```typst
= Chapter Title        // H1 - starts new page
== Section             // H2
=== Subsection         // H3
```

### Text Styles

```typst
*bold text*
_italic text_
```

### Lists

```typst
- Bullet item          // Unordered
- Another item

+ First step           // Ordered (auto-numbered)
+ Second step
+ Third step
```

### Checklists

```typst
#checkbox() Item to check off
#checkbox() Another item
```

### Placeholders

Use these for content to be added later:

```typst
#photo[Description of image needed]
#policy[Reference to company policy]
```

### Links

```typst
#link("https://example.com")[Link text]
```

Or paste a URL directly - it becomes clickable automatically.

### Callout Boxes

Use blockquotes for important notes:

```typst
> *Note:* Important information goes here.
```

## Images

Place images in `images/` and reference them:

```typst
#image("images/filename.png", width: 50%)
```

Adjust width as needed (`80%`, `4in`, `100%`).
