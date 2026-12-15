#!/usr/bin/env bash
# Exercise the helper usage guards without touching the network.
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
# shellcheck source=/dev/null
. "${repo_root}/.bash_functions"

status=0

expect_code() {
    want=$1
    shift
    set +e
    "$@" >/dev/null 2>&1
    got=$?
    set -e
    if [ "$got" -ne "$want" ]; then
        printf 'expected %s, got %s: %s\n' "$want" "$got" "$*" >&2
        status=1
    fi
}

expect_code 2 dns_a
expect_code 2 dns_report
expect_code 2 dns_report one two
expect_code 2 mkcd

if [ "$status" -eq 0 ]; then
    printf 'dns helper guards ok\n'
fi
exit "$status"
