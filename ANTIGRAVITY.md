# Computer Use — Antigravity Guide

Use `SKILL.md` and `scripts/antigravity_overlay.ps1` for autonomous Windows desktop automation in Antigravity.

## Quick Workflow
1. Launch `scripts/antigravity_overlay.ps1` via `run_command` with `IsDaemon: true` to display:
   - Colorful gradient screen-edge highlight
   - Top banner (`Antigravity using your computer` / `Press Esc to stop it`)
   - Custom cyan/white AI pointer cursor
2. Execute window focus, `SendKeys`, or `UIAutomationClient` actions via `run_command`.
3. Terminate the overlay daemon via `manage_task` (`Action: "kill"`) as soon as the task completes.
