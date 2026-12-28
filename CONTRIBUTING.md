# Contributing

The most useful thing you can send is a correction from the field.
[Open an issue](https://github.com/TylerVigario/crossbore-cctv-manual/issues/new/choose) and say
which chapter and what is wrong. The rest of this page is for changing the files yourself.

## What belongs in the manual

- **What a crew does, and why.** Write for a new operator who will read it in a truck: short
  sentences, one step at a time.
- **A source for each fact that can be checked**, such as an incident, a regulation or a
  manufacturer's limit. Put the link in the pull request.
- **Nothing that belongs to someone else:** no employer's or client's documents, no customer's
  name or address, and no text copied from an equipment manual.

The [writing guide](manual/README.md) covers headings, callouts and pictures.

## Photographs

The manual needs nearly forty. `manual/images/LICENSE.md` says
[what may go in](manual/images/LICENSE.md#what-may-go-in) and how to list what is missing. If
you would rather not open a pull request, attach the photograph to an issue and say that you
took it and that it may be used under the manual's licence.

## Setup

```bash
sh .github/setup.sh
```

This points git at the hooks in `.github/hooks` and installs the tools they run into `tools/`,
which git ignores. The tools are pinned for Linux on x86_64, as CI runs. The shell and workflow
checks also need `shellcheck`, and the check of the rulesets needs `jq`, from your system. On
another system, build with `python build.py` and let CI run the rest.

## Build

```bash
python build.py                 # all four PDFs, in dist/
python build.py --only print    # one of them: print, digital, cover or printables
python build.py --check         # compile everything and write nothing
python build.py --version 1.0.0 # print this version on the pages
```

`build.py` downloads the Typst it names in `TYPST_VERSION`. To move to another, change it there
and change the digest in `.github/tools.sh`, then look at the pages.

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
| `changelog` | the newest entry in `CHANGELOG.md` is the newest release                 |

CI runs each as a job of its own on every pull request, and all of them must pass to merge.
It also checks the pull request's title, the lockfile below, and CodeQL's analysis.

## Pull requests

- **One concern in each.**
- **The title is a [Conventional Commit](https://www.conventionalcommits.org/en/v1.0.0/).** The
  pull request squash-merges with its title as the commit. The manual is the product here, so
  new guidance in it is `feat` and a correction to it is `fix`. `docs` is for the files about
  the repository, such as this one.

## Releases

The maintainer runs the **Release** workflow by hand, from the Actions tab. The commits since the
last release decide the version: `feat` moves the minor number and `fix` the patch. The run builds
the PDFs, signs where they came from, publishes them, and writes the entry in `CHANGELOG.md`. So
nobody edits that file. A dry run decides the version, shows the entry and runs the checks, and
writes nothing.

The version and date on the pages come from that entry, so a release can be built again from its
tag, byte for byte:

```bash
sh .github/tools.sh typst
sh .github/documents.sh rebuilt
```

It stops when this machine lacks a font the pages name.

## Workflows

A workflow names each action by its release tag, and `.github/workflows/actions.lock` records
the commit that tag named. Run [`gh actions-lock`](https://github.com/github/gh-actions-lock) in
any change that adds or edits a workflow. The repository refuses to start a workflow the file
does not record.
