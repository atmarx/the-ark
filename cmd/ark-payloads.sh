#!/usr/bin/env bash
# ark-payloads.sh — publish loadouts as payloads for Za Wiper's Wipe + Load.
#
# Builds $ARK_STAGING/payloads/: a folder per loadout, laid out as a drive
# should be, all symlinks but the few files made here, and a payloads.txt
# listing each with its SHA-256.  ZAWIPER_PAYLOADS points at that folder.
#
# Hashing 870 GB over NFS takes hours the first time.  ZIMs never change under
# a name, so .ark/sha256-cache.tsv keeps the answers for next time.

ark_payloads() {
    local dry_run=false loadouts=() leave_out=()
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --dry-run) dry_run=true ;;
            --leave-out=*) leave_out+=("${1#--leave-out=}") ;;
            -*)        ark_die "Unknown flag: $1" ;;
            *)         loadouts+=("$1") ;;
        esac
        shift
    done
    if (( ${#loadouts[@]} == 0 )); then
        cat <<'EOF'
Usage: ark payloads <loadout>... [--dry-run] [--leave-out=<entry>]...

Publishes loadouts for Za Wiper's Wipe + Load, replacing payloads.txt with
exactly the loadouts you name.  Biggest fits-first picking is Za Wiper's job.

  ark payloads mini medium mega
  ark payloads mini --leave-out=shame    # leave a top-level folder off


Then set ZAWIPER_PAYLOADS=$ARK_STAGING/payloads in the hub's .env.  Its
symlinks point into staging and the download store, so those need mounting at
the same paths in the hub's compose.override.yml.
EOF
        return 1
    fi

    ark_load_config
    local staging root
    staging="$(ark_staging_path)"
    root="$staging/payloads"

    local out loadout manifest_file
    out="$(mktemp)"
    # shellcheck disable=SC2064
    trap "rm -f '$out'" RETURN
    for loadout in "${loadouts[@]}"; do
        manifest_file="$(ark_resolve_manifest "$loadout")"
        ark_manifest_is_pack "$manifest_file" && ark_die "'$loadout' is an expansion pack.  Payloads are whole loadouts."
        ark_payload_farm "$manifest_file" "$root" "$staging" "${leave_out[@]}"
        ark_payload_case_check "$root/$(ark_manifest_loadout "$manifest_file")"
        ark_payload_list "$manifest_file" "$root" "$staging" "$dry_run" >> "$out"
        echo >> "$out"
    done

    if $dry_run; then
        ark_info "Dry run: nothing hashed.  $(grep -c '^  file' "$out") files, and the farm is built at $root."
        return 0
    fi
    mkdir -p "$root"
    mv "$out" "$root/payloads.txt.tmp"
    mv "$root/payloads.txt.tmp" "$root/payloads.txt"
    ark_ok "Wrote $root/payloads.txt"
}

# The ZIMs a loadout's manifest asks for: the newest staged build of each
# name, so a drive gets one Wikipedia.  What's staged is what's meant: a held
# build stays newest until a newer one is downloaded on purpose.  A loadout's
# staging holds more than its manifest, so names not in it are left off, the
# way stamp's filter does.  Prints paths relative to zim/: DevDocs live in
# zim/devdocs/, and a drive keeps them there.  Entries with nothing staged
# go to stderr.
ark_payload_newest_zims() {
    local manifest_file="$1" zimdir="$2"
    awk -F'\t' -v OFS='\t' '
        NR == FNR {
            if ($3 != "")      prefix[$3] = 1
            else if ($1 != "") want[$1 ($2 != "" ? "_" $2 : "")] = 1
            next
        }
        {
            hit = ($1 in want)
            if (hit) got[$1] = 1
            else for (p in prefix) if (index($1, p) == 1) { hit = 1; got[p] = 1; break }
            if (hit && !seen[$1]++) print $NF
        }
        END {
            for (k in want)   if (!(k in got)) print "ark: nothing staged for " k > "/dev/stderr"
            for (p in prefix) if (!(p in got)) print "ark: nothing staged for " p "*" > "/dev/stderr"
        }' \
        <(yq -r '.zim[] | [.name // "", .flavour // "", .prefix // ""] | @tsv' "$manifest_file") \
        <(find -L "$zimdir" -name torrents -prune -o -type f -name '*.zim' -printf '%P\n' \
            | sed -E 's#^((.*/)?([^/]*)_([0-9]{4}-[0-9]{2})\.zim)$#\3\t\4\t\1#' \
            | sort -t $'\t' -k1,1 -k2,2r)
}

# The folder a loadout's drive is copied from: a projection of the
# warehouse.  Real folders, one link per file, and every name one exFAT and
# Windows can hold.  Names that can't go as they are get renamed the same way
# every run, and RENAMED-FOR-EXFAT.txt on the drive says what each one was.
ark_payload_farm() {
    local manifest_file="$1" root="$2" staging="$3"
    local leave_out=("${@:4}")
    local loadout description source_dir farm
    loadout="$(ark_manifest_loadout "$manifest_file")"
    description="$(ark_manifest_description "$manifest_file")"
    source_dir="$staging/$loadout"
    farm="$root/$loadout"
    [[ -d "$source_dir/zim" ]] || ark_die "Nothing staged for $loadout: $source_dir/zim.  Run 'ark sync $loadout' first."

    local tmp list reserved mapped
    tmp="$(mktemp -d)"
    list="$tmp/list" reserved="$tmp/reserved" mapped="$tmp/mapped"

    # What goes on the drive, as pairs: the path there, then the file.
    local zim zim_count=0
    while IFS= read -r zim; do
        printf 'zim/%s\0%s\0' "$zim" "$(realpath "$source_dir/zim/$zim")"
        zim_count=$(( zim_count + 1 ))
    done < <(ark_payload_newest_zims "$manifest_file" "$source_dir/zim") > "$list"

    # Everything else in the loadout goes as it is.
    local entry name
    for entry in "$source_dir"/*; do
        name="${entry##*/}"
        [[ "$name" == "zim" ]] && continue
        if printf '%s\n' "${leave_out[@]}" | grep -qxF -- "$name"; then
            ark_info "$loadout: leaving out $name/"
            continue
        fi
        ark_payload_walk "$entry" "$name" >> "$list"
    done

    local sites data_dir
    sites="$(ark_sites_dir)"
    data_dir="$(ark_data_dir)"
    [[ -d "$sites" && ! -e "$source_dir/sites" ]] && ark_payload_walk "$sites" sites >> "$list"
    if [[ -d "$data_dir" ]]; then
        for entry in "$data_dir"/*; do
            [[ -e "$entry" ]] && ark_payload_walk "$entry" "data/${entry##*/}" >> "$list"
        done
    fi

    # Names made here, and the ones Za Wiper keeps for itself, come first.
    # Kiwix's Windows reader unpacks at the root, for its portable mode.
    local win_zip
    win_zip="$(tr '\0' '\n' < "$list" | grep -m1 -E '^kiwix/.*windows.*\.zip$' || true)"
    win_zip="${win_zip:+$source_dir/$win_zip}"
    {
        printf '%s\0' README.txt .portable data/library.xml RENAMED-FOR-EXFAT.txt \
            DELETE_THIS_IF_YOU_NEED_SPACE ZA-WIPER.txt ZA-WIPER-FILES.txt ZA-WIPER.json
        [[ -n "$win_zip" ]] && unzip -Z1 "$win_zip" 2>/dev/null | grep -v '/$' | tr '\n' '\0'
    } > "$reserved"

    ark_payload_names "$reserved" "$list" > "$mapped"

    rm -rf "$farm"
    mkdir -p "$farm/zim" "$farm/data"
    local safe real orig dir renamed=()
    local -A made=()
    while IFS= read -r -d '' safe && IFS= read -r -d '' real && IFS= read -r -d '' orig; do
        dir="${safe%/*}"
        if [[ "$dir" != "$safe" && -z "${made[$dir]:-}" ]]; then
            mkdir -p "$farm/$dir"
            made[$dir]=1
        fi
        ln -s "$real" "$farm/$safe"
        [[ "$safe" == "$orig" ]] || renamed+=("$safe" "$orig")
    done < "$mapped"

    if [[ -n "$win_zip" ]]; then
        unzip -qo "$win_zip" -d "$farm" 2>/dev/null || ark_warn "Couldn't unpack $win_zip for portable mode"
    fi
    : > "$farm/.portable"
    {
        echo '<?xml version="1.0" encoding="UTF-8"?>'
        echo '<library version="20110515">'
        while IFS= read -r zim; do
            printf '  <book path="../zim/%s" id="%s" />\n' "$zim" "$(basename "$zim" .zim)"
        done < <(find "$farm/zim" -mindepth 1 \( -type l -o -type f \) -printf '%P\n' | LC_ALL=C sort)
        echo '</library>'
    } > "$farm/data/library.xml"

    if (( ${#renamed[@]} )); then
        local i
        {
            echo "These files have new names on this drive.  exFAT, the filesystem here,"
            echo "can't hold some characters, names ending in a space or a dot, or two"
            echo "names that differ only in case.  The contents are unchanged."
            echo
            for (( i = 0; i < ${#renamed[@]}; i += 2 )); do
                printf '%s\n    was %s\n' "${renamed[i]}" "${renamed[i+1]}"
            done
        } > "$farm/RENAMED-FOR-EXFAT.txt"
        ark_info "$loadout: renamed $(( ${#renamed[@]} / 2 )) files for exFAT; RENAMED-FOR-EXFAT.txt lists them"
    fi
    rm -rf "$tmp"

    local total_size
    total_size="$(du -shL "$farm" 2>/dev/null | awk '{print $1}')"
    sed -e "s|{{LOADOUT}}|$loadout|g" \
        -e "s|{{DESCRIPTION}}|$description|g" \
        -e "s|{{DATE}}|$(date +%F)|g" \
        -e "s|{{ZIM_COUNT}}|$zim_count|g" \
        -e "s|{{TOTAL_SIZE}}|$total_size|g" \
        "$ARK_ROOT/templates/README.txt.tmpl" > "$farm/README.txt"
    ark_info "$loadout: $zim_count ZIMs, $total_size"
}

# Every file under an entry, as NUL pairs: the path on the drive under dest,
# then the file itself.
ark_payload_walk() {
    local entry="$1" dest="$2" real
    real="$(realpath "$entry")"
    if [[ -d "$real" ]]; then
        find -L "$real" -type f -printf '%P\0' \
            | gawk -v RS='\0' -v ORS='\0' -v d="$dest" -v r="$real" '{ print d "/" $0; print r "/" $0 }'
    elif [[ -f "$real" ]]; then
        printf '%s\0%s\0' "$dest" "$real"
    fi
}

# The renamer.  Reads the reserved paths, then the pairs; prints triples: the
# name on the drive, the file, the name it had.  The rules are Za Wiper's
# (payload.CheckPath): no "*:<>?\| or control characters, which become _;
# no name ending in a space or a dot, whose last ones become _; at most 255
# bytes a name; and no two names in a folder that differ only in case, so
# the later one in byte order gets " (2)" before its extension, then " (3)".
# Reserved paths are taken first, by names made here.  Same input, same
# names: a rename only moves if a clashing name is added or removed.
ark_payload_names() {
    LC_ALL=C.UTF-8 gawk -v RS='\0' -v ORS='\0' '
        function bytes(s,   i, c, n) {
            for (i = 1; i <= length(s); i++) {
                c = substr(s, i, 1)
                n += c < B2 ? 1 : c < B3 ? 2 : c < B4 ? 3 : 4
            }
            return n
        }
        function clean(s,   n) {
            gsub(/["*:<>?\\|\001-\037]/, "_", s)
            if (match(s, /[ .]+$/)) {
                n = RLENGTH
                s = substr(s, 1, RSTART - 1)
                while (n-- > 0) s = s "_"
            }
            return s
        }
        function fit(stem, tail, ext,   cut) {
            while (bytes(stem tail ext) > 255 && length(stem) > 1) { stem = substr(stem, 1, length(stem) - 1); cut = 1 }
            return (cut ? clean(stem) : stem) tail ext
        }
        function free(parent, s, owner,   u, l) {
            u = parent "/" toupper(s); l = parent "/" tolower(s)
            return (!(u in taken) || taken[u] == owner) && (!(l in taken) || taken[l] == owner)
        }
        function place(parent, seg, leaf, owner,   base, stem, ext, s, k) {
            base = clean(seg)
            stem = base; ext = ""
            if (leaf && match(base, /.\.[^. ]{1,10}$/)) {
                stem = substr(base, 1, RSTART); ext = substr(base, RSTART + 1)
            }
            s = fit(stem, "", ext)
            for (k = 2; !free(parent, s, owner); k++) s = fit(stem, " (" k ")", ext)
            taken[parent "/" toupper(s)] = owner
            taken[parent "/" tolower(s)] = owner
            return s
        }
        # Folders are owned by their path in the warehouse, so every file in
        # one lands in the same folder.  A made file owns only its own name.
        function project(rel, made,   n, part, i, sp, op, owner) {
            n = split(rel, part, "/")
            for (i = 1; i <= n; i++) {
                owner = op "/" part[i]
                if (made && i == n) owner = "@" owner
                if (!(owner in mapped)) mapped[owner] = place(sp, part[i], i == n, owner)
                sp = sp "/" mapped[owner]
                op = owner
            }
            return substr(sp, 2)
        }
        BEGIN { B2 = sprintf("%c", 128); B3 = sprintf("%c", 2048); B4 = sprintf("%c", 65536) }
        FNR == NR { project($0, 1); next }
        FNR % 2   { rel = $0; next }
        !(rel in src) { src[rel] = $0 }
        END {
            PROCINFO["sorted_in"] = "@ind_str_asc"
            for (rel in src) { print project(rel, 0); print src[rel]; print rel }
        }' "$1" "$2"
}

# exFAT ignores case, so two names that differ only in case are one file on
# the drive, and Za Wiper refuses the whole payloads.txt.  The renamer sees
# to it; this is the check that it did, before hours of hashing.
ark_payload_case_check() {
    local farm="$1" clash
    clash="$(cd "$farm" && find -L . -mindepth 1 -printf '%P\n' | LC_ALL=C.UTF-8 gawk '{ k = tolower($0); if (k in seen) { print seen[k]; print $0 } else seen[k] = $0 }')"
    if [[ -n "$clash" ]]; then
        printf '  %s\n' "${clash}" | head -10 >&2
        ark_die "$(basename "$farm") still has names that differ only in case, which exFAT can't hold.  That's a bug in ark payloads's renamer; --leave-out=<entry> gets around it."
    fi
}

# The set, as payloads.txt holds it.  Stdout is the file; words go to stderr.
ark_payload_list() {
    local manifest_file="$1" root="$2" staging="$3" dry_run="$4"
    local loadout description farm cache
    loadout="$(ark_manifest_loadout "$manifest_file")"
    description="$(ark_manifest_description "$manifest_file")"
    farm="$root/$loadout"
    cache="$staging/.ark/sha256-cache.tsv"
    [[ -f "$cache" ]] || : > "$cache"

    printf 'set %s\n  description %s\n  label THE-ARK\n  filesystem exfat\n  root %s\n' "$loadout" "$description" "$loadout"

    local rel size sum real mtime key n=0 total
    total="$(find -L "$farm" -type f | wc -l)"
    while IFS= read -r rel; do
        n=$(( n + 1 ))
        case "$rel" in
            *[\"\*:\<\>\?\\\|]*)
                ark_die "$rel has a character exFAT can't hold.  That's a bug in ark payloads's renamer." ;;
        esac
        real="$(realpath "$farm/$rel")"
        size="$(stat -Lc %s "$farm/$rel")"
        if [[ "$dry_run" == "true" ]]; then
            sum="$(printf '%064d' 0)"
        else
            mtime="$(stat -Lc %Y "$farm/$rel")"
            key="$real"$'\t'"$size"$'\t'"$mtime"
            sum="$(awk -F'\t' -v k="$key" '$1 FS $2 FS $3 == k { print $4; exit }' "$cache")"
            if [[ -z "$sum" ]]; then
                echo "  hashing $n/$total: $rel" >&2
                sum="$(sha256sum "$real" | cut -d' ' -f1)"
                # Files made here change with every run; only keep the rest.
                [[ "$real" == "$farm"/* ]] || printf '%s\t%s\n' "$key" "$sum" >> "$cache"
            fi
        fi
        printf '  file %s  %s  %s\n' "$sum" "$size" "$rel"
    done < <(cd "$farm" && find -L . -type f -printf '%P\n' | LC_ALL=C sort)
}
