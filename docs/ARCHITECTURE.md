# SETH-OS — Distribution Architecture

## Product goal

Build an accessible Linux distribution designed in Côte d’Ivoire for users worldwide, with attention to practical needs and older computers. Initial target: x86_64 / AMD64.

## Engineering strategy

SETH-OS is a customized distribution, not a new kernel. It reuses a supported Ubuntu LTS base, upstream Linux, drivers, repositories and mature desktop components. Engineering focuses on integration, defaults, original applications, visual identity, offline workflows, testing and release engineering.

## First desktop: SETH-OS Plasma

- KDE Plasma desktop, using the official Kubuntu image as the base.
- Original SETH-OS wallpaper, welcome page and French-first defaults.
- Curated package selection; do not install a second desktop environment.
- Keep upstream Plasma and security updates intact.
- Measure RAM, boot time and disk use in VirtualBox and on physical PCs.
- Initial practical target: 4 GB RAM or more, subject to tests; do not promise a comfortable Plasma experience on 2 GB.

A later expanded edition can add productivity, education and developer application bundles while retaining the same Plasma base.

## Core platform

| Layer | Technology | Notes |
|---|---|---|
| Base | Supported Ubuntu LTS / Kubuntu | Pin exact ISO and verify checksum |
| Kernel and drivers | Ubuntu-supported Linux | No custom kernel in first release |
| Desktop | KDE Plasma | First prototype |
| Packages | APT | Keep official security repositories |
| Optional apps | Flatpak where justified | Avoid duplicate applications |
| Custom UI | Qt/QML and C++ where useful | Reuse KDE components |
| Automation | Bash and Python | Reviewed scripts |
| ISO | Cubic | Validate actual build and boot |
| Tests | VirtualBox, then physical PCs | Record outcomes |

## SETH AI

SETH AI is a planned optional assistant, not a boot dependency.

- Local inference runtime with models selected for device resources.
- Online provider configured explicitly by the user.
- Clear local/remote status and user permissions.
- No file, clipboard or diagnostic upload without explicit consent.
- No automatic model downloads or heavy inference on low-memory machines.

## Offline and accessibility services

Potential staged modules: licensed offline learning resources, local-network sharing with approval, read-only diagnostics, tested backup/recovery and reviewed language packs.

## Security and maintenance

- Keep signed upstream security repositories enabled.
- Avoid custom kernel, bootloader or authentication changes in early releases.
- Keep AI network access optional and transparent.
- Document supported base, update policy, known issues and support dates.

## Release acceptance

An ISO is not a release just because it was generated. It must pass integrity verification, live boot, keyboard/display/network checks, installation to a disposable virtual disk, reboot, package updates and documented smoke tests. Hardware claims require physical-device tests.
