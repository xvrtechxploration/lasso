# Lasso Roadmap

## Phase 1 — Core Commands

Basic networking commands:

- [x] lasso ip
- [x] lasso dns
- [x] lasso routes
- [x] lasso interfaces

Goal:
Retrieve core system networking data.

---

## Phase 2 — Summary Command

Add a combined summary command:

lasso summary

Display:

Hostname
Primary IP
Default gateway
DNS servers

---

## Phase 3 — Output Formatting

Improve CLI output formatting.

Add:

- headers
- section formatting
- aligned columns

---

## Phase 4 — JSON Output

Add machine-readable output:

lasso summary --json

Useful for scripting.

---

## Phase 5 — Additional Commands

Potential additions:

lasso ports
lasso gateway
lasso services

---

## Phase 6 — Testing and polish

- improve error handling
- support multiple environments
- improve documentation
