# Medium Story Automation & AI Content Strategist

An AI-powered Medium newsroom that turns your queued topics, references, or news links—or automatically researched trending topics across all sectors—into original, SEO-friendly Medium drafts with visuals and up to 5 high-reach topics.

Works with **Antigravity**, **Claude Code**, **Cursor**, **ChatGPT**, and **Grok**.

---

## How It Works

```mermaid
flowchart TD
    Start(["Trigger: Schedule, Run Now, or Chat Command"]) --> ReadFiles["Read editorial_guidelines.md, topic_queue.md & published_history.md"]
    ReadFiles --> CheckQueue{"Pending item in topic_queue.md?"}
    CheckQueue -- "Yes" --> PickQueue["Pick TOP pending item"]
    CheckQueue -- "No" --> SearchTrend["Research current trending topics"]
    SearchTrend --> DupCheck{"Already in published_history.md?"}
    DupCheck -- "Yes" --> SearchTrend
    DupCheck -- "No" --> PickTrend["Select original topic"]
    PickQueue --> WriteStory["Research & write 800-1,400 word SEO story + 5 topics"]
    PickTrend --> WriteStory
    WriteStory --> SaveLocal["Save locally in stories/YYYY-MM-DD-slug/"]
    SaveLocal --> MediumDraft["Open Medium.com -> paste story, add 2 Unsplash images & 5 topics -> Draft Saved"]
    MediumDraft --> UpdateLogs["Update published_history.md & move queue item to Processed"]
```

---

## Project Structure

- [`AGENTS.md`](./AGENTS.md) — Universal AI workflow rules (Antigravity, Codex, Cursor, etc.)
- [`CLAUDE.md`](./CLAUDE.md) — Instructions for Claude Code
- [`.cursor/rules/medium-writer.mdc`](./.cursor/rules/medium-writer.mdc) — Always-on rule for Cursor
- [`.agents/skills/medium-story/SKILL.md`](./.agents/skills/medium-story/SKILL.md) — Portable `/medium-story` skill
- [`PROMPT_FOR_CHATGPT_GROK.md`](./PROMPT_FOR_CHATGPT_GROK.md) — Copy-paste prompt for ChatGPT / Grok / Claude.ai web chats
- [`editorial_guidelines.md`](./editorial_guidelines.md) — Storytelling, SEO, visuals, and draft-saving rules
- [`topic_queue.md`](./topic_queue.md) — Add your topics, references, or news URLs here
- [`published_history.md`](./published_history.md) — Anti-duplication log of drafted stories
- [`Add_Topics.cmd`](./Add_Topics.cmd) / [`Add_Topics_To_Queue.ps1`](./Add_Topics_To_Queue.ps1) — Windows 1-click pop-up Queue Editor
- [`add_topic.py`](./add_topic.py) — Cross-platform (Windows / macOS / Linux) Python queue helper
- [`automation/antigravity-sidecar.template.json`](./automation/antigravity-sidecar.template.json) — Shareable Antigravity scheduler template
- [`PROJECT_GUIDE_AND_ANSWERS.md`](./PROJECT_GUIDE_AND_ANSWERS.md) — Beginner-friendly full guide & architecture diagrams

---

## Quick Start by Tool

### 1. Antigravity (Full Automation)
1. Clone this repository and open it as your workspace.
2. Sign in to [Medium](https://medium.com) in Antigravity's built-in browser.
3. Run `/medium-story` in chat anytime, **or** copy `automation/antigravity-sidecar.template.json` to `~/.gemini/config/sidecars/medium-story/sidecar.json`, replace `<YOUR_PROJECT_PATH>` and `<YOUR_IANA_TIMEZONE>`, and enable it in the Automations dashboard.

### 2. Claude Code or Cursor
1. Clone this repository and open it in **Claude Code** (`CLAUDE.md` loads automatically) or **Cursor** (`.cursor/rules/medium-writer.mdc` loads automatically).
2. *(Optional for automatic Medium drafting)* Connect a browser MCP server such as `@playwright/mcp` or Chrome DevTools MCP with a signed-in Medium session.
3. Ask: *"Run the Medium story workflow."*

### 3. ChatGPT or Grok (Web Chat)
1. Open [`PROMPT_FOR_CHATGPT_GROK.md`](./PROMPT_FOR_CHATGPT_GROK.md).
2. Attach `editorial_guidelines.md` and `published_history.md`, paste the prompt, and paste the output into [Medium New Story](https://medium.com/new-story).

---

## Adding Topics to the Queue

- **Windows:** Double-click `Add_Topics.cmd`
- **macOS / Linux / Windows (Python):** Run `python add_topic.py` (GUI) or `python add_topic.py "Your topic or URL"`
- **Manual:** Add one topic or URL per line under `## Pending Topics` in `topic_queue.md`
