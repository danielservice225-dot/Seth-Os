# SETH-OS Development Workflow

## Working model

Use GitHub for source, documentation and reproducible configuration. Use the Kubuntu Linux virtual machine for development. Keep the Windows host unchanged.

## Development VM

The first VM is a development workstation, not the final SETH-OS image. The current setup uses the user's Kubuntu ISO inside VirtualBox. Before installing development tools, verify the guest boots correctly, has Internet access, and has sufficient free disk space.

Suggested initial VM profile on a 16 GB host:

- RAM: 6 GB (reduce to 4 GB if Windows becomes slow)
- CPU: 2 virtual CPUs
- Disk: 60 GB dynamically allocated
- Network: NAT
- Display: VMSVGA, 128 MB video memory; start with 3D acceleration disabled
- Take a VirtualBox snapshot after the clean Kubuntu installation and before running the bootstrap script

Do not install XFCE into the development VM merely to create the Lite edition. The VM may keep KDE Plasma; XFCE will be selected in the separate SETH-OS Lite image configuration.

## Bootstrap

After Kubuntu is installed and the desktop, network and storage have been verified:

1. Clone the SETH-OS repository inside the Linux guest.
2. Review tools/bootstrap-dev.sh before running it.
3. Run the static checks: bash tools/check-bootstrap.sh
4. Run the bootstrap only inside the Kubuntu guest: bash tools/bootstrap-dev.sh
5. The script accepts --dry-run to display commands without installing packages.
6. Record the output and installed tool versions.

The bootstrap installs common development, scripting, ISO-inspection and QEMU utilities from the guest's configured Ubuntu repositories. It does not install an ISO builder, change package repositories, install XFCE, repartition disks, or build an ISO.

## ISO builder decision

Select an ISO customization/build tool only after confirming:
- the exact Kubuntu/Ubuntu release and point version;
- its official support lifecycle;
- the builder's documented compatibility with that release;
- the builder's installation source and maintenance status.

Do not assume Cubic supports a release until that compatibility is verified.

## Development sequence

1. Confirm the guest release, architecture, checksum of the original ISO and available disk space.
2. Verify boot, networking, display and VirtualBox snapshots.
3. Run the reviewed development bootstrap.
4. Choose and document a compatible ISO builder.
5. Keep package manifests, branding and scripts under version control.
6. Build in a separate workspace, never over the source repository.
7. Test a future Lite image in a separate disposable VM.
8. Record exact steps and outcomes before changing the build.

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
├── tools/
├── docs/
└── iso/
```

The ISO builder's project directory must remain separate from the Git source repository.

## Evidence

Record the guest OS release, architecture, original ISO filename and checksum, VirtualBox profile, bootstrap output, tool versions, builder version, package manifest, build date, output ISO checksum and test outcomes. An ISO is not validated until its live session and installation both pass.
