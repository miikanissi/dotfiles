#!/usr/bin/env bash
# Installs the programs in ~/programs.csv on Debian 13. Safe to run again.
#
# Usage: install_programs.sh [-n] [FILE]
#   -n    only show what is missing, install nothing
#   FILE  another list than ~/programs.csv
#
# Each line is source,name,description. The source is apt, flatpak (from Flathub) or
# manual. Manual programs aren't in Debian, or are too old there, so the script only
# prints where to get them.

set -uo pipefail

dry_run=false
while getopts "nh" opt; do
    case "$opt" in
    n) dry_run=true ;;
    h)
        sed -n '2,10s/^# \{0,1\}//p' "$0"
        exit 0
        ;;
    *) exit 2 ;;
    esac
done
shift $((OPTIND - 1))
list=${1:-$HOME/programs.csv}

[ -r "$list" ] || {
    echo "Can't read $list" >&2
    exit 1
}
command -v apt-get >/dev/null || {
    echo "This script needs Debian (apt-get not found)." >&2
    exit 1
}

as_root() {
    if [ "$(id -u)" -eq 0 ]; then "$@"; else sudo "$@"; fi
}
# names SOURCE: the programs in the list with that source
names() {
    awk -F, -v source="$1" '$1 == source { print $2 }' "$list"
}
apt_installed() {
    [ "$(dpkg-query -W -f='${db:Status-Status}' "$1" 2>/dev/null)" = installed ]
}
apt_available() {
    [[ $(LC_ALL=C apt-cache policy "$1" 2>/dev/null) =~ Candidate:\ [^\(] ]]
}

failed=()

$dry_run || as_root apt-get update || exit 1

missing=() unknown=()
for name in $(names apt); do
    apt_installed "$name" && continue
    if apt_available "$name"; then missing+=("$name"); else unknown+=("$name"); fi
done
echo "apt: ${#missing[@]} to install${missing[*]:+: ${missing[*]}}"
if [ ${#unknown[@]} -gt 0 ]; then
    echo "Not found in your apt sources: ${unknown[*]}" >&2
    echo "Check that contrib, non-free and non-free-firmware are turned on." >&2
    failed+=("${unknown[@]}")
fi
if ! $dry_run && [ ${#missing[@]} -gt 0 ]; then
    if ! as_root apt-get install -y "${missing[@]}"; then
        # One broken package stops the whole run, so try them one at a time.
        for name in "${missing[@]}"; do
            apt_installed "$name" || as_root apt-get install -y "$name" || failed+=("$name")
        done
    fi
fi

apps=()
for name in $(names flatpak); do
    flatpak info "$name" >/dev/null 2>&1 || apps+=("$name")
done
echo "flatpak: ${#apps[@]} to install${apps[*]:+: ${apps[*]}}"
if ! $dry_run && [ ${#apps[@]} -gt 0 ]; then
    as_root flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    for name in "${apps[@]}"; do
        as_root flatpak install -y --noninteractive flathub "$name" || failed+=("$name")
    done
fi

echo "Install these yourself:"
while IFS=, read -r source name description; do
    [ "$source" = manual ] || continue
    command -v "$name" >/dev/null || echo "  $name - $description"
done <"$list"

if [ ${#failed[@]} -gt 0 ]; then
    echo "Failed: ${failed[*]}" >&2
    exit 1
fi
