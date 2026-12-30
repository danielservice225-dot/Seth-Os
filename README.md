# SETH-OS

**SETH-OS** is a user-friendly Linux distribution project designed in Côte d’Ivoire. Its goal is to provide an accessible desktop system for students, families, professionals and developers.

## Project direction

SETH-OS is a customized Linux distribution, not a kernel written from scratch. It will reuse a maintained Ubuntu LTS base and Linux kernel, then add its own identity, desktop configuration, applications, documentation and installation image.

- **Base:** Ubuntu LTS (the exact release will be pinned before the first ISO build)
- **Desktop:** KDE Plasma
- **Architecture:** x86_64 (64-bit) for the first release
- **Primary language:** French, with multilingual support where practical
- **ISO tooling:** Cubic, subject to compatibility checks with the selected base
- **Testing:** VirtualBox first; physical hardware only after VM validation

## What makes SETH-OS its own distribution?

- SETH-OS name, logo, wallpapers, boot artwork and visual identity
- A carefully selected set of applications for everyday use and learning
- French-first defaults and accessible documentation
- A reproducible build process and a tested installable ISO
- A clear update and maintenance policy

The project will reuse Ubuntu and upstream Linux components responsibly. It will not claim to have created the Linux kernel.

## Repository structure

- `docs/` — architecture, roadmap, build and release documentation
- `branding/` — visual identity and desktop customization assets
- `packages/` — package selection and default application list
- `iso/` — ISO build notes, validation and release checklists
- `.github/workflows/` — automated repository checks

Legacy kernel-development folders are retained temporarily for history and will not define the distribution's release plan.

## Status

**Foundation stage.** The repository has been redirected toward a custom Ubuntu-based distribution. No SETH-OS ISO has been built or tested yet.

See [the roadmap](docs/ROADMAP.md), [architecture](docs/ARCHITECTURE.md), and [ISO build guide](docs/BUILD-ISO.md).

## Project principles

1. Prefer stable, maintained upstream components over reinventing them.
2. Keep the system accessible and usable on ordinary 64-bit PCs.
3. Build and test in a virtual machine before recommending installation.
4. Respect upstream licenses, trademarks and security updates.
5. Report only tests that have actually been run.
