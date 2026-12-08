# CLAUDE.md — Claude Code Instructions

Follow the complete workflow in [`AGENTS.md`](./AGENTS.md) and the writing standards in [`editorial_guidelines.md`](./editorial_guidelines.md).

## Claude Code Setup Notes
- **Files & Paths:** Always use paths relative to this repository root (`topic_queue.md`, `published_history.md`, `editorial_guidelines.md`, `stories/`).
- **Web Research:** Use your web search / fetch tools to research the queued topic (or current cross-sector trending news if `topic_queue.md` is empty).
- **Browser Drafting on Medium:** Connect a browser MCP server (such as `@playwright/mcp` or Chrome DevTools MCP) with an active signed-in Medium session, then open `https://medium.com/new-story`, enter the story, insert 2 Unsplash images via Medium's `+` → **Add an image from Unsplash** menu, save up to 5 topics via `...` → **Change topics**, and leave the story as an unpublished **Draft**.
- **If No Browser MCP Is Connected:** Save `stories/YYYY-MM-DD-<slug>/story.md`, update `published_history.md` / `topic_queue.md`, and output the clean copy-paste draft + 2 Unsplash search queries + 5 Medium topics for manual pasting.
