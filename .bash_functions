# shellcheck shell=bash
# Helpers that go with .bash_aliases. Source this after the aliases.

# Print the A record for a host using a fixed public resolver.
dns_a() {
    if [ "$#" -ne 1 ]; then
        printf 'usage: dns_a <host>' >&2
        printf '\n' >&2
        return 2
    fi
    dig +short A "$1" @1.1.1.1
}

# Print the record types we check most often, one line each.
dns_report() {
    if [ "$#" -ne 1 ]; then
        printf 'usage: dns_report <host>' >&2
        printf '\n' >&2
        return 2
    fi
    host=$1
    for type in A AAAA MX NS TXT; do
        values=$(dig +short "$type" "$host" | paste -sd ' ' -)
        printf '%-4s %s\n' "$type" "$values"
    done
}

# Clone a repository and step into it.
gclone() {
    if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
        printf 'usage: gclone <url> [dir]' >&2
        printf '\n' >&2
        return 2
    fi
    url=$1
    target=${2:-$(basename "$url" .git)}
    if ! git clone "$url" "$target"; then
        printf 'clone failed: %s\n' "$url" >&2
        return 128
    fi
    cd "$target" || return 1
}

# Create a directory and move into it.
mkcd() {
    if [ "$#" -ne 1 ]; then
        printf 'usage: mkcd <dir>' >&2
        printf '\n' >&2
        return 2
    fi
    mkdir -p "$1" && cd "$1"
}
