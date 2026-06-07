#!/usr/bin/env bash
# Parse both alias files and confirm the expected names are present.
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
alias_file="${repo_root}/.bash_aliases"
fn_file="${repo_root}/.bash_functions"
status=0

for file in "$alias_file" "$fn_file"; do
    if [ ! -f "$file" ]; then
        printf 'missing file: %s\n' "$file" >&2
        exit 1
    fi
    if ! bash -n "$file"; then
        printf 'syntax error: %s\n' "$file" >&2
        status=1
    fi
done

# shellcheck source=/dev/null
. "$alias_file"
# shellcheck source=/dev/null
. "$fn_file"

for name in ls ll la lt l grep fgrep pg ports gs gd ga gc gp gl gco gb dnsa dnsmx dnstxt; do
    if ! alias "$name" >/dev/null 2>&1; then
        printf 'alias not defined: %s\n' "$name" >&2
        status=1
    fi
done

for fn in dns_a dns_report gclone mkcd; do
    if ! declare -F "$fn" >/dev/null 2>&1; then
        printf 'function not defined: %s\n' "$fn" >&2
        status=1
    fi
done

if [ "$status" -eq 0 ]; then
    printf 'alias set ok\n'
fi
exit "$status"
