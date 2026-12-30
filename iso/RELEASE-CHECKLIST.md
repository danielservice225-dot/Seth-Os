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
- [ ] SETH-OS wallpaper and welcome page are present.
- [ ] Keyboard, display, pointer and network work.
- [ ] Browser launches and HTTPS websites load.
- [ ] Package manager can refresh repositories.

## Installation test
- [ ] Installs to a disposable virtual disk only.
- [ ] Installer completes without errors.
- [ ] Installed system boots after ISO is detached.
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
