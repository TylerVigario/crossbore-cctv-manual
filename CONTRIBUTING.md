# Contributing

Developer guide for the Cross Bore CCTV Manual build system.

## Setup

```bash
sh .github/setup.sh
```

This points git at the hooks in `.github/hooks` and installs the tools they run into `tools/`,
which git ignores. The tools are pinned for Linux on x86_64, as CI runs. The shell and workflow
checks also need `shellcheck`, and the check of the rulesets needs `jq`, from your system. On
another system, build with `python build.py` and let CI run the rest.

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

## Checks

```bash
sh .github/check.sh             # all of them, as the pre-push hook runs them
sh .github/check.sh markdown    # one of them
```

| Check       | Holds                                                                    |
|-------------|--------------------------------------------------------------------------|
| `build`     | every document compiles                                                  |
| `markdown`  | every `*.md` passes [rumdl](https://github.com/rvben/rumdl), by `.rumdl.toml` |
| `shell`     | every script and hook passes shellcheck                                  |
| `workflows` | every workflow passes actionlint                                         |
| `invisible` | no soft hyphens, zero-width characters or direction controls             |
| `required`  | the rulesets parse, and require every CI job by its name                 |

CI runs each as a job of its own on every pull request, and all of them must pass to merge.
It also checks the pull request's title, the lockfile below, and CodeQL's analysis.

## Pull requests

- **One concern in each.**
- **The title is a [Conventional Commit](https://www.conventionalcommits.org/en/v1.0.0/).** The
  pull request squash-merges with its title as the commit. The manual is the product here, so
  new guidance in it is `feat` and a correction to it is `fix`. `docs` is for the files about
  the repository, such as this one.

## Workflows

A workflow names each action by its release tag, and `.github/workflows/actions.lock` records
the commit that tag named. Run [`gh actions-lock`](https://github.com/github/gh-actions-lock) in
any change that adds or edits a workflow. The repository refuses to start a workflow the file
does not record.
