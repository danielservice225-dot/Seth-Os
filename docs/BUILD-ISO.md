# Building the first SETH-OS ISO

## Purpose

This guide describes the intended process for the first Lite prototype. It is not a claim that an ISO has already been built.

## Before starting

- Select a supported Ubuntu LTS base and verify its official 64-bit ISO checksum.
- Confirm that the chosen ISO builder supports that exact base release.
- Install and test the development VM.
- Prepare a reviewed package manifest and original SETH-OS branding assets.
- Keep a clean copy of the base ISO.

## First image scope

The first image should remain deliberately small:

- XFCE desktop and essential system utilities.
- French-first defaults and accessibility basics.
- A restrained set of browser, document, archive and media applications.
- SETH-OS branding and welcome information.
- Official security updates retained.

Do not add the AI runtime, large language models, optional KDE desktop, or every planned feature to the first ISO. Those should be installed or tested as later, optional components.

## Build outline

1. Install the selected builder according to its current official instructions.
2. Create a project using the verified base ISO.
3. Apply the package manifest and reviewed branding.
4. Make documented configuration changes only.
5. Generate the ISO and record its checksum.
6. Boot it in a clean VirtualBox VM.
7. Test the live session and install onto a disposable virtual disk.
8. Reboot the installed system and test networking and updates.

## Required acceptance tests

- ISO checksum and file integrity verified.
- Live session boots without critical errors.
- Keyboard, display and network work in the VM.
- Installer completes on a disposable virtual disk.
- Installed system reboots successfully.
- Package manager and security updates work.
- No secrets or personal data are included.
- Known limitations are recorded.

## Important

Builder interfaces and supported Ubuntu releases change. Verify compatibility before choosing a release or following installation commands. Do not copy commands intended for a different base version.
