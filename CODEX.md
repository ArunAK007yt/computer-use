# Computer Use — OpenAI Codex Guide

Use `SKILL.md` and `scripts/antigravity_overlay.ps1` to automate Windows desktop applications.

## Quick Workflow
1. Start the background overlay (`scripts/antigravity_overlay.ps1`) so the user sees the active screen-edge highlight, top banner, and custom AI pointer cursor.
2. Perform window activation, keyboard/mouse input, or UI Automation (`UIAutomationClient`).
3. Stop the overlay process immediately after the action finishes.
