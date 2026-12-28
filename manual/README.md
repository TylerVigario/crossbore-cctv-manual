# Writing guide

How to change what the manual says. The checks and pull requests are in
[CONTRIBUTING.md](../CONTRIBUTING.md).

## Where things are

| Path                    | Holds                                                        |
|-------------------------|--------------------------------------------------------------|
| `chapters/01_…` to `15_…` | the chapters, one file each                                |
| `chapters/printables.typ` | the quick-reference sheets                                 |
| `digital.typ`, `print.typ`, `cover.typ`, `printables.typ` | the four documents, one PDF each |
| `lib/templates/styles.typ` | the look: page, headings, tables                          |
| `lib/functions.typ`     | the callouts, the checkbox and the photo placeholder         |
| `lib/variables.typ`     | the image folder, the `PHOTO NEEDED` box and the cover's slots |
| `images/`               | the pictures, and [where each came from](images/LICENSE.md)  |

To add a chapter, create `chapters/NN_name.typ` and add its `#include` line to both
`digital.typ` and `print.typ`.

## Text

```typst
= Chapter title            // starts a new page; headings number themselves
== Section
=== Subsection

*bold* and _italic_

- a bullet
+ a numbered step

#link("https://example.com")[a link]
```

To point at another part of the manual, label its heading and refer to the label. The number
and the link follow by themselves:

```typst
== Gas Detection <gas-detection>

See @gas-detection.
```

## Callouts and placeholders

Import the ones a chapter uses at its top, as the chapters already do:

```typst
#import "../lib/functions.typ": checkbox, photo, tip, warning
```

| Write                     | For                                                             |
|---------------------------|-----------------------------------------------------------------|
| `#danger[…]`              | a hazard that will kill or seriously injure                     |
| `#warning[…]`             | a hazard that could kill or seriously injure                    |
| `#caution[…]`             | a hazard that could cause a lesser injury                       |
| `#notice[…]`              | something important that is not a hazard to anyone              |
| `#tip[…]`                 | advice that makes the work easier                               |
| `#policy[…]`              | a place for your organisation's own policy                      |
| `- #checkbox() Check it`  | a line in a checklist                                           |
| `#photo[What it shows]`   | a picture still to be taken                                     |

`#warning`, `#caution` and `#tip` take a heading of their own:
`#warning(title: "Protect your lens")[…]`.

## Pictures

Put the file in `images/` and add a line to [`images/LICENSE.md`](images/LICENSE.md) saying who
took it. Then place it with its caption:

```typst
#figure(
  image("/manual/images/edge-roller.jpg", width: 4in),
  caption: [Edge roller protecting the cable at a manhole lip],
)
```
