# Set up Claude Code at home with Tech's C4D skill

*Verified against Claude Code's official setup docs, 2026-12-03 (code.claude.com/docs/en/setup).*

## 1. Install Claude Code
- **Windows (PowerShell):** `irm https://claude.ai/install.ps1 | iex`
- **Mac (Terminal):** `curl -fsSL https://claude.ai/install.sh | bash`
- Open a **new** terminal and run `claude --version`. Then run `claude` and log in through the browser (needs a Pro/Max or higher plan).
- Windows, optional: install Git for Windows (git-scm.com) so Claude Code gets a Bash shell.

## 2. Get the TECH repo
- On github.com/studiojackkmann-create/TECH: **Code → Download ZIP**, unzip to e.g. `Documents\TECH`. (Or `git clone` if Git is installed and signed in.)
- The C4D skill lives in `.claude/skills/cinema4d/`, so it loads when you start `claude` inside that folder.
- To have it in **every** folder: copy `.claude/skills/cinema4d` into `%USERPROFILE%\.claude\skills\` (Windows) or `~/.claude/skills/` (Mac).

## 3. Connect C4D (2026.4 or later)
1. Open C4D → Edit → Preferences → MCP → Server → tick **Allow MCP Server**.
2. MCP → Clients → pick **Claude Code** → **Update Selected Client**. If not listed: **Other → Copy Config** and add it to Claude Code's MCP config yourself (never paste it in a chat: it holds your token).
3. Quit Claude Code fully, then start `claude` again in the TECH folder (C4D must already be running).

## 4. Check it works
In Claude Code type `/cinema4d`, then: *"Check the Cinema 4D connection and list the objects in the open scene."* It should answer with your C4D version and the scene contents.
