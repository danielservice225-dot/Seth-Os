# SETH-OS Development Workflow

## Working model

Use GitHub for source, documentation and reproducible configuration. Use a Linux virtual machine for building and testing images. Keep the Windows host unchanged during early development.

## First environment

The first VM is a development workstation, not the final SETH-OS image. Choose a supported 64-bit Ubuntu-family environment only after checking the exact release and ISO-builder compatibility. Do not download or install an unverified release based on an assumed version number.

Suggested initial VM profile on a 16 GB host:

- RAM: 4–6 GB
- CPU: 2 virtual CPUs
- Disk: 60 GB dynamically allocated
- Network: NAT
- Display: VMSVGA; start with 3D acceleration disabled
- Take a snapshot before installing build tools or making major changes

Adjust these values if the host has different resources. Avoid running multiple VMs simultaneously.

## Development sequence

1. Confirm the selected base release, support lifecycle and official checksum.
2. Install the development VM and verify boot, network and free disk space.
3. Record the VM configuration and base ISO details.
4. Install Git and the selected ISO builder using its current official instructions.
5. Check that the builder explicitly supports the selected base release.
6. Keep package manifests, branding and scripts under version control.
7. Build the first Lite ISO in a separate build workspace.
8. Test the live image and installation in a separate disposable VM.
9. Record results before changing the build.

## Safety

- Do not repartition or install SETH-OS on the Windows host during early development.
- Keep the original base ISO unchanged and verify its checksum.
- Do not remove essential packages or security repositories to reduce image size.
- Do not run unreviewed scripts as root.
- Take VM snapshots before significant changes.
- Keep passwords, API keys, personal documents and private model data out of the ISO and Git repository.
- Treat remote AI endpoints and downloaded models as external dependencies requiring review.

## Repository and build separation

Keep reproducible source files in Git. Keep generated ISO files, temporary build trees and VM disks outside the source tree unless there is a specific release-artifact workflow. A suggested source layout is:

```text
SETH-OS/
├── branding/
├── packages/
├── system/
├── apps/
├── ai/
├── offline/
├── languages/
├── tests/
├── docs/
└── iso/
```

The Cubic project directory (or equivalent builder workspace) should remain separate from the Git source repository.

## Evidence

Record the base ISO filename and checksum, builder version, package manifest, build date, output ISO checksum, VM configuration and test outcomes. An ISO is not validated until its live session and installation both pass.
