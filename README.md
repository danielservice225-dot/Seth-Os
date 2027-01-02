# SETH-OS

**SETH-OS** is an independent Linux distribution project designed in Côte d’Ivoire for users worldwide, with particular attention to practical needs in Africa.

## Product vision

SETH-OS reuses a maintained Ubuntu LTS base and upstream Linux components, then adds its own identity, desktop configuration, applications, tools and installation images.

- Audience: general users worldwide; students, families, professionals and developers.
- Initial architecture: x86_64 / AMD64.
- First desktop: **KDE Plasma 6**, built from a maintained Ubuntu LTS source image.
- Future expansion: optional productivity, education and developer application bundles.
- Languages: French-first initially, with reviewed translations over time.
- AI: optional hybrid assistant with local and online engines; local AI depends on hardware.
- Build and testing: reproducible ISO workflow; VirtualBox first, then physical hardware.

## Product principles

1. Accessible performance, measured on real devices rather than promised.
2. Offline usefulness through selected documentation and learning resources.
3. Privacy by default; no personal files sent to AI without explicit action.
4. Recoverability through maintained tools and tested restore procedures.
5. Maintainability through upstream security updates.
6. Honest releases with documented test results.

## Planned differentiators

- Original SETH-OS identity, welcome experience and Plasma configuration.
- Curated software installation and system settings.
- SETHIA assistant with optional local/online providers; the first model setup and safety specification are in progress.
- Offline resources, local-network sharing, diagnostics and recovery.
- French-first documentation and gradual language expansion.

These are product goals, not claims that all features are implemented. See [architecture](docs/ARCHITECTURE.md), [feasibility](docs/FEASIBILITY.md) and [roadmap](docs/ROADMAP.md).

## Current status

Development foundation and first KDE Plasma ISO workflow are being prepared. **No SETH-OS ISO has yet been built or tested.**

## First release scope

The first milestone is a bootable and installable SETH-OS KDE Plasma prototype, built from a maintained Ubuntu LTS source image, with SETH-OS branding, a French welcome page and a curated additive package set. SETHIA remains optional and is not bundled with model weights; its first model/runtime setup is being prepared separately after the base image work.
