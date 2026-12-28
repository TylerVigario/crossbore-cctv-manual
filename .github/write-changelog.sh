#!/bin/sh
# write-changelog.sh — write a release into CHANGELOG.md, and print its notes.
#
#   sh .github/write-changelog.sh <tag> > notes.md
#
# Run at a release, in a clone with the whole history and every tag, before the tag exists.
#
# The first release says "Initial release." and nothing more: there is no earlier one for it to
# differ from. cog would list every commit since the repository began, compared from the first of
# them (cocogitto/cocogitto#580), so that entry is written here. Every later release rewrites the
# entries above it from the commits, and keeps it and the text at the top as they are.
#
# cog names an entry only after a tag, and dates it by the tag's commit. So the tag is made here on
# an empty commit, dated now, and both are gone again before this ends.
set -eu
cd "$(dirname "$0")/.."

tag=${1:?usage: write-changelog.sh <tag>}
path=CHANGELOG.md
fail() { echo "write-changelog: $*" >&2; exit 1; }

echo "$tag" | grep -qxE 'v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)' || fail "$tag is not a version tag, such as v0.1.0"
[ "$(git rev-parse --is-shallow-repository)" = false ] || fail "this clone doesn't have the whole history"
! git rev-parse -q --verify "refs/tags/$tag" > /dev/null || fail "$tag is a tag already"

released=$(git tag --list 'v*' | grep -cxE 'v[0-9]+\.[0-9]+\.[0-9]+' || true)
recorded=$(grep -c '^## ' "$path" || true)

if [ "$released" = 0 ]; then
    # Entries with no tags mean the tags are missing, not that this is the first release.
    [ "$recorded" = 0 ] || fail "$path records a release, but this clone has no version tag"
    setting() { sed -n "s/^$1 = \"\(.*\)\"\$/\1/p" cog.toml; }
    entry="## [$tag](https://github.com/$(setting owner)/$(setting repository)/releases/tag/$tag) - $(date -u +%F)

Initial release."
    printf '\n- - -\n\n%s\n' "$entry" >> "$path"
    printf '%s\n' "$entry"
    exit 0
fi
[ "$recorded" != 0 ] || fail "$path records no release, but this clone has a version tag"
[ -x tools/cog ] || fail "tools/cog is missing: run sh .github/tools.sh"

made=
gen=$(mktemp)
out=$(mktemp)
cleanup() {
    rm -f "$gen" "$out"
    case $made in
        *tag*) git tag -d "$tag" > /dev/null ;;
    esac
    case $made in
        *commit*) git reset -q --soft HEAD~1 ;;
    esac
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# Unsigned: neither is ever pushed.
git -c user.name=release -c user.email=noreply@github.com -c commit.gpgSign=false \
    commit -q --allow-empty --no-verify -m "release: $tag"
made=commit
git -c tag.gpgSign=false tag "$tag"
made="commit tag"
tools/cog changelog > "$gen"

# From CHANGELOG.md, the text above the first `- - -` and the first release below the last one.
# Between them, cog's entries down to the first release's own.
awk -v gen="$gen" '
    function fail(msg) { print "write-changelog: " msg > "/dev/stderr"; failed = 1; exit 1 }
    { line[++n] = $0; if ($0 == "- - -") { if (!top) top = n; last = n } }
    END {
        if (failed) exit 1
        if (!last) fail("CHANGELOG.md has no \"- - -\" line above the first release")
        for (i = last; i <= n; i++)
            if (match(line[i], /^## \[v[0-9]+\.[0-9]+\.[0-9]+\]/)) { head = substr(line[i], 1, RLENGTH); break }
        if (head == "") fail("CHANGELOG.md has no release below its last \"- - -\"")
        while ((getline g < gen) > 0) {
            if (index(g, head) == 1) { found = 1; break }
            kept[++k] = g
        }
        if (!found) fail("cog has no entry for the first release")
        while (k > 0 && (kept[k] == "" || kept[k] == "- - -")) k--
        if (k == 0) fail("cog has no entry for this release")
        for (i = 1; i <= top; i++) print line[i]
        for (i = 1; i <= k; i++) print kept[i]
        print ""
        for (i = last; i <= n; i++) print line[i]
    }
' "$path" > "$out"
cat "$out" > "$path"

# The notes are the newest entry, without the separator that follows it.
awk '/^## / { n++ } n == 1 { line[++k] = $0 }
     END { while (k > 0 && (line[k] == "" || line[k] == "- - -")) k--
           for (i = 1; i <= k; i++) print line[i] }' "$gen"
