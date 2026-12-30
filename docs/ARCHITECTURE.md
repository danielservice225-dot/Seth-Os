# SETH-OS — Distribution Architecture

## 1. Product goal

Build a French-first, easy-to-use Linux distribution designed in Côte d’Ivoire for students, families, professionals and developers. The first target is ordinary x86_64 (64-bit) personal computers.

## 2. Technical strategy

SETH-OS will be a **customized Ubuntu LTS-based distribution**. It will reuse the upstream Linux kernel, Ubuntu package repositories and established system components. The project will focus its own engineering effort on integration, defaults, visual identity, application selection, documentation, testing and release engineering.

This is deliberately not a from-scratch kernel project. Reusing maintained components reduces complexity and makes security updates and long-term maintenance more realistic.

## 3. Initial platform

| Area | Direction |
|---|---|
| Base system | Ubuntu LTS; exact point release to be pinned before image build |
| Desktop | KDE Plasma |
| CPU architecture | x86_64 / AMD64 |
| Main language | French |
| Other languages | Keep upstream language support available |
| Image creation | Cubic, after compatibility validation |
| Virtual testing | VirtualBox |
| Source control | GitHub |

Prefer a Kubuntu base image if it is the most reliable way to obtain the required KDE Plasma desktop and Cubic compatibility. Do not mix repositories or upgrade paths casually.

## 4. Product layers

1. **Ubuntu base** — kernel, init system, drivers, package management and security updates.
2. **Desktop layer** — KDE Plasma configuration, accessibility, default settings and appearance.
3. **SETH-OS identity** — name, logo, wallpapers, icons, boot artwork and installer presentation where supported.
4. **Application set** — a small, useful selection for web, documents, media, settings and development.
5. **Image and installer** — reproducible ISO creation and installation testing.
6. **Maintenance** — update policy, release notes, known issues and supported hardware documentation.

## 5. Design and maintenance rules

- Keep Ubuntu security updates available; do not disable security repositories.
- Avoid replacing core system components without a documented reason.
- Do not add third-party repositories unless their maintenance and trust are assessed.
- Prefer upstream packages and configuration over custom patches.
- Keep the default application set modest so the ISO remains practical.
- Test boot, live session, installation, networking, audio, display and updates in a VM.
- Do not claim compatibility with physical hardware that has not been tested.
- Respect Ubuntu, KDE and other upstream licenses and trademark policies.

## 6. Release definition

A release is not complete merely because an ISO file exists. It must boot in VirtualBox, reach the desktop, install successfully to a virtual disk, reboot from the installed disk, connect to a network and complete a package update. Record the exact base release, package list, build steps, checksum and test results.
