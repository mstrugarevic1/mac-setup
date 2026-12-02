#!/usr/bin/env bash
#
# Block ads, trackers, and known malware domains system-wide by replacing
# /etc/hosts with the StevenBlack unified hosts list. Blocked domains resolve
# to 0.0.0.0, so every browser and application is covered, not only Chrome.
#
# The list is downloaded to a temporary file and installed only when every
# entry points to a loopback, null, or broadcast address, so a tampered list
# cannot redirect real domains elsewhere. The original /etc/hosts is saved
# once to /etc/hosts.orig. Restore it with:
#   sudo cp /etc/hosts.orig /etc/hosts
#
# Usage:
#   update-hosts

set -euo pipefail

HOSTS_URL='https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts'

temp_file="$(mktemp)"
trap 'rm -f "$temp_file"' EXIT

/usr/bin/curl --fail --location --silent --show-error "$HOSTS_URL" --output "$temp_file"

grep -Eq '^127\.0\.0\.1[[:space:]]+localhost([[:space:]]|$)' "$temp_file" || {
    echo 'Downloaded hosts list has no localhost entry; not installing it.' >&2
    exit 1
}
if grep -Ev '^[[:space:]]*(#|$)' "$temp_file" |
    grep -Evq '^(0\.0\.0\.0|127\.0\.0\.1|255\.255\.255\.255|::1|fe80::1%lo0|ff0[02]::[0-3])[[:space:]]'; then
    echo 'Downloaded hosts list maps a domain to an unexpected address; not installing it.' >&2
    exit 1
fi

[[ -e /etc/hosts.orig ]] || sudo cp -p /etc/hosts /etc/hosts.orig
sudo install -m 644 -o root -g wheel "$temp_file" /etc/hosts
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder
