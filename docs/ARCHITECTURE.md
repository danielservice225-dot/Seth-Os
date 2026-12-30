# SETH-OS — Initial Architecture

## 1. Project goal

Build an experimental 64-bit operating system in incremental, verifiable stages. The initial implementation will target x86_64 under VirtualBox.

## 2. Architectural direction

The first kernel will use a **modular monolithic** design: core services execute in kernel space, while subsystem boundaries keep code organized and replaceable. This is an initial engineering choice, not a permanent constraint.

Planned kernel responsibilities:

- CPU and platform initialization
- Interrupt and exception handling
- Physical and virtual memory management
- Task and thread scheduling
- System-call interface
- Device-driver framework
- Virtual filesystem interface

## 3. Layer model

1. **Boot layer** — loads the kernel and transfers control using a documented boot protocol.
2. **Architecture layer** — x86_64 CPU setup, descriptor tables, interrupts and low-level context handling.
3. **Kernel core** — logging, panic handling, synchronization and initialization.
4. **Subsystems** — memory, processes, drivers and filesystem.
5. **User space (future)** — programs isolated from kernel space through a system-call ABI.
6. **Graphical environment (future)** — display server and user interface, after core stability.

## 4. Safety boundaries

- Kernel code must not assume that a successful compilation proves correct runtime behavior.
- Privileged instructions and memory-management changes must be tested in a virtual machine before broader use.
- Do not run experimental kernel images on the host machine.
- Keep bootloader, compiler and linker versions documented for reproducibility.

## 5. Initial technical decisions

| Area | Initial direction |
|---|---|
| CPU target | x86_64 |
| Kernel language | C, with small architecture-specific Assembly sections |
| Build host | Ubuntu in VirtualBox |
| Emulator | VirtualBox initially |
| Source control | GitHub |
| CI | GitHub Actions |

Exact compiler, linker, boot protocol and bootloader versions will be selected in the toolchain milestone before writing the boot path.
