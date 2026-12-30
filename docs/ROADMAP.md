# SETH-OS Roadmap

Milestones are complete only when their acceptance checks have actually passed.

## D0 — Project direction
- [x] Choose a customized Linux distribution instead of a from-scratch kernel
- [x] Define the target audience as general users
- [x] Select Ubuntu LTS as the intended base family
- [x] Select KDE Plasma as the intended desktop
- [ ] Confirm the exact Ubuntu/Kubuntu LTS ISO and Cubic compatibility

## D1 — Build environment
- [ ] Install the selected Ubuntu/Kubuntu LTS in VirtualBox
- [ ] Verify networking and available disk space
- [ ] Install Git and Cubic using documented, supported instructions
- [ ] Record base ISO filename, version and checksum

## D2 — Distribution identity
- [ ] Finalize SETH-OS logo and visual identity
- [ ] Prepare wallpapers, icons and desktop theme
- [ ] Configure French-first defaults and accessibility
- [ ] Add boot artwork where supported

## D3 — Applications and defaults
- [ ] Define a modest default application set
- [ ] Configure browser, office, archive and media tools
- [ ] Keep package sources and security updates maintainable
- [ ] Review installed package size and remove unnecessary duplication

## D4 — First ISO
- [ ] Build a customized live ISO with Cubic
- [ ] Verify ISO integrity and boot it in VirtualBox
- [ ] Check live desktop, keyboard, display and networking
- [ ] Install to a virtual disk and reboot the installed system

## D5 — Quality and release
- [ ] Test updates and package manager
- [ ] Test audio, graphics and common virtual hardware
- [ ] Document known limitations and minimum requirements
- [ ] Publish checksum, release notes and installation guide
- [ ] Request testing on selected physical PCs before broad release

## Quality gate

For each test, record the date, base ISO, VM settings, command or action, expected result and observed result. Never mark a milestone complete based only on an intended plan.
