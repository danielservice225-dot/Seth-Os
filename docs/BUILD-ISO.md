# Building the first SETH-OS ISO

## Purpose

This document describes the intended process. It is not a claim that an ISO has already been built.

## Before starting

- Confirm the exact Ubuntu/Kubuntu LTS release.
- Download the official 64-bit desktop ISO.
- Verify the published checksum.
- Install the base system in a VirtualBox VM and confirm networking.
- Check that the Cubic release supports the selected Ubuntu base.

## Build outline

1. Install Cubic using its official instructions for the selected Ubuntu release.
2. Create a new Cubic project and select the verified base ISO.
3. Apply the SETH-OS package list and branding assets.
4. Make only documented configuration changes.
5. Generate the ISO and record its checksum.
6. Boot the ISO in a clean VirtualBox VM.
7. Test the live session and run the installer on a disposable virtual disk.
8. Reboot the installed system and test networking and updates.

## Required acceptance tests

- ISO boots without errors.
- Live desktop starts and keyboard layout is correct.
- Network connection works.
- Installer completes on a virtual disk.
- Installed system reboots successfully.
- Package manager and security updates work.
- No personal information or secrets are included.

## Important

Cubic's interface and supported Ubuntu releases can change. Follow the official Cubic documentation for the installed version. Do not copy commands intended for another Ubuntu release without checking them first.
