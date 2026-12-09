# Connect Claude Code to DaVinci Resolve

*Checked 2026-12-09. Sources: Resolve 21.1 Reference Manual "Using DaVinci Resolve with AI Assistants" (via ymcinema.com, 17 Sep 2026); digitalproduction.com 8 Sep 2026; cined.com; pugetsystems.com 10 Sep 2026; github.com/samuelgursky/davinci-resolve-mcp (MIT, v4.19.3).*

## The licence question first
| Edition | Claude can drive it? |
|---|---|
| **Studio 21.1+** ($295 one-off, perpetual) | Yes. Native MCP server built in. |
| Studio 18.5–21.0 | Yes, via davinci-resolve-mcp (External scripting → Local). |
| Free 21.1+ | **No.** Blackmagic removed Python scripting from free in 21.1. |
| Free 21.0 and older | Partly, via davinci-resolve-mcp's in-app bridge. Means staying off updates. Not recommended. |

## Route A: native (Studio 21.1+)
1. Help → About: confirm "Studio" and 21.1 or later.
2. Make sure Claude Code is installed on the same PC.
3. File → **Setup AI Assistants**. Pick Claude Code. Read the permission text, approve.
4. Open a throwaway test project. Start `claude`, type `/davinci-resolve` and ask: *"Report this project's name, timeline, frame rate, duration and clip counts. Don't change anything."*

## Route B: community server (Studio 18.5+, any recent)
**Needs:** Python 3.10+, Node.js (for npx).
1. Resolve: Preferences → General → **External scripting using: Local**.
2. Terminal: `npx davinci-resolve-mcp setup` (installer can configure Claude Code).
3. Same read-only test as above.
Safety: keep `safe_mode` on. It archives a timeline before changing it and keeps an audit log.
