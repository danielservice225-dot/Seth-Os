# SETH-OS

SETH-OS is an experimental operating-system project developed from the ground up as a learning and engineering project.

## Initial target

- **Architecture:** x86_64 (64-bit)
- **Development host:** Windows 11
- **Build and test environment:** Ubuntu in VirtualBox
- **Source control and CI:** GitHub

The first milestone is a reproducible development environment and a minimal bootable kernel. Hardware support, process management, memory management, filesystems and a graphical interface will be added incrementally.

## Project structure

- `boot/` — boot protocol and bootloader configuration
- `kernel/` — kernel entry point and core subsystems
- `arch/x86_64/` — architecture-specific code
- `drivers/` — device drivers
- `memory/` — physical and virtual memory management
- `process/` — tasks, threads and scheduling
- `filesystem/` — filesystem interfaces and implementations
- `gui/` — future graphical subsystem
- `docs/` — architecture and development documentation
- `.github/workflows/` — automated checks

## Status

**Milestone 0 — repository scaffold.** This repository currently contains the project plan and directory structure. No bootable kernel is claimed yet.

See [docs/ROADMAP.md](docs/ROADMAP.md) for the planned milestones and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for initial design decisions.

## Development principles

1. Keep each subsystem small and documented.
2. Prefer testable changes and reproducible builds.
3. Never claim hardware or emulator support until it has been tested.
4. Keep experimental features separate from stable milestones.
