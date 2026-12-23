# Cross Bore CCTV Inspection Manual

**Tyler Vigario**

Operator training manual for sewer CCTV cross bore inspection services. Built with Typst.

## Editing the Manual

All content lives in [`manual/`](manual/). See the [Writing Guide](manual/README.md) for formatting help.

- `chapters/*.typ` - Manual chapters
- `images/` - Embedded images
- `cover.typ` - Cover page

## Building Locally

Requires Python 3.9+. Typst is downloaded automatically on first run.

```bash
python build.py                # Build PRINT + DIGITAL + COVER
python build.py --only print   # Build PRINT + COVER only
python build.py --only digital # Build DIGITAL only
python build.py -v 2601-01     # Build specific version
python build.py --download     # Force re-download Typst
```

Output in `dist/`:

- `..._PRINT.pdf` - Chapters on odd pages for dual-side printing
- `..._DIGITAL.pdf` - With cover page for on-screen viewing
- `..._COVER.pdf` - Standalone cover page

## For Developers

See [CONTRIBUTING.md](CONTRIBUTING.md) for build system details, tooling setup, and architecture.

---

Copyright (C) 2026 Tyler Vigario

This manual is free documentation: you can redistribute it and/or modify it
under the terms of the GNU General Public License as published by the Free
Software Foundation, either version 3 of the License, or (at your option) any
later version. See [LICENSE](LICENSE).

The Typst files in `manual/` are the source. If you hand someone a PDF built
from this — for any price, including none — you must hand them the source it
was built from, in whatever form you actually edit.
