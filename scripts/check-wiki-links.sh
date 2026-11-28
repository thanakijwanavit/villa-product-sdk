#!/bin/sh
# Offline check for local Markdown link targets and heading anchors in docs/wiki.
set -eu
fail() { printf 'FAIL %s\nFAIL\n' "$1"; exit 1; }
ok() { printf 'OK %s\n' "$1"; }

[ "$#" -eq 0 ] || fail 'usage: check-wiki-links.sh'
root=$(git rev-parse --show-toplevel 2>/dev/null) || fail 'not in a Git working tree'
cd "$root" || fail 'cannot open repository root'
root=$(pwd -P)
[ -d docs/wiki ] && [ ! -L docs ] && [ ! -L docs/wiki ] &&
    [ -f docs/wiki/index.md ] && [ ! -L docs/wiki/index.md ] || fail 'missing docs/wiki/index.md or unsafe wiki directory'
pages=$(find docs/wiki -type f \( -name '*.md' -o -name '*.mdx' \) -print) || fail 'cannot enumerate wiki pages'
ok 'found repository wiki Markdown pages'

get_targets() {
    LC_ALL=C awk '
        function uncomment(s,    i,j,out) {
            out=""
            while (length(s)) {
                if (comment) {
                    j=index(s,"-->")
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
        function target(s,    i,c,level) {
            sub(/^[[:space:]]+/, "", s)
            if (substr(s,1,1)=="<") {
                i=index(s,">")
                if (i>1) print substr(s,2,i-2)
                return
            }
            level=0
            for (i=1;i<=length(s);i++) {
                c=substr(s,i,1)
                if (c ~ /[[:space:]]/ || (c==")" && !level)) break
                if (c=="(") level++
                if (c==")") level--
            }
            if (i>1) print substr(s,1,i-1)
        }
        {
            s=(fence ? $0 : uncomment($0))
            if (s ~ /^ ? ? ?(```|~~~)/) {
                marker=substr(s,match(s,/[`~]/),1)
                if (!fence) fence=marker
                else if (marker==fence) fence=""
                next
            }
            if (fence || s ~ /^(    |\t)/) next
            while (match(s, /``+[^`]+``+|`[^`]+`/))
                s=substr(s,1,RSTART-1) " " substr(s,RSTART+RLENGTH)
            if (s ~ /^ *\[[^]]+\]:/) {
                sub(/^ *\[[^]]+\]:/, "", s)
                target(s)
                next
            }
            while (match(s,/\[[^][\n]*\]\(/)) {
                s=substr(s,RSTART+RLENGTH)
                target(s)
            }
        }
    ' "$1"
}

has_anchor() {
    # Common GitHub-style slug rules for ASCII ATX and Setext headings.
    LC_ALL=C awk -v "anchor=$2" '
        function slug(s,    key,id,i) {
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", s)
            key=tolower(s)
            gsub(/[^a-z0-9_ -]/, "", key)
            gsub(/ /,"-",key)
            id=key
            for (i=1; id in seen; i++) id=key "-" i
            seen[id]=1
            if (id==anchor) found=1
        }
        /^ ? ? ?(```|~~~)/ {
            marker=substr($0,match($0,/[`~]/),1)
            if (!fence) fence=marker
            else if (marker==fence) fence=""
            last=""
            next
        }
        fence {next}
        /^ ? ? ?#+[[:space:]]+/ {
            line=$0
            sub(/^ *#+[[:space:]]+/, "", line)
            sub(/[[:space:]]+#+[[:space:]]*$/, "", line)
            slug(line)
            last=""
            next
        }
        /^ *(=+|-+)[[:space:]]*$/ && last!="" {slug(last); last=""; next}
        {last=($0 ~ /^[[:space:]]*$/ ? "" : $0)}
        END {exit !found}
    ' "$1"
}

while IFS= read -r page; do
    targets=$(get_targets "$page") || fail "cannot parse links in $page"
    [ -n "$targets" ] || continue
    while IFS= read -r target; do
        case $target in ''|//*|\?*) continue ;; esac
        if printf '%s\n' "$target" | LC_ALL=C grep -Eq '^[A-Za-z][A-Za-z0-9+.-]*:'; then continue; fi
        case $target in *'#'*) anchor=${target#*#} ;; *) anchor= ;; esac
        path=${target%%#*}
        path=${path%%\?*}
        path=$(printf '%s\n' "$path" | sed 's/%20/ /g; s/%23/#/g; s/%28/(/g; s/%29/)/g')
        case $path in
            '') wanted=$root/$page ;;
            /*) wanted=$root$path ;;
            *) wanted=$root/${page%/*}/$path ;;
        esac
        while [ "${wanted%/}" != "$wanted" ]; do wanted=${wanted%/}; done
        [ -e "$wanted" ] && [ ! -L "$wanted" ] || fail "$page: missing or unsafe local target $target"
        if [ -d "$wanted" ]; then directory=$wanted; else directory=${wanted%/*}; fi
        parent=$(CDPATH='' cd -P -- "$directory" 2>/dev/null && pwd -P) ||
            fail "$page: missing local target $target"
        case $parent in "$root"|"$root"/*) ;; *) fail "$page: link exits the repository" ;; esac
        if [ -d "$wanted" ]; then resolved=$parent; else resolved=$parent/${wanted##*/}; fi
        if [ -n "$anchor" ]; then
            case $resolved in
                *.md|*.mdx) has_anchor "$resolved" "$anchor" || fail "$page: missing heading in $target" ;;
            esac
        fi
    done <<EOF
$targets
EOF
done <<EOF
$pages
EOF

ok 'verified local links and Markdown heading anchors'
printf '%s\n' PASS
