# Where the pictures came from

Every picture in this folder is listed here with who made it and its licence. A picture that
is not listed does not go in.

| File | Shows | Made by | Licence |
|------|-------|---------|---------|

There are none yet.

## What may go in

- **A photograph you took yourself**, given under the manual's licence, GPL-3.0-or-later. A
  maker's name on the equipment in it is fine.
- **A work of the United States government**, which is generally in the public domain. Say
  which agency and where you found it. A state's publications may be under copyright.
- **Not a manufacturer's photograph**, or one from a client or an employer, unless its owner
  has agreed in writing to the manual's licence.

Hide addresses, customers' names and faces first.

The manual's early drafts used photographs from Aries Industries, IBAK, Vivax-Metrotech and
PG&E, and from the operation it was first written for. They were removed, because they were not
the author's to license.

## What is still needed

The manual marks each gap where the picture belongs. This lists them, from the top of the
repository:

```bash
grep -rnE '#photo\[|photo-needed,' -A1 manual/chapters
```

Four more would help and have no place marked yet:

- A gas meter with its sampling hose at a manhole (chapter 2)
- A sample job request form, with names and addresses hidden (chapter 3)
- A diagram of a mainline, a lateral and a branch (chapter 14)
- A diagram of the segments of a lateral (chapter 14)
