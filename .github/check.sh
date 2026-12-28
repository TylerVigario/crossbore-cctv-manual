#!/bin/sh
# check.sh — the checks a change must pass.
#
#   sh .github/check.sh <check>…   build, markdown, shell, workflows, invisible, required,
#                                  changelog
#   sh .github/check.sh            all of them
#
# CI runs each as a job of its own, and the pre-push hook runs them all, so what passes here
# passes there. CI adds what needs GitHub: the lockfile, CodeQL and the pull request's title.
# The tools come from tools.sh, and a missing one is a failure, not a pass.
set -eu
cd "$(dirname "$0")/.."

fail() { echo "$*" >&2; exit 1; }
need() { [ -x "tools/$1" ] || fail "tools/$1 is missing: run sh .github/tools.sh"; }

# Every document compiles, with the Typst that build.py names.
check_build() {
    need typst/typst
    python3 build.py --check
}

# Every tracked *.md, by the rules in .rumdl.toml.
check_markdown() {
    need rumdl
    git ls-files -z '*.md' | xargs -0 tools/rumdl check --no-cache
}

# Every tracked shell script, and the hooks, which carry no .sh.
check_shell() {
    command -v shellcheck > /dev/null || fail "shellcheck is not installed"
    git ls-files -z '*.sh' .github/hooks | xargs -0 shellcheck
}

# Every workflow, and the shell in its run: steps.
check_workflows() {
    need actionlint
    command -v shellcheck > /dev/null || fail "shellcheck is not installed"
    tools/actionlint
}

# Soft hyphens, zero-width characters and direction controls, in any tracked file: they reach
# paper unseen. git grep exits 1 for no match, and anything above 1 is the scan failing.
check_invisible() {
    rc=0
    git grep -nIP '[\x{00AD}\x{200B}-\x{200F}\x{202A}-\x{202E}\x{2060}\x{2066}-\x{2069}\x{FEFF}]' || rc=$?
    case $rc in
        0) fail "invisible characters, on the lines above" ;;
        1) ;;
        *) fail "the scan for invisible characters failed: git grep exited $rc" ;;
    esac
}

# Each ruleset parses, and main.json requires every job in ci.yml and the title check, by
# name, and nothing else. A job it leaves out gates nothing, and a name no job has holds
# every pull request.
check_required() {
    for f in .github/rulesets/*.json; do jq -e . "$f" > /dev/null || fail "$f does not parse"; done
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    { sed -n 's/^    name: //p' .github/workflows/ci.yml; echo 'Validate PR title'; } | sort > "$tmp/jobs"
    grep -qx '    name: Validate PR title' .github/workflows/commit-convention.yml \
        || fail "commit-convention.yml has no job named Validate PR title"
    jq -r '.rules[] | select(.type == "required_status_checks")
        | .parameters.required_status_checks[].context' .github/rulesets/main.json | sort > "$tmp/required"
    diff "$tmp/jobs" "$tmp/required" \
        || fail "the jobs (<) and the checks main.json requires (>) differ"
}

# CHANGELOG.md's newest entry is the newest release: nobody wrote one by hand, and no release
# stopped before main recorded it.
check_changelog() {
    sh .github/version-check.sh
}

[ $# -gt 0 ] || set -- build markdown shell workflows invisible required changelog
for check in "$@"; do
    case $check in
        build | markdown | shell | workflows | invisible | required | changelog) ;;
        *) fail "check: no check named $check" ;;
    esac
    # A subshell, not an if: set -e does not hold inside a condition.
    ("check_$check")
    echo "$check: passed"
done
