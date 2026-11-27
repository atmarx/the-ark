#!/usr/bin/env bash
# The exFAT renamer, against names that have bitten us or could.
# Run from anywhere: tests/payload-names.sh.  Needs bash and gawk.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
source "$root/cmd/ark-payloads.sh"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

long="$(printf 'é%.0s' {1..140}).zim"   # 280 UTF-8 bytes before the cut
printf '%s\0' README.txt .portable > "$tmp/reserved"
pairs=(
    'a:b?.zim'          # characters Windows refuses
    'trailing. '        # a trailing dot and space
    'spaced .pdf'       # a space before the dot stays
    'Doc.PDF'           # differs from the next only in case
    'doc.pdf'
    'readme.txt'        # clashes with a file the drive makes
    'Dir/a'             # a folder that clashes with the next one
    'dir/b'
    'Dir/c'             # rides with its own folder, not the renamed one
    "$long"
)
for p in "${pairs[@]}"; do printf '%s\0/real/%s\0' "$p" "$p"; done > "$tmp/pairs"

declare -A got=()
while IFS= read -r -d '' safe && IFS= read -r -d '' real && IFS= read -r -d '' rel; do
    got[$rel]="$safe"
    [[ "$real" == "/real/$rel" ]] || { echo "FAIL $rel: real is $real"; exit 1; }
done < <(ark_payload_names "$tmp/reserved" "$tmp/pairs")

fail=0
want() {
    if [[ "${got[$1]-<missing>}" != "$2" ]]; then
        printf 'FAIL %q: want %q, got %q\n' "$1" "$2" "${got[$1]-<missing>}"; fail=1
    fi
}
want 'a:b?.zim'    'a_b_.zim'
want 'trailing. '  'trailing__'
want 'spaced .pdf' 'spaced .pdf'
want 'Doc.PDF'     'Doc.PDF'
want 'doc.pdf'     'doc (2).pdf'
want 'readme.txt'  'readme (2).txt'
want 'Dir/a'       'Dir/a'
want 'dir/b'       'dir (2)/b'
want 'Dir/c'       'Dir/c'

cut="${got[$long]-}"
(( $(printf '%s' "$cut" | wc -c) <= 255 )) || { echo "FAIL long name is $(printf '%s' "$cut" | wc -c) bytes"; fail=1; }
[[ "$cut" == *.zim && "$cut" == é* ]] || { echo "FAIL long name lost its shape: $cut"; fail=1; }
printf '%s' "$cut" | iconv -f UTF-8 -t UTF-8 >/dev/null 2>&1 || { echo "FAIL long name cut mid-character"; fail=1; }

(( ${#got[@]} == ${#pairs[@]} )) || { echo "FAIL ${#got[@]} names out for ${#pairs[@]} in"; fail=1; }
(( fail == 0 )) && echo "ok: ${#pairs[@]} names projected as exFAT will hold them"
exit "$fail"
