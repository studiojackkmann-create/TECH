# How BOSS talks to JA: Telegram + Claude

> BOSS (Head): this is a plan, not a setup. Nothing is switched on yet. JA said: understand first, act later.

Updated 2026-12-01. JA's decisions so far:
- **BOSS is the only voice on Telegram.** The other parts report to BOSS; BOSS talks to JA.
- **Notifications first.** Two-way chat comes later.
- JA has **ADHD and a bad memory**, so the system has to remember and remind. JA shouldn't have to.

---

## 1. How other people have set this up (research, Dec 2026)

| Setup | How it works | Good | Catch |
|---|---|---|---|
| **Official Claude Code Telegram channel** ([docs](https://code.claude.com/docs/en/channels)) | You make a bot with @BotFather, install the `telegram@claude-plugins-official` plugin in Claude Code, and run `claude --channels plugin:telegram@claude-plugins-official`. Pair your account with a code, then lock it to you (`/telegram:access policy allowlist`). | Made by Anthropic. Two-way. Runs on your Claude subscription. Can read photos you send. | **Research preview.** Only works while that Claude Code session is running on a computer that's on. Messages sent while it's off are lost ([guide](https://dev.to/czmilo/claude-code-telegram-plugin-complete-setup-guide-2026-3j0p)). |
| **claude-brain** ([GitHub](https://github.com/jameellzx/claude-brain)) | Plain files (`goals.md`, `tasks.md`) in one folder + the official Telegram plugin + **morning and evening scheduled tasks** in the Claude desktop app that pick the day's top 3 and notify you. | No server. Very close to our body system. Asks before anything consequential. | Your computer has to be on. Built for Windows. |
| **agent-second-brain** ([GitHub](https://github.com/smixs/agent-second-brain)) | A Telegram bot in front of one always-on Claude Code session on a **~$5/month VPS**. You send **voice notes**; it transcribes, files them into a markdown vault, and sends a **21:00 daily report**. Reminders in plain language ("remind me Friday at 10"). | Always on. Capture is a voice note. You never file anything. | Needs a server and comfort with a bit of Linux (there's a one-line installer). About $25/month all-in according to its README (Claude Pro + VPS). |

**What they have in common:** plain markdown files (like ours), one bot, a morning and/or evening brief, capture by message or voice, and the AI does the filing.

**Why BOSS can't just do it from here:** this project's environment blocks Telegram (tested: 403 on `api.telegram.org`). The Telegram link has to run on **your** machine or a small server, using a copy of these files.

## 2. Recommended path for JA

**Step 1: notifications + capture, on your computer (start here)**
1. Create the bot with @BotFather (2 min).
2. Put the body files (`head/`, `heart/`, `feet/`, `left-hand/`, `right-hand/`) in one folder on your computer, e.g. `~/body`. Add a `CLAUDE.md` that says: you are BOSS; read `head/head.md` first.
3. Install Claude Code + Bun + the official Telegram plugin, then pair your account and lock it to you.
4. Add two **scheduled tasks**: a **morning brief** and an **evening check-in** (see section 4).
- Limit: works only while your computer is on and the session is running.

**Step 2: always on (when it's proven useful)**
Move the same folder to a ~£4–5/month VPS, using the agent-second-brain approach, so BOSS reaches you even when your laptop is closed. Add voice notes.

**What stays in this Claude project:** deep work like interviews, R&D pricing, deck reviews and file restructuring. Telegram is for short daily contact.

⚠️ **Keeping both copies in sync:** the files here and the folder on your computer will drift apart. Pick one home: [FILL: your computer / a private GitHub repo / personal Google Drive]. BOSS recommends a **private GitHub repo**, because both places can read it.

## 3. ADHD rules for how BOSS talks to you

Taken from the research ([Fabric](https://fabric.so/blog/why-the-best-productivity-system-for-adhd-is-the-one-you-don-t-have-to-maintain), agent-second-brain, claude-brain):

1. **Capture has to be cheaper than forgetting.** Send BOSS anything: a sentence, a photo, a voice note. Don't sort it. BOSS files it into the right part.
2. **You never maintain the system.** BOSS does the filing, tidying and linking. If the system needs you to organise it, it has failed.
3. **One voice, one inbox.** Only BOSS messages you. The parts never message you directly.
4. **Out of sight is out of mind.** Every morning, your 3 things are in front of you. You don't go looking.
5. **Three, not ten.** A brief never has more than 3 priorities.
6. **Next action, not project.** "Open INFRAS sheet and add the rate" beats "work on R&D."
7. **Short.** Under 80 words per message. One idea per line. Bold the thing to do.
8. **Remind until done, then stop.** Repeat an open item at most once a day. After 3 days, BOSS asks: still want this, hand it off, or drop it?
9. **Works on bad days.** If you ignore BOSS for a day, the next message is shorter, not longer, and has no guilt-tripping. (Left Hand's "disappointed" note is the exception, because you asked for it.)

## 4. Draft message schedule (times are [FILL])

| When | Message | Content |
|---|---|---|
| **Morning** [FILL: time] | ☀️ BOSS brief | Today's top 3 (across all parts) · one next action each · anything due |
| **Evening** [FILL: time] | 🌙 BOSS check-in | "What did you research today?" (Left Hand) · what got done · anything to capture before sleep |
| **Weekly** [FILL: day] | 📊 BOSS review | One line per part (green/amber/red) · decisions you owe · Heart's passion check |
| **Monthly** | 💷 Feet | Spend vs £1,100, savings, subscriptions (only once Feet has data) |
| Anytime | You → BOSS | Capture. BOSS replies "filed to X" in one line. |

## 5. Decisions for JA
1. Start with Step 1 on your computer? Is it Mac or Windows? [FILL]
2. Where should the master copy of the files live? [FILL]
3. Morning and evening times. [FILL]
