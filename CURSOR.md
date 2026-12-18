# Computer Use — Cursor Guide

Use `SKILL.md` and `scripts/antigravity_overlay.ps1` to control Windows desktop applications from Cursor.

## Quick Workflow
1. Run `scripts/antigravity_overlay.ps1` in a background terminal before sending UI commands.
2. Use PowerShell + `.NET` (`AppActivate`, `SendKeys`, `CopyFromScreen`) to interact with target windows.
3. Kill the background overlay task when done.
