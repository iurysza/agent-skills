---
name: tool-install
description: Plans and executes tool installations or upgrades with explicit approval, impact checks, rollback, and verification. Use only when the user asks to install or update software.
metadata:
  category: development
---

# Tool install and upgrade planner

Never install, upgrade, or mutate system tooling without explicit user approval.

## Workflow

1. **Research first:** Fetch the official repo, README, or release notes. Check supported install methods, dependencies, breaking changes (for updates), and post-install setup.
2. **Inspect current state:** Check `which <tool>`, installed version, package manager state (`brew info`), conflicting binaries, shell rc hooks, and existing configs. For Homebrew shared-library upgrades, keep old versions until verified (`HOMEBREW_NO_INSTALL_CLEANUP=1`, `brew linkage --test`).
3. **Present a concise plan and wait for approval:**
   - What it does (1-2 sentences) and whether it is a user tool, agent tool, or both.
   - Current state and version delta.
   - Environment impact: binaries, dotfiles/configs, shell `PATH`/env edits, background services/LaunchAgents, OS permissions, conflicts.
   - Decisions to confirm (install method, scope, shell integration), with your recommendation.
   - Exact commands to run, verification command, and rollback command.
   - If `plannotator` is available for a larger plan, gate with `plannotator annotate`; otherwise present inline and wait for explicit yes.
4. **Execute and verify:** Run approved steps one by one. Stop immediately on error and report options (rollback, retry, abort). Verify with `<tool> --version` and `which <tool>` (plus `brew linkage --test` for Homebrew upgrades).

## Rules

- Prefer Homebrew for macOS CLI tools unless a repo or version manager owns the pin.
- Prefer user-local installs over global system mutations when both work.
- Flag `curl | bash`, config overwrites, and auto-start daemons as high-risk and offer safer alternatives.
