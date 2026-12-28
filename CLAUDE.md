# Cross Bore CCTV Operator Manual

Operator training manual for sewer CCTV cross bore inspection. Built with Typst.

## Build

Typst is downloaded automatically on first run.

```bash
python build.py                # Build all outputs (DIGITAL, PRINT, COVER, PRINTABLES)
python build.py --check        # Verify compilation only (no output files)
python build.py --clean        # Clean dist/ then build
python build.py --only print   # Build only one output type
python build.py -v 260118      # Build specific version (YYMMDD format)
```

## Structure

Entry points (each builds a separate PDF):

- `manual/digital.typ` - Digital version (cover + TOC + chapters)
- `manual/print.typ` - Print version (odd-page chapters for dual-sided printing)
- `manual/cover.typ` - Standalone cover page
- `manual/chapters/printables.typ` - Quick reference sheets for truck use

Library:

- `manual/lib/functions.typ` - Utility functions (checkbox, photo, policy, callouts)
- `manual/lib/variables.typ` - Shared variables (img_dir)
- `manual/lib/template.typ` - Document styling (fonts, colors, spacing)

Content:

- `manual/chapters/01_*.typ` through `manual/chapters/13_*.typ` - Main chapters
- `manual/chapters/14_glossary.typ` - Glossary with defined terms
- `manual/images/` - Embedded images (see LICENSE.md for status)

## Typst Conventions

Headings (auto-numbered):

- `= Chapter Title` (H1)
- `== Section` (H2)
- `=== Subsection` (H3)

Text formatting:

- `*bold*` for emphasis
- `-` for bullet lists, `+` for numbered lists

Functions (from `lib/functions.typ`):

- `#checkbox[]` - Empty checkbox for checklists
- `#photo[description]` - Placeholder for missing image
- `#policy[text]` - Company policy callout (yellow)
- `#caution[text]` - Safety warning (red)
- `#tip[text]` - Helpful tip (blue)
- `#note[text]` - General note (gray)

Cross-references:

- Define label: `== Section Title <section-label>`
- Reference: `@section-label` or `@glossary-term`

Images:

```typst
#import "lib/variables.typ": img_dir
#image(img_dir + "filename.jpg", width: 4in)
```

## Development

```bash
sh .github/setup.sh    # once per clone: the git hooks, and the tools they run
sh .github/check.sh    # every check CI runs that needs no network
```

A workflow change also runs `gh actions-lock`, which records its actions in
`.github/workflows/actions.lock`. A workflow left out of that file never starts.
