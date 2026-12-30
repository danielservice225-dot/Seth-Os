# SETH-OS Roadmap

Milestones are complete only when their acceptance checks pass.

## M0 — Repository foundation
- [x] Create the project repository
- [x] Establish directory layout and architecture notes
- [ ] Add the initial CI workflow
- [ ] Review the scaffold

## M1 — Ubuntu toolchain
- [ ] Install Ubuntu in VirtualBox
- [ ] Install Git, build tools, cross-compiler and emulator/debug tools
- [ ] Pin and document toolchain versions
- [ ] Build a reproducible hello-kernel artifact

## M2 — Bootable kernel
- [ ] Choose and document the boot protocol and bootloader
- [ ] Add the x86_64 entry path
- [ ] Print diagnostic output to a virtual console
- [ ] Boot successfully in VirtualBox

## M3 — CPU and exceptions
- [ ] Set up descriptor tables
- [ ] Configure interrupt handling
- [ ] Add exception diagnostics
- [ ] Test expected faults in the VM

## M4 — Memory management
- [ ] Parse the boot memory map
- [ ] Implement a physical page allocator
- [ ] Establish kernel virtual-memory mappings
- [ ] Add allocator tests

## M5 — Processes and system calls
- [ ] Define task and thread structures
- [ ] Implement a basic scheduler
- [ ] Define a minimal system-call ABI
- [ ] Add isolation tests

## M6 — Drivers and filesystem
- [ ] Add a driver framework
- [ ] Implement initial virtual-device support
- [ ] Define a VFS interface
- [ ] Add a simple filesystem

## M7 — User space and graphical interface
- [ ] Load a first user-space program
- [ ] Define user/kernel boundaries
- [ ] Establish graphics foundations
- [ ] Build the first graphical shell

## Quality gate

For every milestone, record the exact command, environment, expected result and actual result. A milestone is not complete until the result is observed and documented.
