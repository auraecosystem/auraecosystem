# Aura Ecosystem Roadmap

This roadmap is intentionally evidence-gated. A phase is complete only when its acceptance criteria are met; dates are not implied.

## Phase 0 — Baseline and governance

**Goal:** establish an accurate map without disrupting existing work.

- [x] Record repository identity, default branch, visible permissions, and current workflow definitions.
- [x] Document the modular architecture and maturity labels.
- [x] Record known workflow/path and publishing inconsistencies.
- [ ] Inspect every nested manifest, script, binary, and project directory.
- [ ] Verify branch protection/rulesets and CI history with sufficient repository access.
- [ ] Decide how the fork relates to its upstream source and which repository is canonical.

**Exit criteria:** every maintained area has an owner, maturity label, source location, setup/test instructions, and known limitations.

## Phase 1 — Reproducible foundations

**Goal:** make existing experiments independently understandable and testable.

- Establish a project inventory with per-module manifests and dependency boundaries.
- Add minimal setup and validation instructions for Dart/Flutter, Python, Swift, and web areas separately.
- Repair CI paths and branch triggers only after confirming intended branch and project paths.
- Choose one Pages publishing source; verify Pages settings before deployment changes.
- Add repository-level security checks for accidental secrets and unsafe configuration.
- Define a lightweight module metadata convention.

**Exit criteria:** each active module has at least one reliable automated validation and a reproducible local setup.

## Phase 2 — Shared contracts

**Goal:** enable safe interoperability without centralizing all execution.

- Define schema/versioning conventions for shared data.
- Define API and MCP tool design guidelines.
- Define error, timeout, cancellation, and permission behavior for integrations.
- Add compatibility tests for any actual cross-module interface.
- Publish a catalog that labels each integration as implemented, experimental, or proposed.

**Exit criteria:** at least two real modules exchange data through a documented, tested, versioned contract.

## Phase 3 — Focused module extraction

**Goal:** separate mature, independently maintained work where separation provides value.

Candidates for evaluation—not pre-approved repository moves—include AI/MCP tooling, research notebooks, quantum experiments, experimental language tooling, and web assets.

For each candidate:
- verify ownership and history;
- identify dependencies and licensing;
- define the package/service boundary;
- prepare a migration plan with rollback;
- create a dedicated repository only when independent releases or access controls justify it.

**Exit criteria:** each extracted module has a clear source of truth, release policy, and documented integration path back to Aura.

## Phase 4 — Ecosystem portal and discovery

**Goal:** make the collection navigable.

- Build a lightweight portal from verified module metadata.
- Provide search and filters by domain, language, maturity, and platform.
- Link to source repositories, documentation, demos, and validation evidence.
- Avoid showing proposals as downloadable working products.
- Keep the portal static unless a demonstrated requirement needs a backend.

**Exit criteria:** every portal entry resolves to maintained documentation and clearly communicates maturity.

## Phase 5 — Integrated research workflows

**Goal:** support selected end-to-end workflows across research, AI, data, and tooling.

- Select one narrow workflow with a measurable user outcome.
- Define data lineage, model/tool boundaries, security, and reproducibility.
- Build an end-to-end prototype with integration tests.
- Publish limitations and benchmark evidence.
- Expand only after the first workflow is independently reproducible.

**Exit criteria:** a documented workflow can be reproduced from inputs to outputs without relying on undocumented manual steps.

## Delivery policy

- Work on dedicated branches.
- Open focused pull requests for review.
- Run checks relevant to the changed module.
- Preserve unrelated work and existing interfaces.
- Never auto-merge or bypass branch protections.
- Report exactly which checks ran, passed, failed, or could not run.
