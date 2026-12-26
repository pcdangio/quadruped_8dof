# ADR 0004 — Portable core and adapters

**Status** — Accepted

## Context

Board-specific dependencies would prevent isolated desktop testing and complicate reuse. See [Project specification](../PROJECT_SPEC.md) §§6.2 and 7.

## Decision

Keep geometry, planning, kinematics and calibration calculations portable. Isolate output and persistent storage behind narrow interfaces with platform-specific adapters.

## Consequences

Test core logic on a host and verify delivery and persistence separately on hardware. Driver choices, interfaces and storage format remain open.
