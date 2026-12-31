# NOVA StackBlitz Resource Library

A curated resource depot for NOVA engineering work. This repository collects source snapshots, prototypes, build helpers, documentation bundles, and product archives used to assemble and validate the NOVA ecosystem.

> This is a resource library, not a single installable application. Each archive must be inspected and validated in its owning product repository before it is treated as production-ready.

## Repository map

| Resource | Purpose | Source |
|---|---|---|
| KubeOps bundle | Kubernetes and infrastructure UI/source material | [KubeOps-main.zip](./KubeOps-main.zip) |
| Orbit Agentic Studio | Browser-based editor, live preview, terminal and local/edge AI integration | [Orbit source repository](https://github.com/ebk1996/nova-fleet-orbit) · [Cloudflare Pages preview](https://orbit-dcx.pages.dev/) |
| ChatBee AI | AI chat/voice application source and separate Cloudflare static frontend build | [Application source](https://github.com/ebk1996/chatbee_ai) · [Frontend build](https://github.com/ebk1996/chat-gpt-enhanced-main-build) |

| BlockGrid 3D | Visual voxel/block-grid website builder prototype | [HTML prototype](./blockgrid_3d_voxel_website_builder.html) |
| CubeCrafted | Tactical craftsmanship builder prototype | [HTML prototype](./cubecrafted_tactical_craftsmanship_edition.html) |
| VoxelOps Studio | Full-stack 3D DevOps interface prototype | [HTML prototype](./voxelops_studio_full_stack_3d_devops_ui.html) |
| GridCraft | CSS Grid layout builder prototype | [KubeOps source](https://github.com/ebk1996/KubeOps/blob/main/gridcraft_blueprint_layout_systems_edition.html) |
| StackWeb | Elevation/z-index web builder | [Fleet tool](https://fleet.novacode.win/stackweb/) · [KubeOps source bundle](https://github.com/ebk1996/KubeOps/blob/main/voxel-web-builders-suite.zip) |
| DOMBlocks | Semantic HTML5 AST inspector | [Fleet tool](https://fleet.novacode.win/domblocks/) · [KubeOps source bundle](https://github.com/ebk1996/KubeOps/blob/main/voxel-web-builders-suite.zip) |
| FOX Runtime | Runtime source snapshot | [fox-runtime.zip](./fox-runtime.zip) |
| Flint | Runtime MVP source snapshot | [flint-runtime-mvp.zip](./flint-runtime-mvp.zip) |
| Pulse Boot | Lazy hydration bootstrap | [pulse-boot.zip](./pulse-boot.zip) |
| Pulse DOM | Reactive DOM primitives | [pulse-dom.zip](./pulse-dom.zip) |
| Pulse Frame | Streamed HTML shell and RPC prototype | [pulse-frame.zip](./pulse-frame.zip) |
| Pulse Editor Engine | Text buffer and editor primitives | [pulse-editor-engine.zip](./pulse-editor-engine.zip) |
| Pulse Plugin Host | Capability-mediated plugin host prototype | [pulse-editor-plugin-host.zip](./pulse-editor-plugin-host.zip) |
| Pulse Workspace Daemon | Workspace session and diagnostics prototype | [pulse-editor-workspace-daemon.zip](./pulse-editor-workspace-daemon.zip) |
| PulseForge LLM | LoRA training and evaluation snapshots | [pulse-forge-llm.zip](./pulse-forge-llm.zip) · [duplicate snapshots](./) |
| Pulse docs | Setup and usage snapshots | [pulse-docs.zip](./pulse-docs.zip) · [pulse-editor-docs.zip](./pulse-editor-docs.zip) |
| Nightjar | Live-build helper | [build-nightjar.sh](./build-nightjar.sh) |
| Emberdeck | Cluster add-on helper | [emberdeck-addons.sh](./emberdeck-addons.sh) |
| iBox | VM/image tooling snapshot | [iBox.zip](./iBox.zip) |
| NOVA bundle | Consolidated NOVA source/resource snapshot | [nova-bundle.zip](./nova-bundle.zip) |
| NOVA Pulse cluster | Cluster-related source snapshot | [nova-pulse-cluster.zip](./nova-pulse-cluster.zip) |
| NOVA web master | Web workspace snapshot | [novacode.win-master.zip](./novacode.win-master.zip) |
| Outage ticket API | API prototype/source snapshot | [outage-ticket-api.zip](./outage-ticket-api.zip) |
| CPS Labs interview pack | Lab and interview resources | [cps-labs-interview-lab-pack.zip](./cps-labs-interview-lab-pack.zip) |

## How NOVA teams should use this repository

1. Identify the owning product repository before integrating a resource.
2. Inspect archive contents and license notices before extracting or executing anything.
3. Move maintained source into a clear, documented project layout in the owning repository; avoid making this depot a runtime dependency.
4. Add a reproducible build, tests, security checks, and release workflow in the owning repository.
5. Link to a published release or verified live product only after it exists. A ZIP is not, by itself, an installer or validated release.
6. Keep Fleet catalog status aligned with the actual state: prototype, source available, buildable, release published, or installation verified.

## NOVA companion platform integrations

- [Orbit Studio setup and source](https://github.com/ebk1996/nova-fleet-orbit) — the browser workspace is a companion to the original NOVA Orbit app; its configured Edge Worker source is tracked separately.
- [KubeOps setup guide](https://github.com/ebk1996/KubeOps/blob/main/README.md) — the visual builder collection and its five integrated Fleet tools.
- [ChatBee application source](https://github.com/ebk1996/chatbee_ai) and [Cloudflare frontend build](https://github.com/ebk1996/chat-gpt-enhanced-main-build) — keep the static frontend distinct from its Express API/backend.
- [NOVA integration map](https://github.com/ebk1996/nova-fleet/blob/main/docs/PLATFORM_CLONE_INTEGRATION.md) — canonical product-to-repository links and integration boundaries.

## Working with StackBlitz

StackBlitz can open compatible public GitHub repositories using its GitHub importer. For example, use https://stackblitz.com/github/OWNER/REPOSITORY. The importer is intended for supported web projects (typically those with package.json); arbitrary archives, shell scripts, OS images, and HTML-only bundles are not guaranteed to run there.

- [Open StackBlitz](https://stackblitz.com/)
- [Importing projects from GitHub](https://developer.stackblitz.com/guides/user-guide/importing-projects)
- [Open GitHub repositories in StackBlitz](https://developer.stackblitz.com/guides/integration/open-from-github)

## Validation and safety

GitHub Actions inventories ZIP members, rejects path traversal entries, and produces a non-executable inspection artifact. It does not run code contained in archives. Product repositories remain responsible for language-specific tests, dependency review, builds, and release signing.

## Contribution standards

- Use descriptive filenames and keep one authoritative copy of each maintained source package.
- Include a README, license information, version/source provenance, and checksums for distributable archives.
- Never commit credentials, private keys, kubeconfigs, pull secrets, customer data, or generated secrets.
- Prefer small, reviewable pull requests with validation evidence.
