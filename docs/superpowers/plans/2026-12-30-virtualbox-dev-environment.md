# VirtualBox Development Environment Bootstrap Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a safe, repeatable bootstrap for the Kubuntu development VM without modifying Windows or building an ISO.

**Architecture:** A guarded Bash bootstrap installs standard development and image-inspection packages inside a supported Ubuntu-family amd64 guest. Static validation and GitHub Actions verify script safety and syntax; ISO-builder selection remains deferred.

**Tech Stack:** Bash, Python 3 standard library for static checks if needed, GitHub Actions.

**Spec:** docs/superpowers/specs/2026-12-30-virtualbox-dev-environment-design.md

## Global Constraints

- Never modify the Windows host.
- Never build an ISO in this phase.
- Do not install XFCE alongside Kubuntu's KDE desktop in the development VM.
- Do not install an ISO builder until its compatibility with the exact base release is verified.
- Fail closed on unsupported OS or architecture.
- Do not perform destructive disk operations.

## Review Focus

- Running from Windows rather than the Linux guest must fail safely.
- Non-Ubuntu distributions must be rejected before apt runs.
- Non-amd64 architectures must be rejected.
- Dry-run must not invoke sudo or apt.
- Re-running the bootstrap must be safe and package installation idempotent.

---

### Task 1: Add guarded VM bootstrap and repository checks

**Files:**
- Create: tools/bootstrap-dev.sh
- Create: tools/check-bootstrap.sh
- Modify: .github/workflows/repository-check.yml
- Modify: docs/DEVELOPMENT.md
- Modify: docs/ROADMAP.md

**Interfaces:**
- Bootstrap CLI: bash tools/bootstrap-dev.sh [--dry-run]
- Validation CLI: bash tools/check-bootstrap.sh
- The bootstrap exits non-zero for unsupported OS, architecture, invalid arguments, missing apt/dpkg, or unavailable sudo.

- [ ] **Step 1: Add static validation checks** for executable script presence, shell syntax, Ubuntu guard, amd64 guard, dry-run handling, and absence of destructive disk commands.
- [ ] **Step 2: Run validation before implementation** and confirm it fails because the bootstrap script does not exist.
- [ ] **Step 3: Implement the bootstrap script** with OS/architecture guards, dry-run mode, package list, apt update and apt install.
- [ ] **Step 4: Run validation** and confirm all checks pass.
- [ ] **Step 5: Add the validation command to GitHub Actions** and update development instructions and roadmap status.
- [ ] **Step 6: Run the complete repository validation** and inspect the final diff.

## Completion checks

- bash -n tools/bootstrap-dev.sh tools/check-bootstrap.sh
- bash tools/check-bootstrap.sh
- Existing repository checks remain enabled.
- No claim is made that packages are installed in the user's VM until the user runs the script there.
