#!/bin/sh
set -eu
fail() { printf 'FAIL %s\nFAIL\n' "$1"; exit 1; }
ok() { printf 'OK %s\n' "$1"; }

[ "$#" -eq 1 ] || fail 'usage: check-docs-branch-model.sh <expected-trunk>'
trunk=$1
check_name=$(git check-ref-format --branch "$trunk" 2>/dev/null) || fail 'invalid expected trunk name'
[ "$check_name" = "$trunk" ] || fail 'expected a literal trunk name'
root=$(git rev-parse --show-toplevel 2>/dev/null) || fail 'not in a Git working tree'
cd "$root" || fail 'cannot open repository root'
ok 'read expected trunk and working tree'

[ -f README.md ] || fail 'missing README.md'
LC_ALL=C awk -v "trunk=$trunk" '
    BEGIN { expected=sprintf("Development trunk: %c%s%c", 96, trunk, 96) }
    /^## / {
        in_model = ($0 == "## Branches: where to work")
        if (in_model) headings++
    }
    /^Development trunk:/ {
        lines++
        if (in_model && $0 == expected) matching++
    }
    END { exit !(headings == 1 && lines == 1 && matching == 1) }
' README.md || fail 'README trunk declaration is missing, inconsistent, or in the wrong section'
ok 'README declares the agreed development trunk once'

for path in CONTRIBUTING.md AGENTS.md docs/START-HERE.md; do
    [ -f "$path" ] || fail "missing $path"
    case $path in docs/*) link='../README.md#branches-where-to-work' ;; *) link='README.md#branches-where-to-work' ;; esac
    grep -F "](${link})" "$path" >/dev/null || fail "$path does not link to the README branch model"
done
[ -f CLAUDE.md ] || fail 'missing CLAUDE.md'
awk 'NR==1 && $0=="@AGENTS.md" { valid=1 } END {exit !(valid && NR==1)}' CLAUDE.md ||
    fail 'CLAUDE.md must be a one-line import of AGENTS.md'
ok 'contributor and agent entry points use the same branch model'
printf '%s\n' PASS
