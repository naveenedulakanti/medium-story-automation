# AGENTS.md — Universal AI Agent Instructions

This repository is a multi-tool AI newsroom for creating original, SEO-friendly **Medium** story drafts with visuals and up to 5 high-reach topics.

Always use **relative paths** from the repository root (`./editorial_guidelines.md`, `./topic_queue.md`, `./published_history.md`, `./stories/`).

## Strict Workflow (Follow in Order)

1. **Read Project Files First**
   - Read `editorial_guidelines.md`
   - Read `topic_queue.md`
   - Read `published_history.md`

2. **Strict Queue Check & Topic Selection**
   - If the user supplied a topic, reference, or news URL in chat, use that.
   - Otherwise, check `topic_queue.md` under `## Pending Topics` (before `## Processed Topics`). Treat **any** non-empty line there (`- [ ] ...`, `- ...`, `1. ...`, a URL, or plain text) as a pending item and **always use the top pending item first**. Never override a queued item with random trending research.
   - Only when `## Pending Topics` has **zero** items, search the web for current trending topics across all sectors (technology, culture, science, business, psychology, society, etc.) and select one high-engagement angle that does **not** duplicate anything in `published_history.md`.

3. **Research & Draft (800–1,400 words)**
   - Verify current facts, numbers, and sources via web search.
   - Write an original, engaging Medium story following `editorial_guidelines.md` (compelling headline, subtitle, strong opening hook, short scannable paragraphs, subheadings, closing insight, and up to 5 high-reach Medium topics chosen dynamically).
   - Save the draft locally to `stories/YYYY-MM-DD-<slug>/story.md`.

4. **Visuals**
   - If an image generation tool is available, generate 2 clean, text-free 16:9 illustrations (`cover.jpg` and `section.jpg`) and save them in `stories/YYYY-MM-DD-<slug>/`.

5. **Save Draft on Medium (Never Auto-Publish)**
   - If browser automation is available (e.g., Antigravity `browser` subagent, Playwright MCP, or Chrome DevTools MCP):
     1. Open `https://medium.com/new-story` (do not repeatedly reload if slow; or open `https://medium.com` and click **Write**). Ensure the user is signed in.
     2. Enter the **Title**, **Subtitle**, and formatted **Body** (leaving empty blocks below the subtitle and at the mid-article image break).
     3. Insert **2 Unsplash photos** via Medium's `+` → **Add an image from Unsplash** picker in those two empty blocks so the workflow stays hands-free.
     4. Wait until Medium shows `Draft Saved`, open `...` → **Change topics**, add up to **5 high-reach Medium topics** from autocomplete, and click **Save**.
     5. Never click **Publish**—leave the story as a saved Draft and record its `https://medium.com/p/<id>/edit` URL.
   - If no browser tool is available (e.g., web chat), present the clean formatted story, 2 Unsplash search queries, and 5 Medium topics for easy copy-pasting.

6. **Update History & Queue**
   - Add the new story row to `published_history.md`.
   - If a queued item from `topic_queue.md` was used, remove it from `## Pending Topics` and add `- [x] <item> (YYYY-MM-DD)` under `## Processed Topics`.
