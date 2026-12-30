# SETH-OS Plasma — Development VM Bootstrap Design

## Intent

Prepare a repeatable, safe development environment inside the user's Kubuntu VirtualBox guest for work on SETH-OS Plasma. The Windows host must remain unchanged. The VM bootstrap must install development and ISO-inspection utilities only; it must not build an ISO, repartition disks, install a desktop environment, or add an unverified ISO builder.

## Goals

- Provide one reviewed, repeatable bootstrap script for a Kubuntu/Ubuntu-family guest.
- Verify the guest OS and architecture before making changes.
- Install a minimal set of standard development, image-inspection and test utilities from the configured Ubuntu repositories.
- Support a dry-run mode and clear failure messages.
- Keep the source repository and generated build output separate.
- Record that the ISO builder is a later decision, after the exact base release and its support are verified.

## Non-goals

- No changes to Windows or the host machine.
- No SETH-OS ISO construction in this phase.
- No installation of XFCE alongside Kubuntu's KDE desktop.
- No custom kernel, bootloader or repository changes.
- No automatic installation of Cubic or third-party packages.

## Approaches considered

1. Manual package-by-package setup: transparent but easy to omit tools and hard to repeat.
2. One idempotent bootstrap script (chosen): repeatable, auditable, dry-runnable, and stored in GitHub; user runs it only inside the VM.
3. Container-only build environment: useful later for reproducibility, but adds complexity before the first VM is validated.

## Design

The script checks /etc/os-release for Ubuntu-family identity and dpkg architecture for amd64. It requires sudo access, supports --dry-run, runs apt-get update, and installs only common tools: Git, curl, wget, certificates, build tools, Python tooling, ISO/filesystem inspection utilities, rsync, and QEMU/OVMF for later virtual-machine testing. It does not choose an ISO customization tool. A separate static validation script and GitHub Actions job check shell syntax, dry-run behavior where feasible, and required safety guards.

## Constraints and safety

- User must run the script inside the Kubuntu guest, never in Windows PowerShell or CMD.
- No destructive disk commands are included.
- No sudo command is run by GitHub Actions.
- A VM snapshot should be taken before bootstrap.
- The script must fail closed on unsupported distributions or architectures.

## Success criteria

- Static checks pass in GitHub Actions.
- Script clearly identifies the target guest and packages.
- Dry-run prints intended commands without invoking apt or sudo.
- Real package installation remains unclaimed until the user runs it in their VM and reports the result.
