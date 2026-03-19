#!/usr/bin/env bash

echo "## IP Information"
echo

# Get IPv4 addresses for all global interfaces
ip -4 addr show scope global | awk '
/inet/ {
    ip=$2
}
/^[0-9]+:/ {
    iface=$2
    sub(":", "", iface)
}

# Print formatted output
/inet/ {
    printf "Interface: %-10s Address: %s\n", iface, ip
}
'
