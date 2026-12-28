#!/bin/sh
# documents.sh — build a release's PDFs.
#
#   sh .github/documents.sh <directory>
#
# The version and the date come from CHANGELOG.md's newest entry, and nothing comes from the
# clock. So the same commit always gives the same bytes: check out a release's tag, run this, and
# the files are the ones that release carries.
set -eu
cd "$(dirname "$0")/.."

out=${1:?usage: documents.sh <directory>}
fail() { echo "documents: $*" >&2; exit 1; }
[ -x tools/typst/typst ] || fail "tools/typst/typst is missing: run sh .github/tools.sh typst"

# version date, from `## [v1.2.3](…) - 2027-01-31`
entry=$(grep '^## ' CHANGELOG.md | head -n 1 \
    | sed -nE 's/^## \[v([0-9]+\.[0-9]+\.[0-9]+)\]\(.*\) - ([0-9]{4}-[0-9]{2}-[0-9]{2})$/\1 \2/p')
[ -n "$entry" ] || fail "CHANGELOG.md has no entry that gives a version and a date"
version=${entry% *}
SOURCE_DATE_EPOCH=$(date -u -d "${entry#* }" +%s)
# Typst counts today's date in the local time zone.
TZ=UTC
export SOURCE_DATE_EPOCH TZ

log=$(python3 build.py --quiet --version "$version" 2>&1) || { printf '%s\n' "$log" >&2; fail "the build failed"; }
# Typst only warns, and sets the pages in another font.
missing=$(printf '%s\n' "$log" | sed -n 's/^warning: unknown font family: //p' | sort -u | paste -sd, -)
[ -z "$missing" ] || fail "these pages would be set in the wrong font, because this machine has no $missing"
mkdir -p "$out"
for part in COVER DIGITAL PRINT PRINTABLES; do
    mv "dist/CROSSBORE_CCTV_MANUAL_${version}_$part.pdf" "$out/"
done
