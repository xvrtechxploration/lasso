#!/usr/bin/env bash

echo "## DNS Configuration"
echo

resolvectl status 2>/dev/null | grep "DNS Servers" | awk '{print $3}'
