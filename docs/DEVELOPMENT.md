# Development Workflow

## Current workflow

1. Track source code and documentation in GitHub.
2. Use Ubuntu in VirtualBox as the controlled build environment.
3. Build the kernel with a documented cross-toolchain.
4. Run experimental images only in a virtual machine.
5. Record commands, compiler versions, test results and known limitations.

## Before the first kernel build

We will decide and document:

- Ubuntu release and VirtualBox VM settings
- x86_64 cross-compiler target
- assembler and linker
- boot protocol and bootloader
- emulator/debugger workflow
- CI toolchain versions

Do not install a random compiler bundle or copy host system headers into the kernel build. The kernel must use a deliberate cross-compilation setup.
