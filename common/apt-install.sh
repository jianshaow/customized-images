#!/usr/bin/env bash
#
# Usage: apt-install.sh [-u] [-f <package-file>]... [-p <package>]... [<package>...]
#   -f <file>     file listing packages, one per line ('#' comments allowed)
#   -p <package>  package to install (may be repeated); bare arguments are also packages
#   -u            also upgrade all already installed packages (needs no package otherwise)
set -e

usage() {
    echo "Usage: $0 [-u] [-f <package-file>]... [-p <package>]... [<package>...]" >&2
    exit 1
}

upgrade=false
packages=()
while getopts ":f:p:uh" opt; do
    case "$opt" in
    f)
        [ -f "$OPTARG" ] || { echo "Package file not found: $OPTARG" >&2; exit 1; }
        while IFS= read -r pkg || [ -n "$pkg" ]; do
            packages+=("$pkg")
        done < <(sed -e '/^\s*#.*$/d' -e '/^\s*$/d' "$OPTARG")
        ;;
    p) packages+=("$OPTARG") ;;
    u) upgrade=true ;;
    *) usage ;;
    esac
done
shift $((OPTIND - 1))
packages+=("$@")

[ ${#packages[@]} -gt 0 ] || $upgrade || usage

apt-get update
if [ ${#packages[@]} -gt 0 ]; then
    apt-get install -y --no-install-recommends $(printf '%s\n' "${packages[@]}" | sort -u)
fi
if $upgrade; then
    apt-get upgrade -y
fi
apt-get clean
rm -rf /var/lib/apt/lists/*
