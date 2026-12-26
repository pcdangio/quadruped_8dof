# ADR 0002 — Mechanical scope

**Status** — Accepted

## Context

Two actuators per leg constrain the reachable foot workspace. A shared model needs a defined mechanical family. See [Project specification](../PROJECT_SPEC.md) §§3–5.

## Decision

Target four legs with proximal yaw and distal knee pitch, eight hobby servos in all. Configure geometry and orientation per robot.

## Consequences

Report constrained or unreachable targets. QD020 measurements belong to its firmware. Exact frames and equations await measurement and review.
