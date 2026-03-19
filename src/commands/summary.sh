#!/usr/bin/env bash

echo "## Network Summary"
echo

# Hostname
echo "Hostname:        $(hostname)"

# Primary IP (first global IPv4 address)
primary_ip=$(ip -4 addr show scope global | awk '/inet/ {print $2; exit}' | cut -d'/' -f1)
echo "Primary IP:      ${primary_ip:-n/a}"

# Default gateway
gateway=$(ip route show default | awk '/default/ {print $3; exit}')
echo "Default Gateway: ${gateway:-n/a}"

# DNS servers (first matching "DNS Servers:" line, everything after the colon)
dns=$(resolvectl status 2>/dev/null | awk '/^[[:space:]]*DNS Servers:/ {sub(/.*DNS Servers:[[:space:]]*/, ""); print; exit}')
echo "DNS Servers:     ${dns:-n/a}"
