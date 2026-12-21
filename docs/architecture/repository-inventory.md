# Repository inventory and audit baseline

**Audited:** 2026-12-21  
**Repository:** `auraecosystem/auraecosystem`  
**Default branch:** `Auraecosystem`  
**Visibility:** Public  
**Repository relationship:** Fork of `gh-io/auraecosystem`  
**Working branch:** `docs/aura-architecture-foundation`

This is a point-in-time inventory. It describes observed paths and GitHub metadata; it is not a local build or test report.

## 1. Repository metadata

- The connected `auraecosystem` account reports admin, maintain, push, pull, and triage permissions.
- The repository currently exposes one branch, `Auraecosystem`, in the branch listing at audit time.
- No open pull requests were returned at audit time.
- GitHub repository metadata reports Pages disabled for this fork (`has_pages: false`).
- No license is declared in the repository metadata inspected during this audit.
- The repository has no single application runtime or unified package manifest.

Branch protection/ruleset configuration could not be verified through the available repository read interface. Do not infer that protection is enabled or disabled from the account's admin permission.

## 2. Existing areas

| Path | Observed role | Audit note |
|---|---|---|
| `lib/main.dart` | Flutter album example | Requires a Flutter project manifest and dependencies to run |
| `main.dart` | Separate Dart HTTP example | Keep distinct from the Flutter entry point |
| `test/` | Dart/Flutter tests | Needs the corresponding Flutter package setup |
| `requirements.txt` | Python dependencies | Does not by itself define a complete Python package |
| `Docs/` | Existing documentation | Preserve; case differs from lowercase `docs/` |
| `docs/` | Existing documentation subtree | Contains `rb-us/`; architecture docs are being added here |
| `src/` | Experimental source and notes | Inventory individual scripts before expanding scope |
| `MCPToolsListView.swift` | SwiftUI MCP tool-list view | External types/modules are required; not a standalone Swift package |
| `mcp_config.default.json` | MCP configuration starter | Empty server map; keep secrets out of tracked defaults |
| `llms/`, `lmstudio.ai/`, `webllms/` | LLM-related materials | Collected resources do not establish an operational model-serving integration |
| `web.dev/`, `static/` | Web/static content | Not evidence of a unified web application |
| `.github/workflows/` | CI and deployment automation | Workflow triggers and referenced paths need alignment with the default branch and tree |
| `github-mcp-server.exe` and checksum file | Binary/tooling artifact | Verify provenance and checksum before execution or redistribution |

Other files include Swift library-evolution documents, scripts, UI/bootstrap assets, and version manifests. Their presence does not imply they are dependencies of one application.

## 3. Workflow findings

### `notebook-ci.yml`

- Push and pull-request triggers target `main`.
- The repository's observed default branch is `Auraecosystem`; the branch listing returned only that branch.
- The workflow executes `notebook/Notebook.ipynb`, but no matching top-level notebook directory was present in the inspected root listing.
- Therefore the workflow is not currently a reliable validation gate for the default branch.

**Recommended repair:** first decide whether a canonical notebook should be added or whether the workflow should discover notebooks and report a clear no-notebooks result. Do not fabricate a notebook merely to make CI green.

### `static.yml` and `jekyll.yml`

- Both workflows trigger on pushes to `main` and support manual dispatch.
- The static workflow uploads the repository root; the Jekyll workflow builds with Bundler/Jekyll.
- Both use a Pages deployment environment.
- Repository metadata for this fork reports Pages disabled, so successful publishing is not established.
- Two competing deployment workflows target the same Pages environment/concurrency group. Choose one publishing strategy before enabling Pages.

**Recommended repair:** confirm the intended website source and Pages settings, then retain one deployment workflow with a least-privilege token and explicit build/output directory.

### `python-package-conda.yml`

- Runs on push.
- Uses Conda and references `environment.yml`.
- The referenced environment file and actual Python test scope must be confirmed before treating the workflow as a valid test gate.
- The workflow's broad lint/test commands may include unrelated repository files.

**Recommended repair:** scope Python validation to known Python modules, make environment files explicit, and report unavailable dependencies as failures rather than silently skipping checks.

## 4. Structural risks

1. **Mixed responsibilities:** documentation, binaries, web assets, research notes, and language examples share one root.
2. **Case-sensitive duplication:** `Docs/` and `docs/` can behave differently across operating systems.
3. **Unclear maturity:** proposals and implementation examples need explicit status labels.
4. **Missing common contracts:** modules do not yet share a consistent interface or metadata convention.
5. **CI drift:** workflows reference a branch and/or paths that do not match the observed repository baseline.
6. **Reproducibility gaps:** independent language areas have different prerequisites and no single setup command.
7. **Supply-chain exposure:** executable artifacts and third-party actions need provenance, checksum, and pinning review.
8. **Publishing ambiguity:** the repository contains multiple Pages workflows while this fork reports Pages disabled.

## 5. Actions deliberately not taken

- No existing source files, assets, or directories were moved or deleted.
- No workflow was enabled, disabled, or rewritten during this documentation baseline.
- No credentials, secrets, or production service configuration were added.
- No claim is made that Dart, Flutter, Python, Swift, notebook, or Pages builds were executed.
- No branch-protection or ruleset state is claimed.

## 6. Next audit checks

- Inspect all nested manifests, scripts, and executable artifacts.
- Verify whether `environment.yml`, `pubspec.yaml`, `Package.swift`, notebooks, and web build manifests exist at the paths expected by their workflows.
- Inspect Actions run history and job logs for the current branch.
- Confirm whether the project site should be published from this fork or from the upstream repository.
- Read branch protection and rulesets with an account/interface that has the required administration visibility.
- Decide which files belong in this repository versus independent module repositories.
