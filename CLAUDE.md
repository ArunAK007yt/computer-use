# Computer Use — Claude Code Guide

Use `SKILL.md` and `scripts/antigravity_overlay.ps1` to automate Windows desktop applications safely.

## Quick Workflow
1. Launch the visual overlay before interacting with Windows UI:
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File "scripts/antigravity_overlay.ps1"
   ```
2. Focus the target window (`[Microsoft.VisualBasic.Interaction]::AppActivate($pid)`), send keys/mouse actions, and capture screenshots when needed.
3. Terminate the overlay process when the task completes (or let the user press `Esc` to stop early).
