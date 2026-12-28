#!/bin/sh
# version-check.sh — CHANGELOG.md's newest entry is the newest release.
#
#   sh .github/version-check.sh
#
# CI runs it on every pull request, and the Release workflow before it decides a version. Only a
# release writes an entry, and it moves main to the commit that holds it only once the release is
# published. So the two differ when someone edited the entries by hand, or when a release
# published and stopped before it moved main. The second fails here on every pull request, so
# nothing merges, and main stays where the next run can still move it to that commit.
# It needs every tag (fetch-depth: 0).
set -eu
cd "$(dirname "$0")/.."

fail() { echo "version-check: $*" >&2; exit 1; }
semver='(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)'

[ "$(git rev-parse --is-shallow-repository)" = false ] || fail "this clone doesn't have the whole history"
recorded=$(grep '^## ' CHANGELOG.md | head -n 1 | sed -nE "s/^## \[v($semver)\].*/\1/p")
[ -n "$recorded" ] || ! grep -q '^## ' CHANGELOG.md || fail "CHANGELOG.md's newest entry names no version"
newest=$(git tag --list 'v*' | sed 's/^v//' | { grep -xE "$semver" || true; } | sort -V | tail -n 1)

if [ "$recorded" = "$newest" ]; then
    echo "version-check: ${newest:+CHANGELOG.md records v}${newest:-no release yet, and CHANGELOG.md records none}"
    exit 0
fi
if [ -n "$newest" ] && ! git merge-base --is-ancestor "v$newest^{commit}" HEAD; then
    fail "v$newest is published and main does not record it: its release stopped before it moved
       main. Run the Release workflow, with auto, to finish it"
fi
fail "CHANGELOG.md's newest entry is ${recorded:-missing} and this clone's newest version tag is
       ${newest:-missing}. Only the Release workflow writes an entry. In a fork, the tags may be missing:
       git fetch --tags https://github.com/TylerVigario/crossbore-cctv-manual"
