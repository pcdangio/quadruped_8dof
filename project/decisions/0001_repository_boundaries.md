# ADR 0001 — Repository boundaries

**Status** — Accepted

## Context

Different robots need different wiring, protocols and capabilities while sharing motion logic and user tools. See [Project specification](../PROJECT_SPEC.md) §§2 and 8.

## Decision

Maintain separate repositories for the reusable Arduino library, robot firmware, generic webapp and development workspace. Firmware owns device integration and profiles. The workspace coordinates the repositories.

## Consequences

Integration requires testing across repositories. The library stays independent of app schemas and network protocols.
