# SETH-OS Development Workflow

## Working model

GitHub is the source of truth for scripts, manifests, branding, documentation and automated checks. The Kubuntu virtual machine is the development/build workstation. Windows remains unchanged.

## Development VM

The first build environment targets Kubuntu 26.04 LTS amd64. Suggested profile on a 16 GB host:

- RAM: 6 GB (reduce to 4 GB if Windows becomes slow)
- CPU: 2 virtual CPUs
- Disk: 60 GB dynamically allocated; more free space is useful for ISO work
- Network: NAT
- Display: VMSVGA, 128 MB video memory; 3D acceleration initially disabled
- Snapshot: take one after a clean Kubuntu install and another after the development tools are verified

Kubuntu is not the SETH-OS Plasma image. Keep KDE in this VM. The SETH-OS ISO is built separately from the official Kubuntu 26.04 LTS amd64 image, which already includes KDE Plasma.

## Prepare the guest

Clone the repository and use the dedicated scripts:

```bash
git clone https://github.com/danielservice225-dot/Seth-Os.git
cd Seth-Os
git switch work/virtualbox-dev-environment
bash tools/check-bootstrap.sh
bash tools/check-plasma-config.sh
bash tools/bootstrap-dev.sh
bash tools/install-cubic-builder.sh
```

The bootstrap installs common development and ISO inspection tools. The Cubic setup script separately checks Kubuntu 26.04, amd64 and free space before adding the Cubic release PPA. Run these scripts only inside the Linux guest.

## Build the Plasma image

Follow [the first ISO build guide](BUILD-ISO.md). The build workspace and generated ISO must remain outside the Git repository. Use the Kubuntu 26.04 LTS amd64 ISO as the source, and use Cubic's customization terminal to run the version-controlled `tools/customize-plasma-chroot.sh` script.

## Validation

- Run all repository scripts and GitHub Actions checks.
- Verify the source ISO checksum before customization.
- Record the exact SETH-OS branch and commit used.
- Verify the generated ISO checksum.
- Boot and install only in a separate disposable VirtualBox VM.
- Record actual results in `iso/RELEASE-CHECKLIST.md`.

Never mark a milestone complete based only on a script existing or a workflow passing. Physical hardware, low-memory performance, AI, offline library and recovery features remain unvalidated until tested.

## Safety

- Do not repartition or install SETH-OS on the Windows host during early development.
- Keep the original source ISO unchanged.
- Do not remove essential packages or security repositories to reduce image size.
- Do not run unreviewed scripts as root. The Cubic customization script is specifically intended for Cubic's root chroot terminal.
- Keep passwords, API keys, personal documents and private model data out of the ISO and Git repository.
- Keep the AI engine optional and disabled unless a user explicitly configures it.
