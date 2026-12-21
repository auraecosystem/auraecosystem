# ADR 0001: Keep Aura modular by default

- **Status:** Accepted as an architectural direction
- **Date:** 2026-12-21
- **Decision owners:** Aura Ecosystem maintainers

## Context

The repository contains independent experiments in Dart/Flutter, Python, Swift, web technologies, documentation, AI/MCP tooling, and scientific/quantum research. These areas do not share one runtime, dependency graph, release process, or verified integration contract.

Treating them as one application would create artificial coupling and make maturity difficult to communicate. Splitting everything immediately would also add repository and maintenance overhead before ownership and boundaries are understood.

## Decision

Aura remains a modular ecosystem. Existing projects retain their language, runtime, dependencies, and lifecycle. Shared architecture documentation, metadata conventions, and explicit contracts provide the common layer.

New integrations must demonstrate a concrete need and use the smallest suitable boundary: files/schema, library API, HTTP API, or MCP tool contract.

## Consequences

### Positive

- Existing experiments can continue without forced rewrites.
- Capabilities and maturity can be reported accurately.
- Modules can be extracted later when ownership and release boundaries justify it.
- Integrations become testable through explicit contracts.

### Trade-offs

- Multiple toolchains and setup instructions remain.
- A single universal install/test command is not realistic yet.
- Cross-module compatibility requires deliberate versioning and tests.
- The ecosystem portal must aggregate metadata rather than assume one application manifest.

## Revisit when

Reconsider this decision if a stable shared runtime becomes necessary for multiple independently validated workflows, or if maintenance costs from modularity demonstrably exceed the costs of a more integrated architecture.
