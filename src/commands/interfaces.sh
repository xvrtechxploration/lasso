#!/usr/bin/env bash

echo "## Network Interfaces"
echo

ip -o link show | awk -F': ' '{print $2}'
