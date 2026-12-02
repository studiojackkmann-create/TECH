# Telegram setup: BOSS on your computer (Phase 1)

Source: [Claude Code channels docs](https://code.claude.com/docs/en/channels). Research preview.

**Works only while your computer is on and the Claude Code window is open.** Messages sent while it's off are lost.

## Once, about 20 min

1. **Install Claude Code** (if not already): https://code.claude.com, then log in with your Claude account.
2. **Install Bun.** Mac: `curl -fsSL https://bun.sh/install | bash` · Windows (PowerShell): `powershell -c "irm bun.sh/install.ps1 | iex"`. Check with `bun --version`.
3. **Make the bot.** In Telegram, open **@BotFather** → `/newbot` → name it (e.g. BOSS) → username ending in `bot`. **Copy the token.** Keep it private.
4. **Make the body folder.** Create a folder, e.g. `body`. Download the project files (`CLAUDE.md`, `head/`, `heart/`, `feet/`, `left-hand/`, `right-hand/`) into it, keeping the folder structure.
5. **Open Claude Code in that folder.** In a terminal: `cd` to the body folder, then run `claude`.
6. **Install the plugin.** Type `/plugin install telegram@claude-plugins-official` and choose **user** scope.
   - If you see "Marketplace not found": `/plugin marketplace add anthropics/claude-plugins-official`, then retry.
7. **Add your token.** Type `/telegram:configure <your token>`.
8. **Restart with Telegram on.** Exit (`/exit`), then run:
   `claude --channels plugin:telegram@claude-plugins-official`
9. **Pair.** Message your bot anything in Telegram. It replies with a code. In Claude Code, type `/telegram:access pair <code>`.
10. **Lock it to you.** Type `/telegram:access policy allowlist`.
11. **Test:** message the bot "BOSS, what are my top 3 right now?"

## Every day
Open a terminal in the body folder and run `claude --channels plugin:telegram@claude-plugins-official`. Leave it open.

## Next (after the move): always on
Run the same folder on a small always-on machine (an old laptop/mini PC at home, or a ~£5/month server), so BOSS reaches you when your laptop is shut. Then add the morning brief and evening check-in as scheduled tasks.

## Keep one master copy
This project's files and your local folder will drift apart. Until you pick a master copy (a private GitHub repo is the easiest), treat **your local folder as the master** once Telegram is running, and re-upload it here when you want deep work done.
