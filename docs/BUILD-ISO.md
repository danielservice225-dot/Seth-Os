# Building the first SETH-OS Plasma ISO

## Selected first-build path

The first prototype targets **Kubuntu 26.04 LTS amd64** as its source image. Kubuntu already provides KDE Plasma, which avoids installing and removing two desktop environments in the same image.

The Kubuntu 26.04 installation in VirtualBox is the **development workstation only**. Do not use its installed filesystem as the SETH-OS image, and do not remove KDE from that VM.

Cubic is the selected graphical ISO customizer. Its upstream project publishes a 26.04 package through its release PPA. Compatibility must still be verified by completing the actual build and boot tests; repository checks do not prove that an ISO works.

## Required inputs

- Kubuntu 26.04 LTS amd64 installed in the development VM.
- At least 45 GB free in the VM home filesystem; 60 GB or more is preferred.
- Official Kubuntu 26.04 LTS amd64 desktop ISO.
- Verified SHA-256 checksum for that source ISO.
- SETH-OS source branch: `work/virtualbox-dev-environment`.

Do not substitute Kubuntu 26.10 or an unverified daily image for this pinned first prototype.

## Prepare the Kubuntu development VM

From the repository root, run:

```bash
bash tools/check-bootstrap.sh
bash tools/check-plasma-config.sh
bash tools/install-cubic-builder.sh
```

The builder setup script checks the guest release, architecture and available disk space before adding the Cubic release PPA and installing Cubic. It changes packages only inside the Kubuntu guest. It does not touch Windows or create partitions.

## Create the Cubic project

1. Download the official **Kubuntu 26.04 LTS amd64** desktop ISO and verify its published SHA-256 checksum.
2. Launch Cubic from the Kubuntu application menu.
3. Create a new project in a directory with at least 45 GB free, outside the Git repository.
4. Select the Kubuntu ISO as the original image.
5. Let Cubic extract the original image.
6. In Cubic's customization terminal, run:

```bash
apt-get update
apt-get install -y git ca-certificates
git clone --depth 1 --branch work/virtualbox-dev-environment https://github.com/danielservice225-dot/Seth-Os.git /tmp/seth-os
bash /tmp/seth-os/tools/customize-plasma-chroot.sh
```

The customization script is intended for Cubic's root chroot terminal. It checks the Ubuntu release and architecture, installs the reviewed additive package manifest, downloads and validates the SETH-OS photorealistic 4K still image, builds and installs the upstream Plasma 6 Smart Video Wallpaper Reborn plugin from a pinned source commit, downloads and decodes the generated SETH-OS savanna MP4, adds the still image to SDDM and Calamares, adds the French welcome page, and changes the human-readable system identity to SETH-OS. It preserves `ID=ubuntu` for APT and package compatibility, keeps upstream drivers and security repositories, and does not replace the kernel or bootloader.

At the first KDE Plasma login, a one-time autostart applies the SETH-OS color scheme, Papirus Dark icons, native Breeze controls, KWin blur and the animated SETH-OS savanna video wallpaper. The video loops silently and pauses when a maximized or full-screen application is in front; the 4K still remains the fallback and is used by SDDM and Calamares. If applying the background fails, the setup retries at the next login. Existing panel geometry and widget layouts are left unchanged; the centered dock is a separate step pending a real Plasma 6 VM test. The optional **SETH-OS Glass Dock** template is also installed; it can be added from the desktop context menu under **Add Panel** without deleting the existing panel.

7. Finish Cubic's remaining pages using the default boot settings unless a documented test requires a change.
8. Generate the ISO with a distinct SETH-OS filename. Do not overwrite the original Kubuntu ISO.

## Diagnose remaining Kubuntu live branding

The graphical welcome screen shown before the live desktop is a separate component from GRUB and the installed Plasma desktop. Do not guess its package or replace its files blindly. After booting the ISO into the live session, run the inventory helper in a terminal to identify the exact welcome-screen, Calamares and Plymouth packages and their branding paths:

```bash
sudo bash /tmp/seth-os/tools/inspect-live-branding.sh
```

Use that report to target only the actual components present in this Kubuntu build. The build helper now switches Calamares to the SETH-OS branding component, removes the slideshow and renames the live installer launcher. Plymouth uses a static text/details theme without the added spinner. Both still require a live-boot test. Run the read-only inventory helper on the live image to verify which theme is actually selected.

## Test in VirtualBox

Create a **separate disposable VM** for the generated SETH-OS ISO. Do not replace the Kubuntu development VM.

Suggested initial test profile:
- 4 GB RAM, 2 vCPUs, 30 GB dynamically allocated disk.
- Network: NAT.
- Display: VMSVGA, 128 MB video memory.
- Test both a live boot and installation to the disposable virtual disk.

Use `iso/RELEASE-CHECKLIST.md` to record actual results. Verify the output ISO checksum and retain the build log and source ISO checksum.

## Important limitations

- A successful GitHub Actions configuration check is not an ISO build.
- A generated ISO is not a validated release until live boot, installation, reboot and update tests pass.
- The first prototype is amd64 only. No claim is made yet for ARM, 2 GB hardware, or physical-device compatibility.
- The panel uses the native Plasma layout and Breeze styling; any additional translucency must be validated on the exact Plasma 6 build before being enabled by default.
- The SDDM login screen, static Plymouth screen, GRUB artwork and installer branding still need separate visual integration and VM validation.
- The 4K wallpaper is downloaded during the Cubic build; the build requires an internet connection and stops if the image is missing or below 3840×2160.
- Do not include API keys, personal documents, test accounts or private AI models in the image.
- Keep the first image offline-capable and usable without SETH AI. AI remains a later optional component.

The customization step also brands the visible SDDM desktop-session entry as **SETH-OS** while preserving the original Plasma session launch command and Ubuntu package identity (`ID=ubuntu`) for compatibility. The session chooser uses SETH-OS as the desktop distribution name.
