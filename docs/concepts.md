# Key Concepts

## ip command

The `ip` utility replaces older tools like `ifconfig` and `route`.

Examples used in Lasso:

ip -4 addr show scope global

Breakdown:

ip        -> networking utility
-4        -> IPv4 only
addr show -> display interface addresses
scope global -> exclude loopback and link-local

## resolvectl

`resolvectl` is the CLI for `systemd-resolved`, the system DNS resolver.

Examples used in Lasso:

```
resolvectl status
```

Breakdown:

```
resolvectl   -> systemd-resolved control tool
status       -> show per-interface and global DNS configuration
```

Key output fields Lasso uses:
- `DNS Servers:` — the configured DNS server(s) for each interface or globally
- `Fallback DNS Servers:` — backup servers (Lasso intentionally excludes these from summary output)

Note: `resolvectl` may not be present on non-systemd systems. Lasso suppresses errors with `2>/dev/null`.

---

## ip route

`ip route` displays the kernel routing table.

Examples used in Lasso:

```
ip route
ip route show default
```

Breakdown:

```
ip           -> networking utility
route        -> manage/display routing table
show default -> filter to default gateway route only
```

The default route line looks like:

```
default via 192.168.1.1 dev eth0 proto dhcp ...
```

Lasso extracts the gateway address (`$3` after `default via`).

---

## interfaces

Network interfaces are listed using:

```
ip -o link show
```

Breakdown:

```
ip        -> networking utility
-o        -> one line per interface (compact output)
link show -> display link-layer interface info
```

This outputs all interfaces including loopback (`lo`) and virtual interfaces (e.g. Docker bridges). Lasso currently does not filter these.
