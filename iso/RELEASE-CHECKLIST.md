# SETH-OS Plasma — release candidate checklist

## Build identity
- [ ] Source ISO is the official Kubuntu 26.04 LTS amd64 image.
- [ ] Source ISO SHA-256 is recorded and verified against the official checksum.
- [ ] Cubic version and build date are recorded.
- [ ] Git branch and commit used for customization are recorded.
- [ ] Output ISO SHA-256 is recorded.

## VirtualBox live-session test
- [ ] Boots in a fresh UEFI/BIOS VirtualBox VM.
- [ ] KDE Plasma desktop loads without a critical error.
- [ ] SETH-OS welcome page is present.
- [ ] Official SETH-OS logo PNG is present at `branding/assets/seth-os-logo.png`.
- [ ] Official SETH-OS boot-splash PNG is present at `branding/assets/seth-os-splash.png`.
- [ ] Both PNG files pass `file` validation and are copied into the Cubic chroot.
- [ ] GRUB, Plymouth, SDDM and Calamares show SETH-OS artwork, not Kubuntu artwork.
- [ ] No illustrated SVG wallpaper or slideshow is installed.
- [ ] The SETH-OS 4K still wallpaper is downloaded and validated at 3840×2160 or higher.
- [ ] The SETH-OS savanna MP4 is downloaded, decoded by FFmpeg and configured as the looping Plasma video wallpaper.
- [ ] Video wallpaper pauses when a maximized/full-screen app is open and remains muted by default.
- [ ] Keyboard, display, pointer and network work.
- [ ] Browser launches and HTTPS websites load.
- [ ] Package manager can refresh repositories.

## Installation test
- [ ] Installs to a disposable virtual disk only.
- [ ] Installer completes without errors.
- [ ] Calamares branding and live installer menu show SETH-OS, not Kubuntu.
- [ ] Installed system boots after ISO is detached.
- [ ] SDDM, desktop session and visible system identity show SETH-OS.
- [ ] Plymouth does not display Kubuntu branding or an added spinner animation.
- [ ] User can log in and open the welcome page.
- [ ] Updates install successfully.
- [ ] No test credentials, personal files or API keys are present.

## Performance notes
Record actual values; do not estimate:
- VM RAM:
- vCPUs:
- Virtual disk:
- Idle RAM after login:
- Time from boot to desktop:
- ISO size:
- Free disk after install:

## Decision
- [ ] All mandatory checks passed.
- [ ] Known issues documented.
- [ ] Approved as internal alpha / not approved for public release.
