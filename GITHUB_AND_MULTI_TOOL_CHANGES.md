# Checklist of Changes Before Pushing to GitHub (Multi-Tool & Any-Machine Ready)

Right now, your project works well on **your Windows PC with Antigravity**, but if you push `c:\Users\saina\Documents\Medium` to GitHub as-is, other people cloning it will hit broken paths, missing automation instructions, and Windows-only scripts.

Below is every change you should make (explained simply) so your repository works cleanly on **any computer** and with **any AI tool** (Antigravity, Claude, Cursor, ChatGPT, Grok, etc.).

---

## Change 1: Remove Hardcoded Personal Folder Paths (`c:\Users\saina\...`)

### Why this is needed
Several files currently contain your exact Windows path (`c:\Users\saina\Documents\Medium`). On someone else's laptop (for example `C:\Users\alex\Medium` or `/Users/alex/Medium` on a Mac), that path does not exist and will fail.

### What to change
1. **`Add_Topics_To_Queue.ps1` (Line 4):**
   - **Currently:** `$queuePath = "c:\Users\saina\Documents\Medium\topic_queue.md"`
   - **Change to:** `$queuePath = Join-Path $PSScriptRoot "topic_queue.md"`
   - *Why:* `$PSScriptRoot` automatically means "whichever folder this script is sitting in."
2. **`editorial_guidelines.md` (Lines 27 & 33):**
   - **Currently:** References `c:\Users\saina\Documents\Medium\stories\YYYY-MM-DD-<slug>\`
   - **Change to:** Relative paths like `stories/YYYY-MM-DD-<slug>/` (and `topic_queue.md`, `published_history.md`).

---

## Change 2: Bring AI Instructions *Inside* the GitHub Repository

### Why this is needed
Right now, your automation instructions (`Medium Story Writer` and `/medium-story`) are stored **outside** this folder (inside `C:\Users\saina\.gemini\config\...`). GitHub only uploads what is inside `Medium\`.

To make your project work for **any AI tool** when someone clones it, add these plain-text / markdown files inside your `Medium` repo root:

| New File to Add in `Medium/` | Which AI Tools Read It Automatically | What Should Go Inside |
| :--- | :--- | :--- |
| **`AGENTS.md`** | **Antigravity, OpenAI Codex, Cursor**, and many open AI agents | The complete 7-step Medium story workflow using **relative paths** (`./topic_queue.md`, `./editorial_guidelines.md`, `./published_history.md`, `./stories/...`). |
| **`CLAUDE.md`** | **Claude Code** | Points to `AGENTS.md` (or repeats the same workflow) + notes how Claude Code should use its web search and browser MCP tool to draft on Medium. |
| **`.cursor/rules/medium-writer.mdc`** | **Cursor** | Same workflow rules formatted as a Cursor workspace rule so Cursor follows the steps automatically. |
| **`.agents/skills/medium-story/SKILL.md`** | **Antigravity** (project-level skill) | Portable version of your `/medium-story` skill inside the repo itself (using relative paths). |
| **`PROMPT_FOR_CHATGPT_GROK.md`** | **ChatGPT, Grok, Claude.ai (Web Chats)** | A copy-paste prompt for people using web-only AI chats (tells the AI to read pasted `editorial_guidelines.md` + `topic_queue.md`, write the article, suggest 2 Unsplash search terms + 5 Medium topics, and output a clean draft to copy into Medium). |
| **`automation/antigravity-sidecar.template.json`** | **Antigravity (Scheduled / Run-Now Automation)** | A shareable template of your Antigravity automation config with `<YOUR_PROJECT_PATH>` placeholders instead of `c:\Users\saina\...` so others can import it in 1 minute. |

---

## Change 3: Fix Outdated Instructions & Clean Up One Broken Folder

Before pushing to GitHub, fix these two things discovered in your current files:

1. **Fix the broken `section.jpg` folder inside `stories\2026-12-06-nvidia-tone-at-the-top-sec-filing\`:**
   - Inside `stories\2026-12-06-nvidia-tone-at-the-top-sec-filing\`, `section.jpg` is accidentally a **directory** containing a file starting with `broken_escalation_p...` instead of a `.jpg` picture.
   - Delete or fix that folder before committing so Git doesn't upload a broken folder named `section.jpg`.
2. **Sync the old `/medium-story` skill with your newer `editorial_guidelines.md`:**
   - Your `editorial_guidelines.md` (updated Dec 7) uses **Medium's built-in Unsplash picker** (`+` -> `Add an image from Unsplash`) for hands-free drafts without upload permission prompts.
   - Your global `/medium-story` `SKILL.md` still has the older Dec 3 instructions (`browser_sandbox/uploads/`). When you move `SKILL.md` into `.agents/skills/medium-story/SKILL.md`, update it to match `editorial_guidelines.md` so both work identically!

---

## Change 4: Decide Whether to Push Your Personal Stories & Draft Links

Look inside `stories/` and `published_history.md`:
- Right now you have **15 story folders** (with `.jpg` images and `story.md` files) plus **your private Medium draft URLs** (`https://medium.com/p/.../edit`) in `published_history.md`.
- **Ask yourself before pushing to a public GitHub repo:**
  - **Option A (Keep repo clean as a template — Recommended):** Add `stories/` to `.gitignore`, reset `topic_queue.md` to empty, and keep a sample `published_history.md` (removing your private draft URLs) so anyone cloning starts fresh with their own stories.
  - **Option B (Push everything as a portfolio/backup):** Make sure the GitHub repo is **Private** (or remove private draft URLs if public).

---

## Change 5: Make the Queue Input & Browser Automation Cross-Platform (Optional, Helpful for Mac/Linux + Other Tools)

1. **Cross-platform Queue Helper (`add_topic.py` — optional):**
   - `Add_Topics.cmd` + `Add_Topics_To_Queue.ps1` only work on **Windows**.
   - Adding a tiny `add_topic.py` script (using Python's built-in `tkinter` window, or a simple command-line prompt) lets Mac and Linux users add topics easily too—without removing `Add_Topics.cmd` for Windows users.
2. **Browser Support for Claude Code / Cursor (`mcp.example.json` — optional):**
   - Antigravity has a built-in browser agent, while Claude Code and Cursor usually need an MCP browser server (such as `@playwright/mcp` or `chrome-devtools-mcp`).
   - Including a short setup note in `README.md` (e.g., *"Using Claude Code or Cursor? Connect Playwright MCP so the AI can open Medium and save drafts"*) makes it truly plug-and-play for everyone.

---

## Change 6: Add Standard GitHub Files (`.gitignore`, `README.md`, `LICENSE`)

Before running `git push`, your folder needs:

1. **`.gitignore`** — tells Git what *not* to upload:
   ```gitignore
   # OS & editor junk
   .DS_Store
   Thumbs.db
   desktop.ini
   *.tmp
   *.log

   # Keep personal secrets/browser data out
   .env
   *.cookies
   ```
   *(Add `stories/` here too if you choose Option A in Change 4!)*

2. **`README.md`** — the front page people see on GitHub, explaining:
   - What the project does (with the diagrams from Document 1!)
   - Prerequisites
   - Quick Start tabs for: **Antigravity**, **Claude Code**, **Cursor**, and **ChatGPT / Grok**
   - How to add topics (`Add_Topics.cmd` or `topic_queue.md`)

3. **`LICENSE`** (for example, MIT License) — if you want others to freely clone and use your project.

---

## Step-by-Step Order to Push to GitHub

Once the changes above are applied:
1. Open a terminal in your `Medium` folder.
2. Initialize Git and verify what will be uploaded:
   ```powershell
   git init
   git status
   ```
3. Make your first commit and push to your new GitHub repo:
   ```powershell
   git add .
   git commit -m "Initial commit: multi-tool Medium story writer & queue"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<your-repo>.git
   git push -u origin main
   ```

---

## Want Me to Apply These Changes for You?
Just tell me:
1. Should your GitHub repo **include your existing 15 stories**, or start clean as a **reusable template**?
2. Would you like me to create `AGENTS.md`, `CLAUDE.md`, `.cursor/rules/medium-writer.mdc`, `.agents/skills/medium-story/SKILL.md`, `PROMPT_FOR_CHATGPT_GROK.md`, `README.md`, `.gitignore`, and fix `Add_Topics_To_Queue.ps1` + the broken `section.jpg` folder for you now?
