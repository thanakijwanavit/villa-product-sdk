#!/bin/sh
# Compare committed changes with their merge base. PR body stays outside Git.
set -eu
# Partial clones must not retrieve promised objects while running this check.
GIT_NO_LAZY_FETCH=1
GIT_ALLOW_PROTOCOL=
export GIT_NO_LAZY_FETCH GIT_ALLOW_PROTOCOL
fail() { printf 'FAIL %s\nFAIL\n' "$1"; exit 1; }
ok() { printf 'OK %s\n' "$1"; }

# Read required Markdown sections, ignoring HTML comments and checkbox prompts.
# Return three booleans recording explicit documentation/wiki/decision exceptions.
sections() {
    LC_ALL=C awk -v "headings=$1" '
        function uncomment(s,    i,j,out) {
            out=""
            while (length(s)) {
                if (comment) {
                    j=index(s, "-->")
                    if (!j) return out
                    s=substr(s,j+3)
                    comment=0
                } else {
                    i=index(s,"<!--")
                    if (!i) return out s
                    out=out substr(s,1,i-1)
                    s=substr(s,i+4)
                    comment=1
                }
            }
            return out
        }
        BEGIN {
            n=split(headings, order, "|")
            for (i=1;i<=n;i++) needed[order[i]]=1
        }
        {
            line=(fence ? $0 : uncomment($0))
            sub(/[[:space:]]+$/, "", line)
            if (line ~ /^ *(```|~~~)/) {
                mark=substr(line, match(line, /[`~]/), 1)
                if (!fence) fence=mark
                else if (mark == fence) fence=""
                next
            }
            if (!fence && line ~ /^## +[^#]/) {
                section=line
                sub(/^## +/, "", section)
                if (section in needed) seen[section]++
                next
            }
            sub(/^[[:space:]]+/, "", line)
            if (!(section in needed) || line ~ /^[-*+] +\[ \]/ ||
                line ~ /^(TODO|TBD|N\/A|None needed)[.! ]*$/ ||
                line !~ /[[:alnum:]]/ ||
                line ~ /[{][{][A-Z][A-Z_0-9]*[}][}]/) next
            filled[section]=1
            if (!fence && line ~ /^None needed - /) {
                reason=line
                sub(/^None needed -[[:space:]]*/, "", reason)
                if (reason ~ /[[:alnum:]]/ && reason !~ /^(TODO|TBD|N\/A)[.! ]*$/)
                    exempt[section]=1
            }
        }
        END {
            for (i=1;i<=n;i++) {
                h=order[i]
                if (seen[h]!=1 || !filled[h]) {
                    print "missing, empty, or repeated section: " h
                    exit 1
                }
            }
            printf "%d %d %d\n", exempt["Documentation"], exempt["Knowledge"], exempt["Decisions"]
        }'
}

[ "$#" -ge 2 ] && [ "$#" -le 3 ] || fail 'usage: check-pr-docs.sh <base-ref> <pr-body-file> [head-ref]'
base_ref=$1
body_file=$2
head_ref=${3:-HEAD}
case $body_file in /*) ;; *) body_file=$PWD/$body_file ;; esac
[ -f "$body_file" ] && [ -r "$body_file" ] || fail 'PR body file is not readable'
body=$(sections 'What and why|Requirements and tests|Documentation|Knowledge|Decisions|Design impact' < "$body_file") || fail "$body"
# The function emits exactly three fields on success.
IFS=' ' read -r doc_exempt wiki_exempt decision_exempt <<EOF
$body
EOF
ok 'PR body has all six sections'

root=$(git rev-parse --show-toplevel 2>/dev/null) || fail 'not in a Git working tree'
cd "$root" || fail 'cannot open repository root'
base=$(git rev-parse --verify --end-of-options "$base_ref^{commit}" 2>/dev/null) || fail 'base commit is unavailable locally'
head=$(git rev-parse --verify --end-of-options "$head_ref^{commit}" 2>/dev/null) || fail 'head commit is unavailable locally'
ancestor=$(git merge-base "$base" "$head") || fail 'base and head do not have a local common ancestor'
changed=$(git diff --no-ext-diff --no-textconv --no-renames --name-only "$ancestor" "$head" --) || fail 'cannot read committed diff'
[ -n "$changed" ] || fail 'no committed changes relative to base'
authored=$(git diff --no-ext-diff --no-textconv --no-renames --diff-filter=AM --name-only "$ancestor" "$head" --) || fail 'cannot read added or modified paths'
ok 'compared committed head to its merge base'

code=0
while IFS= read -r path; do
    case $path in
        ''|*.md|*.mdx|*.rst|*.adoc|*.org|docs/*.txt) ;;
        *) code=1 ;;
    esac
done <<EOF
$changed
EOF

doc=0
wiki=0
decisions=0
while IFS= read -r path; do
    case $path in
        docs/wiki/decisions/index.md|docs/wiki/decisions/TEMPLATE.md) ;;
        docs/wiki/decisions/*.md)
            filename=${path##*/}
            printf '%s\n' "$filename" | LC_ALL=C grep -Eq '^[0-9]{4}-[0-9]{2}-[0-9]{2}-[a-z0-9][a-z0-9-]*\.md$' ||
                fail 'decision filename must be YYYY-MM-DD-short-slug.md'
            page=$(git show "$head:$path") || fail 'cannot read committed decision page'
            result=$(printf '%s\n' "$page" | sections 'Date and status|Context|Options considered|Decision|Why|How and who|Consequences|Verification') ||
                fail "decision page $filename: $result"
            decisions=1
            ;;
        docs/wiki/*.md|docs/wiki/*.mdx) wiki=1 ;;
        docs/wiki/*|.github/*.md) ;;
        *.md|*.mdx|*.rst|*.adoc|*.org|docs/*.txt) doc=1 ;;
    esac
done <<EOF
$authored
EOF
ok 'validated added or modified decision pages'

if [ "$code" -eq 1 ]; then
    [ "$doc" -eq 1 ] || [ "$doc_exempt" -eq 1 ] ||
        fail 'code or config changes require a documentation diff or an explicit reason'
    [ "$wiki" -eq 1 ] || [ "$decisions" -eq 1 ] || [ "$wiki_exempt" -eq 1 ] ||
        fail 'code or config changes require a wiki diff or an explicit reason'
    [ "$decisions" -eq 1 ] || [ "$decision_exempt" -eq 1 ] ||
        fail 'code or config changes require a dated decision page or an explicit reason'
fi
ok 'checked documentation, knowledge and decision coverage'
printf '%s\n' PASS
