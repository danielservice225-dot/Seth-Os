# SETH-OS — Distribution Architecture

## 1. Product goal

Build an accessible Linux distribution designed in Côte d’Ivoire for users worldwide, with special attention to older computers and practical offline use. The initial release targets x86_64 / AMD64 PCs.

## 2. Engineering strategy

SETH-OS is a customized distribution, not a new kernel or a new Linux-from-scratch system. It reuses a supported Ubuntu LTS base, the upstream Linux kernel, existing drivers, package repositories and mature desktop components. SETH-OS engineering focuses on integration, defaults, original applications, visual identity, offline workflows, testing and release engineering.

This reduces development and security-maintenance risk. The exact Ubuntu LTS point release and ISO must be selected only after checking current support, hardware compatibility, desktop availability and image-building-tool support. Do not assume a release or Cubic compatibility without evidence.

## 3. Editions

### SETH-OS Lite — first development priority

- XFCE desktop, using supported packages from the selected base.
- Conservative startup services and a modest default application set.
- Accessibility and usability prioritized over visual effects.
- Performance measured on low-resource virtual machines and real older PCs.
- 2 GB RAM is an experimental minimum target, not a guaranteed comfortable experience. 4 GB or more is the initial practical recommendation pending tests.

### SETH-OS Standard — later milestone

- KDE Plasma desktop.
- Richer desktop configuration and optional productivity/development applications.
- Shares SETH-OS branding, documentation, package policy and common tools with Lite.
- Developed after the Lite build and release process is reproducible.

Do not install both desktop environments into one release image by default. Separate editions reduce package overlap and testing ambiguity.

## 4. Core platform

| Layer | Planned technology | Notes |
|---|---|---|
| Base | Supported Ubuntu LTS | Pin exact ISO before build |
| Kernel and drivers | Upstream Ubuntu-supported Linux kernel and drivers | No custom kernel in first release |
| Lite desktop | XFCE | First priority |
| Standard desktop | KDE Plasma | Later edition |
| System packages | APT | Keep official security repositories |
| Optional desktop apps | Flatpak where justified | Avoid duplicate apps and oversized image |
| Custom UI | Qt/QML and C++ where useful | Do not rewrite standard desktop tools unnecessarily |
| Automation | Bash and Python | Reviewed scripts; least privilege |
| ISO | Cubic or another compatible builder | Validate against chosen base before relying on it |
| Tests | VirtualBox, then physical PCs | Record exact hardware and outcomes |

## 5. SETH AI architecture

SETH AI is a planned optional assistant, not a dependency required to boot or use the OS.

- **Local provider:** a locally installed inference runtime such as llama.cpp, with a model selected for the device's RAM, CPU and storage.
- **Online provider:** an explicitly configured remote AI service accessed through a provider adapter.
- **Common interface:** one user interface and provider-selection layer; clearly show whether a request is local or remote.
- **Privacy:** never upload files, clipboard contents or diagnostic bundles without a clear user action and consent.
- **Fallback:** if Internet is unavailable, online requests fail clearly; local mode is offered only when a compatible model is installed.
- **Resource control:** do not automatically download large models or start heavy inference on low-memory machines.

A 2 GB RAM PC must not be promised a useful modern local LLM experience. Local AI is an optional capability for compatible hardware; online AI requires connectivity and a service account or endpoint.

## 6. Offline and accessibility services

Potential modules, introduced incrementally:

1. Curated offline documentation and educational resources with licensing checks.
2. Local-network file transfer with explicit receiving-device approval.
3. Hardware and connectivity diagnostics that explain findings before suggesting changes.
4. Backup and recovery using established tools, with restoration tests.
5. French-first interface and documentation; additional language packs only when translations are reviewed.

## 7. Security and maintenance

- Keep supported security repositories enabled.
- Prefer signed upstream packages and trusted sources.
- Avoid custom kernel, bootloader or authentication changes in early releases.
- Keep AI network access optional and transparent.
- Do not run repair commands with administrator privileges without user confirmation.
- Publish supported base version, update policy, known issues and end-of-support dates.
- Respect upstream licenses and trademark requirements.

## 8. Release acceptance

An ISO is not a release simply because it was generated. At minimum, the release candidate must:

1. Pass ISO integrity verification.
2. Boot into a live session in a clean VirtualBox VM.
3. Show correct keyboard, display and network behavior.
4. Install onto a disposable virtual disk.
5. Reboot successfully from the installed disk.
6. Complete package and security updates.
7. Pass a documented smoke-test checklist.
8. Have its base ISO, package manifest, builder version, checksum and test results recorded.

Physical hardware compatibility must be described only for devices actually tested.
