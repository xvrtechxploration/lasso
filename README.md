# Lasso

Lasso is a CLI tool that gathers and displays structured networking information from a Linux system.

The goal of this project is both practical and educational:

• build a useful CLI tool
• learn Linux networking commands
• practice Bash scripting and CLI design
• structure a small project like real software

Lasso is part of the **Cowboy Dev Range**, a personal development environment where each project teaches a specific engineering skill.

---

## Example Output

```
Hostname: my-laptop
Kernel: 6.x
OS: CachyOS

Interfaces
---------
eth0        192.168.1.50
tailscale0  100.x.x.x
lo          127.0.0.1

Gateway
-------
192.168.1.1

DNS
---
192.168.1.53 (Pi-hole)
```

---

## Commands
```
lasso ip
lasso dns
lasso routes
lasso interfaces
lasso summary
```

Each command pulls information from standard Linux utilities such as:
```
ip
hostnamectl
resolvectl
systemnmcli
```
---

## Installation
```
git clone https://github.com/<user>/lasso
cd lasso
./scripts/install.sh
```
---

## Usage
```
lasso ip
lasso dns
lasso summary
```

## Documentation

### Architecture overview:
See `architecture.md`

### Design Notes:
See `docs/`

### Development Roadmap:
See `roadmap.md`


---

## Project Goals

Lasso is designed as a **learning tool**.

It demonstrates:

• modular CLI design
• Bash scripting practices
• Linux networking inspection
• structured project documentation

---

## Demo

Screenshots available in:
`demo/screenshots`
