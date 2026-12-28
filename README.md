# Cross Bore CCTV Operator Manual

[![CI](https://github.com/TylerVigario/crossbore-cctv-manual/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/TylerVigario/crossbore-cctv-manual/actions/workflows/ci.yml?query=branch%3Amain)
[![Licence](https://img.shields.io/github/license/TylerVigario/crossbore-cctv-manual)](LICENSE)

A free training manual for the crews who send cameras through sewers to find cross bores.

A cross bore is a utility line, usually gas, that was drilled straight through a sewer pipe.
Nobody can see it from the street. The next plumber to clear that sewer can cut the gas line,
and houses have exploded that way. This manual teaches a new operator to find one first:

- **The whole job, in order:** safety, job requests, the truck, traffic control, locating,
  inspecting, and the paperwork.
- **The equipment by name:** Aries and IBAK crawlers, and Vivax push cameras.
- **Sheets for the truck:** checklists, abbreviations and map symbols, to laminate.
- **Yours to adapt:** the source is here, with marked places for your logo, your policies and
  your photographs.

## Get the manual

There is no release yet, so for now you [build it](#build-it). It comes as four PDFs:

| PDF        | For                                                                    |
|------------|------------------------------------------------------------------------|
| DIGITAL    | reading on a screen: the cover, the contents and every chapter         |
| PRINT      | a binder, printed on both sides: each chapter starts on a right-hand page |
| COVER      | the cover alone, to print on heavier paper                             |
| PRINTABLES | the quick-reference sheets for the truck                               |

## Before you rely on it

- **It does not replace training, certification or your employer's safety program.** It comes
  with no warranty.
- **It was written for work in California.** Traffic control follows the California MUTCD, and
  some steps describe jobs for PG&E. Check them against your own state and client.
- **Photographs are still missing.** Each gap is marked in the text with what belongs there.
  [Yours are welcome](CONTRIBUTING.md#photographs).

If you find guidance that could get someone hurt,
[open an issue](https://github.com/TylerVigario/crossbore-cctv-manual/issues/new/choose) and say
so in the title.

## What it covers

| Chapters | Subject                                                                       |
|----------|-------------------------------------------------------------------------------|
| 1–2      | What a cross bore is, and working safely                                      |
| 3–7      | Job requests, the vehicle, the jobsite, traffic control and documentation     |
| 8        | Locating the camera and marking the surface                                   |
| 9–11     | Aries crawlers, IBAK crawlers, and the procedures common to both              |
| 12–13    | Push cameras: the equipment and the procedures                                |
| 14–15    | Glossary, and a training acknowledgment to sign                               |

## Build it

You need Python 3.9 or later. The first build downloads [Typst](https://typst.app), which
typesets the manual.

```bash
git clone https://github.com/TylerVigario/crossbore-cctv-manual.git
cd crossbore-cctv-manual
python build.py
```

The PDFs go in `dist/`. The manual is set in fonts that come with Windows, and anywhere else a
substitute is used ([#1](https://github.com/TylerVigario/crossbore-cctv-manual/issues/1)).

## Make it your own

Fork it, then change what is yours. The cover has places for a logo and your organisation's
name. The [writing guide](manual/README.md) covers the text, the callouts and the pictures.

The licence lets you use and change the manual, inside your company or out of it, and charge
for it. If you give anyone a copy, on paper or as a PDF, give them its source as well, under
the same licence.

## Contributing

Corrections from people who do this work are the most useful thing you can send. An
[issue](https://github.com/TylerVigario/crossbore-cctv-manual/issues/new/choose) is enough, and
you don't need to know Typst. To change the text yourself, see [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

[GPL-3.0-or-later](LICENSE). Copyright © 2026 Tyler Vigario.
