# ADR 0005 — Arduino distribution and development

**Status** — Accepted

## Context

A reusable library must be consumed by sketches and validated with the intended toolchain. See [Project specification](../PROJECT_SPEC.md) §§7 and 9.

## Decision

Use conventional Arduino library distribution with root metadata, src for library code, examples for sketches and tests for verification. Use Arduino CLI for builds.

## Consequences

Validate examples and dependent firmware separately. Architecture claims require testing. ESP8266 is provisional and release readiness remains unverified.
