# SETH-OS

**SETH-OS** is a user-friendly Linux distribution project designed in Côte d’Ivoire for users worldwide, with particular attention to practical needs in Africa. Its goal is to make computing accessible on older and newer 64-bit PCs.

## Product vision

SETH-OS will be a customized Linux distribution, not a kernel written from scratch. It will reuse a maintained Ubuntu LTS base and upstream Linux components, then add its own identity, desktop configurations, applications, tools and installation images.

- **Audience:** general users worldwide; students, families, professionals and developers.
- **Initial CPU architecture:** x86_64 / AMD64.
- **Base:** a supported Ubuntu LTS release, pinned only after compatibility checks.
- **Lite edition:** XFCE, optimized for modest hardware.
- **Standard edition:** KDE Plasma, for systems with more resources.
- **Languages:** French-first initially; additional languages added with verified translations.
- **AI:** optional hybrid assistant with online and local engines; local AI availability depends on hardware.
- **Build and testing:** reproducible ISO workflow; VirtualBox first, then physical hardware.

## Product principles

1. **Accessible performance:** keep the Lite edition lean; do not promise smooth operation on every 2 GB PC until real hardware tests pass.
2. **Offline usefulness:** provide selected documentation, educational resources and local file-sharing features that do not require Internet access.
3. **Privacy by default:** no personal files sent to an AI service without explicit user action; connected AI can be disabled.
4. **Recoverability:** investigate tested backup and recovery tools before developing custom recovery mechanisms.
5. **Maintainability:** preserve upstream security updates and avoid unnecessary forks of core components.
6. **Honest releases:** publish only features and hardware compatibility that have actually been tested.

## Planned differentiators

- SETH-OS identity, welcome experience and curated settings.
- Lightweight and full desktop editions sharing common SETH-OS components.
- Software discovery and installation using maintained package technologies.
- SETH AI with separate local and online providers, user-controlled permissions and clear status.
- Offline resources, local-network sharing, diagnostics and recovery workflows.
- French-first documentation and gradual, community-reviewed language expansion.

These are product goals, not claims that the features already exist. See [the feasibility assessment](docs/FEASIBILITY.md) and [roadmap](docs/ROADMAP.md).

## Repository structure

- `docs/` — architecture, feasibility, roadmap, build and release documentation
- `branding/` — visual identity and desktop customization assets
- `packages/` — package selection and default application list
- `iso/` — ISO build notes, validation and release checklists
- `.github/workflows/` — automated repository checks

Legacy kernel-development folders are retained temporarily for history and do not define the distribution release plan.

## Current status

**Planning and foundation stage.** No SETH-OS ISO has been built or tested. No custom desktop application or AI integration is yet claimed as implemented.

## First release scope

The first milestone is a bootable and installable Lite prototype with a small, maintained application set. AI, offline library, recovery and the Standard edition will follow only after the base image passes its tests.
