# basic-alias-set

Commented bash alias set for `ls`, `grep`, `git` and a few `dig`
lookups. Two sourced files, no plugin manager, no network installs.

Source: https://github.com/omvu62/basic-alias-set

## Quick start

```sh
git clone https://github.com/omvu62/basic-alias-set.git ~/src/basic-alias-set
echo '. ~/src/basic-alias-set/.bash_aliases' >> ~/.bashrc
echo '. ~/src/basic-alias-set/.bash_functions' >> ~/.bashrc
exec bash -l
```

Non-interactive shells do not expand aliases; source the files yourself in
scripts that need them.

## Alias groups

| Group | Names | Behaviour |
| --- | --- | --- |
| listing | `ls` `ll` `la` `lt` `l` | colour on, `-F` classifiers |
| search | `grep` `fgrep` `egrep` `pg` `ports` | `pg` takes a process name |
| git | `gs` `gd` `ga` `gc` `gp` `gl` `gco` `gb` | read-only unless you add or commit |
| dns | `dnsa` `dnsaaaa` `dnsmx` `dnstxt` `dnsns` | `dig +short` wrappers |

## Helper functions

| Function | Arguments | Exit codes |
| --- | --- | --- |
| `dns_a` | `<host>` | 0 ok, 2 usage |
| `dns_report` | `<host>` | 0 ok, 2 usage |
| `gclone` | `<url> [dir]` | 0 ok, 2 usage, 128 clone failure |
| `mkcd` | `<dir>` | 0 ok, 2 usage |

## Sample session

```console
$ dnsa github.com
140.82.121.3
$ dns_report github.com
A    140.82.121.3
MX   10 aspmx.l.google.com.
NS   ns-1283.awsdns-32.org.
TXT  v=spf1 include:_spf.google.com ~all
```

## Environment

| Variable | Default | Effect |
| --- | --- | --- |
| `HISTCONTROL` | `ignoreboth` | drops duplicates and space-prefixed commands |
| `HISTSIZE` | `5000` | history entries kept per shell |

## Tests

```sh
bash tests/check_aliases.sh
```

The script runs `bash -n` on both files, sources them in a subshell and
checks every alias and function name. Exit code 0 means the set is intact.

## License

MIT, see LICENSE.
