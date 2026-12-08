---
name: medium-story
description: >-
  Write an original, high-reach Medium story with visuals and save it as a Medium draft with up to 5 high-reach topics. Accepts an optional topic, reference, or news article URL; otherwise checks topic_queue.md or researches current trending topics across all sectors.
---

# Medium Story Writer & Draft Publisher

Execute the workflow defined in `AGENTS.md` and `editorial_guidelines.md` using relative paths from the repository root:

1. **Load Guidelines, Queue, and History**:
   - Read `editorial_guidelines.md`, `topic_queue.md`, and `published_history.md`.

2. **Strict Queue Check & Topic Selection**:
   - If the user provided a topic, reference, or news URL in their message, use that.
   - Otherwise, check `topic_queue.md` under `## Pending Topics` (before `## Processed Topics`). Treat **any** non-empty line (`- [ ] ...`, `- ...`, `1. ...`, a URL, or plain text) as a pending item and **always use the first pending item**—never override it with trending research.
   - Only when `## Pending Topics` has **zero** items, search the web for current trending topics across all sectors and pick one high-engagement topic not in `published_history.md`.

3. **Research, Write & Save Locally (800–1,400 words)**:
   - Verify facts via web search and write an original, SEO-friendly story with headline, subtitle, hook, subheadings, and up to 5 high-reach Medium topics.
   - Save `story.md` in `stories/YYYY-MM-DD-<slug>/story.md`.
   - If an image generator tool is available, generate 2 text-free 16:9 editorial illustrations (`cover.jpg` and `section.jpg`) in `stories/YYYY-MM-DD-<slug>/`.

4. **Save Complete Draft + Topics on Medium**:
   - In Antigravity: copy `story.md` to `<Artifact Directory Path>/browser_sandbox/references/story.md` and invoke the `browser` subagent (`Model: "flash"`) so it reads the full text via `read_file` without truncation.
   - Open `https://medium.com/new-story` (do not call `evaluate_script`), enter title, subtitle, and body, insert **2 Unsplash images** via Medium's `+` → **Add an image from Unsplash** picker, wait for `Draft Saved`, open `...` → **Change topics** to save up to 5 topics, and leave unpublished.

5. **Update History & Queue**:
   - Log the draft in `published_history.md` and move any consumed item in `topic_queue.md` to `## Processed Topics`.
