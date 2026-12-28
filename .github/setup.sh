#!/bin/sh
# setup.sh — set a clone up for changing the manual. Run it once, and again when a pin in
# tools.sh moves.
#
#   sh .github/setup.sh
#
# Points git at .github/hooks and installs the tools the hooks run. The hooks are not a gate,
# CI's checks are, and --no-verify skips them.
set -eu
cd "$(dirname "$0")/.."
git config --local core.hooksPath .github/hooks
echo "setup: git runs the hooks in .github/hooks"
sh .github/tools.sh
