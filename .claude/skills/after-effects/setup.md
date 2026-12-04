# Connect Claude Code to After Effects

*Checked 2026-12-04: github.com/kumoproductions/mcp-aftereffects (MIT, v0.3.2 on npm, Oct 2026).*

**Needs:** Windows or Mac, After Effects 2024, 2025 or 2026, Node.js 24+ (nodejs.org), Claude Code.

1. Install Node.js 24 or newer from nodejs.org (LTS). Check with `node --version`.
2. In After Effects: Preferences → Scripting & Expressions → tick **Allow Scripts to Write Files and Access Network**.
3. In a terminal: `claude mcp add aftereffects -- npx -y @kumoproductions/mcp-aftereffects`
4. Open After Effects with a test project, start `claude`, type `/after-effects` and ask: *"List the comps in the open After Effects project."*
5. Mac only: allow Automation permission for the terminal when asked.

**Safety switches** (environment variables for the server): `AE_MCP_READONLY=1` = look but don't touch. `AE_MCP_ENABLE_EVAL=1` = allow any ExtendScript (off by default; leave it off).

**Coming:** Adobe announced its own local MCP for After Effects at MAX 2026: private beta early 2027 (9to5mac, 10 Nov 2026). When it ships, compare it against this.
