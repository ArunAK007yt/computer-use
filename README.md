# **Computer Use**

Autonomous Windows desktop automation skill with a live visual overlay, custom pointer cursor, and multi-agent support.

---

## **Overview**

This repository provides a reusable `computer-use` skill for controlling Microsoft Windows desktop applications through UI Automation, keyboard/mouse input, and screen capture. It includes a lightweight PowerShell visual overlay so users can see when an agent is actively controlling the screen and stop it at any time.

---

## **Repository Structure**

- **SKILL.md** — Core skill definition and execution instructions for standalone Windows hosts and `@oai/sky` environments.
- **scripts/antigravity_overlay.ps1** — Visual overlay script that renders a gradient screen-edge highlight, a top status banner (`Antigravity using your computer` / `Press Esc to stop it`), and a custom cyan/white pointer cursor.
- **ANTIGRAVITY.md** — Quick-start workflow for Antigravity.
- **CLAUDE.md** — Quick-start workflow for Claude Code.
- **CODEX.md** — Quick-start workflow for OpenAI Codex.
- **CHATGPT.md** — Quick-start workflow for ChatGPT / Operator.
- **CURSOR.md** — Quick-start workflow for Cursor.
- **docs/** — Reference documentation (`api.md`, `confirmations.md`, `guidance.md`).

---

## **Visual Overlay Behavior**

### **Active Indicator**
When `scripts/antigravity_overlay.ps1` is launched as a background process before a UI action, it displays a colorful gradient border around the primary screen, a top-center status banner, and a custom pointer cursor that follows the mouse position.

### **Automatic Cleanup and Manual Stop**
The overlay terminates automatically when the agent completes its task, or immediately if the user presses `Esc`.

---

## **Quick Start**

1. **Launch the overlay**
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File "scripts/antigravity_overlay.ps1"
   ```

2. **Run your Windows automation**
   Focus the target window, send keyboard or mouse input, or inspect controls using `UIAutomationClient`.

3. **Stop the overlay**
   Terminate the background process when the action completes, or press `Esc` at any time.
