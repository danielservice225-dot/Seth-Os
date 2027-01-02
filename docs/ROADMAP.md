# SETH-OS Roadmap

Milestones are complete only when their acceptance checks have actually passed. Planned features are not implemented features.

## D0 — Product direction

- [x] Choose a customized distribution instead of a from-scratch kernel
- [x] Define worldwide general users as the audience, with African needs considered
- [x] Choose a maintained Ubuntu LTS family as the intended base
- [x] Choose KDE Plasma as the first desktop environment
- [x] Define hybrid AI as a future optional feature
- [x] Pin the first prototype to Kubuntu 26.04 LTS amd64 and select a Cubic build path

## D1 — Development environment

- [x] Add a reviewed, guarded development-VM bootstrap script and static safety checks
- [ ] Install Kubuntu in VirtualBox without modifying Windows
- [ ] Verify guest networking, storage, display and snapshots
- [ ] Run the bootstrap inside the Kubuntu guest and record installed tool versions
- [x] Select Cubic as the first builder and pin its setup to Kubuntu 26.04 amd64
- [ ] Install Cubic and verify the guest environment in the user's VirtualBox VM
- [ ] Record guest release, architecture, original ISO filename and checksum

## D2 — First Plasma prototype

- [x] Define an initial additive package manifest for Kubuntu 26.04 LTS amd64
- [x] Prepare the SETH-OS wallpaper and French welcome page
- [x] Add a guarded Cubic chroot customization script
- [ ] Build and inspect the first ISO
- [ ] Verify the installed KDE Plasma desktop and SETH-OS branding in the live session and installed system
- [ ] Confirm security updates and recovery access remain intact
- [ ] Boot, install and update the ISO in a clean disposable VM

## D3 — Hardware and usability validation

- [ ] Test 2 GB and 4 GB VM profiles and record actual results
- [ ] Test on real older x86_64 PCs before making hardware claims
- [ ] Check Wi-Fi, Ethernet, audio, graphics, suspend and storage
- [ ] Measure idle RAM, boot time and disk footprint consistently
- [ ] Document unsupported hardware and performance limitations

## D4 — Core SETH-OS tools

- [ ] Create a welcome and first-run experience
- [ ] Curate software installation using APT and, where useful, Flatpak
- [ ] Add a simple diagnostics interface with safe, explainable recommendations
- [ ] Add offline documentation and properly licensed learning resources
- [ ] Prototype local-network sharing with explicit consent

## D5 — SETHIA

- [x] Define initial model profiles, source attribution and permission principles
- [x] Add on-demand Qwen3-1.7B Q4_K_M downloader with SHA-256 verification
- [x] Add static configuration checks to repository CI
- [ ] Install and verify llama.cpp runtime in the Kubuntu development VM
- [ ] Download the model and verify local inference in the VM
- [ ] Build the KDE/Qt SETHIA user interface and provider abstraction
- [ ] Integrate an online provider with explicit configuration and consent
- [ ] Validate 0.6B and 4B alternatives before advertising them as supported
- [ ] Benchmark memory, speed and thermals on 4/8/16 GB devices
- [ ] Test offline behavior, errors, resource use and data privacy
- [ ] Keep local inference opt-in on low-memory hardware

## D6 — Recovery and language expansion

- [ ] Select maintained backup/recovery components
- [ ] Test backup and restore on disposable virtual disks
- [ ] Add reviewed translations beyond French
- [ ] Establish translation contribution and review process

## D7 — Extended Plasma edition

- [ ] Add optional productivity, education and developer application bundles
- [ ] Reuse common SETH-OS assets and tools
- [ ] Compare package size, RAM use and usability
- [ ] Run the same release acceptance suite

## D8 — Public release

- [ ] Publish installation instructions, checksums and release notes
- [ ] Publish known issues and support policy
- [ ] Run external beta tests on representative hardware
- [ ] Release only after all required acceptance tests pass

## Quality gate

For every test, record the date, exact base ISO, hardware or VM profile, steps, expected result and observed result. Never mark a milestone complete based only on intention or a successful repository check.
