# Contributing

Developer guide for the Cross Bore CCTV Manual build system.

## Setup

```bash
pip install -e .[dev]
pre-commit install
```

Typst is downloaded automatically on first build.

## Build Commands

```bash
python build.py                # Build PRINT + DIGITAL + COVER
python build.py --only print   # Build PRINT + COVER only
python build.py --only digital # Build DIGITAL only
python build.py -v 2601-01     # Build specific version
python build.py --download     # Force re-download Typst
python build.py -q             # Quiet (errors only)
```

## Project Structure

```text
manual/
  digital.typ           # Digital version entry point (includes cover)
  print.typ             # Print version entry point (no cover)
  cover.typ             # Standalone cover for separate printing
  lib/
    template.typ        # Styling and custom functions
  chapters/*.typ        # Manual chapters
  images/               # Embedded images
build.py                # Build script
dist/                   # Build output (gitignored)
```

## Build Pipeline

1. **Typst compilation** - Compiles each entry point to PDF with:
   - `--input version=XXXX-XX` for version string
2. **Output variants**:
   - **DIGITAL** (`digital.typ`) - Cover page included, styled links, for on-screen viewing
   - **PRINT** (`print.typ`) - No cover, chapters start on odd pages for dual-side printing
   - **COVER** (`cover.typ`) - Standalone cover page for separate print stock

## Versioning

| Type    | Format        | Example       | When              |
|---------|---------------|---------------|-------------------|
| Release | `YYMM-##`     | `2601-09`     | `-v 2601-09` flag |
| Dev     | `YYMM-##-DEV` | `2601-09-DEV` | No -v flag        |

Versions derived from git tags. For distribution, use official releases.

## Typst Template

`manual/lib/template.typ` provides:

- **Page setup** - Headers, footers, margins, watermark
- **Heading styles** - H1 (blue), H2 (blue), H3 (dark gray)
- **Custom functions**:
  - `#checkbox[]` - Empty checkbox for checklists
  - `#photo[description]` - Photo placeholder
  - `#policy[description]` - Policy placeholder
- **Print/Digital modes** - Conditional formatting via `print-mode` parameter

## Typst Conventions

- Headings: `=` for H1, `==` for H2, `===` for H3 (auto-numbered)
- Bold: `*text*`
- Lists: `-` for bullets, `+` for numbered
- Links: `#link("url")[text]` or `https://...` (auto-linked)

## Typst

Typst is downloaded automatically to `tools/typst/` on first build.

**Pinned version:** `TYPST_VERSION` in `build.py` (currently 0.14.2)

To update:

1. Change `TYPST_VERSION` in `build.py`
2. Run `python build.py --download` to force re-download
3. Verify output document renders correctly

## Linting

Pre-commit hooks validate:

- **Markdown** - `markdownlint-cli2` for project docs (README, CONTRIBUTING, etc.)
- **Typst** - `typst compile` check for syntax errors

```bash
pre-commit run --all-files    # Run all hooks
```

## CI/CD

GitHub Actions workflows:

- **CI** (`ci.yml`) - Runs on push/PR to main: lints, builds PDF
- **Release** (`release.yml`) - Manual dispatch: builds versioned PDF, creates tag and GitHub release
