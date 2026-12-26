# ADR 0003 — Shared motion foundation

**Status** — Accepted

## Context

Separate walking pipelines would require duplicate calibration and gait validation. See [Project specification](../PROJECT_SPEC.md) §§6 and 7.

## Decision

Develop and test open-loop locomotion first. Reuse geometry, frames, kinematics, calibration, trajectories, gait representation and motion interfaces for future IMU-assisted corrections.

## Consequences

Preserve these boundaries as motion evolves. Feedback algorithms, sensors, gait selection and correction details remain open.
