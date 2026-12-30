# SETH-OS Development Workflow

## Working model

Develop the distribution in GitHub and build/test the ISO in an Ubuntu/Kubuntu virtual machine. The host Windows installation remains unchanged.

## Recommended sequence

1. Confirm the exact Ubuntu/Kubuntu LTS base image and its checksum.
2. Create and install the VM; verify that it boots and has network access.
3. Install Cubic by following its official instructions for the chosen Ubuntu release.
4. Use the original base ISO as Cubic's project source.
5. Add only reviewed branding assets, package selections and configuration changes.
6. Generate the customized ISO.
7. Test the live image and installation in a separate VirtualBox VM.
8. Record results and preserve the exact build notes for repeatability.

## Safety

- Do not repartition or install SETH-OS on the host PC during early development.
- Keep the original Ubuntu/Kubuntu ISO unchanged.
- Do not remove security updates or essential system packages to make the image smaller.
- Do not run unreviewed shell scripts as root.
- Take a VirtualBox snapshot before major changes.
- Keep secrets, passwords and personal files out of the ISO and Git repository.

## Local project workspace

Suggested layout:

```text
SETH-OS/
├── assets/
│   ├── branding/
│   └── wallpapers/
├── build-notes/
├── package-lists/
├── tests/
└── release/
```

The actual Cubic project directory should remain separate from the Git source repository. Store only reproducible notes and original project assets in Git.

## Evidence

Record the exact base ISO filename, checksum, Cubic version, package changes, build date, ISO checksum, VirtualBox configuration and test outcomes. An ISO is not considered validated until the live session and installation both pass.
