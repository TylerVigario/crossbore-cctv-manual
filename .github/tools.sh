#!/bin/sh
# tools.sh — install the tools the checks run, each at a version and digest pinned here.
#
#   sh .github/tools.sh            all of them
#   sh .github/tools.sh rumdl …    the ones named: rumdl, actionlint, cog, typst
#
# They go in tools/, which git ignores, where check.sh, the hooks and build.py look. CI and a
# clone run this same file, so there is one pin of each. A bump changes a version and its
# digest together. Pinned for Linux on x86_64, as CI runs.
set -eu
cd "$(dirname "$0")/.."

RUMDL_VERSION=0.4.3
RUMDL_SHA256=e414f025a8577a63c4b635ecce610a40a28f3de7dc6a378f6ee08af5ae321431
ACTIONLINT_VERSION=1.7.12
ACTIONLINT_SHA256=8aca8db96f1b94770f1b0d72b6dddcb1ebb8123cb3712530b08cc387b349a3d8
COG_VERSION=7.0.0
COG_SHA256=e03938ff2c4c86d71c00c0f3284dbbe95c5ca76fe34a51f33e945c23010d59bb
# The version is build.py's, so raising it there fails here until the digest follows.
TYPST_VERSION=$(sed -n 's/^TYPST_VERSION = "\(.*\)"$/\1/p' build.py)
TYPST_SHA256=a6044cbad2a954deb921167e257e120ac0a16b20339ec01121194ff9d394996d

case $(uname -s)/$(uname -m) in
    Linux/x86_64) ;;
    *) echo "tools: pinned for Linux on x86_64, and this is $(uname -s) on $(uname -m)" >&2
       exit 1 ;;
esac

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# install_tool <name> <url> <sha256> <destination>
install_tool() {
    curl -fsSL --retry 3 --max-time 120 -o "$tmp/$1.archive" "$2"
    # Checked before it is unpacked: an archive checked after has already chosen its paths.
    echo "$3  $tmp/$1.archive" | sha256sum -c --quiet -
    mkdir -p "$tmp/$1" "$(dirname "$4")"
    tar -xf "$tmp/$1.archive" -C "$tmp/$1"
    install -m 0755 "$(find "$tmp/$1" -type f -name "$1" | head -n 1)" "$4"
    echo "tools: $4, $("$4" --version | sed -n 1p)"
}

[ $# -gt 0 ] || set -- rumdl actionlint cog typst
for tool in "$@"; do
    case $tool in
        rumdl)
            install_tool rumdl "https://github.com/rvben/rumdl/releases/download/v$RUMDL_VERSION/rumdl-v$RUMDL_VERSION-x86_64-unknown-linux-musl.tar.gz" \
                "$RUMDL_SHA256" tools/rumdl ;;
        actionlint)
            install_tool actionlint "https://github.com/rhysd/actionlint/releases/download/v$ACTIONLINT_VERSION/actionlint_${ACTIONLINT_VERSION}_linux_amd64.tar.gz" \
                "$ACTIONLINT_SHA256" tools/actionlint ;;
        cog)
            install_tool cog "https://github.com/cocogitto/cocogitto/releases/download/$COG_VERSION/cocogitto-$COG_VERSION-x86_64-unknown-linux-musl.tar.gz" \
                "$COG_SHA256" tools/cog ;;
        typst)
            install_tool typst "https://github.com/typst/typst/releases/download/v$TYPST_VERSION/typst-x86_64-unknown-linux-musl.tar.xz" \
                "$TYPST_SHA256" tools/typst/typst ;;
        *) echo "tools: no tool named $tool" >&2; exit 2 ;;
    esac
done
