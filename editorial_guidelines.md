# Medium Editorial & Content Strategy Guidelines

## Core Mission
Turn any provided topic, reference, or news article—or, when none is provided, a well-researched current trending topic from any sector—into an original, engaging, high-quality Medium story saved as a draft on the user's Medium account.

## Audience & Niche Scope
- **Cross-sector / Broad Appeal**: Cover any sector with high Medium reader engagement potential (technology & AI, culture & society, business & economics, science & health, psychology, productivity, career, creativity, world trends).
- **Never duplicate**: Always check `published_history.md` before choosing a topic or angle. Never repeat an already covered topic, angle, or headline pattern.

## Story Quality Standards
1. **Headline & Subtitle**:
   - Write a compelling, specific, curiosity-driven (never cheap clickbait) headline.
   - Pair it with a clear subtitle that sharpens the promise or stakes of the piece.
2. **Opening Hook (First 3 Sentences)**:
   - Open with a vivid scene, surprising data point, sharp contrarian insight, or relatable human tension. Avoid generic throat-clearing ("In today's fast-paced world...").
3. **Storytelling & Structure**:
   - Aim for **800–1,400 words** (~4–6 min read).
   - Use short paragraphs (1–3 sentences), clear H2/H3 subheadings, occasional bold takeaways, and concrete examples or real-world context.
   - Include a thoughtful, memorable closing insight or question for readers.
4. **SEO, Reach & Discoverability**:
   - Naturally weave primary and related keywords into the title, subtitle, opening paragraph, and subheadings.
   - Dynamically choose up to **5 high-reach Medium topics** (Medium's per-story maximum) tailored to each story to maximize audience discovery and distribution—never limit yourself to a fixed list; prioritize broad, active Medium topics alongside niche keywords.
5. **Originality**:
   - Synthesize fresh perspectives and original framing from current facts/research. Never copy or paraphrase a single source linearly.

## Visuals & Images
- Always generate or source **2 bespoke 16:9 editorial illustrations** (`cover.jpg` and `section.jpg`) per story (for example using `image-generator` in Antigravity) and save them locally in `stories/YYYY-MM-DD-<slug>/`:
  1. **Hero / Cover Image (`cover.jpg`)**: Designed for right below the title/subtitle to stop the scroll.
  2. **Mid-Article Visual (`section.jpg`)**: Designed for a natural mid-article transition point to break up text and reinforce the core idea.
- Prefer clean, cohesive editorial illustration or conceptual art styles with no garbled text inside the image.

## Publishing Workflow (Draft Mode)
- Save the story markdown (`story.md`) and local images (`cover.jpg`, `section.jpg`) in `stories/YYYY-MM-DD-<slug>/`.
- Open `https://medium.com/new-story` using your browser automation tool (in Antigravity, the `browser` subagent with `Model: "flash"` reading the full story text from `<Artifact Directory Path>/browser_sandbox/references/story.md`; in Claude Code / Cursor, a browser MCP such as Playwright MCP).
- If running via Chrome DevTools (`chrome_devtools`), **never call `evaluate_script`** (use standard UI actions such as `click`, `type_text`, `press_key` only) and avoid reopening or reloading `medium.com/new-story` repeatedly so Medium does not trigger anti-bot checks.
- Paste/type the **title, subtitle, and full formatted body first** (leaving empty blocks below the subtitle and at the mid-article transition for the two images).
- **Insert 2 Unsplash images via Medium's built-in picker** (never attempt local `browser_upload` / `setInputFiles` so the automation stays 100% hands-free without upload permission prompts):
  1. Click the empty block below the subtitle, click `+` -> **Add an image from Unsplash**, search a relevant landscape query, and insert a clean editorial photo.
  2. Click the empty mid-article block, click `+` -> **Add an image from Unsplash**, search a distinct relevant landscape query, and insert a clean editorial photo.
  *(The locally saved `cover.jpg` and `section.jpg` remain ready in the story folder if the user wants to swap them in manually later.)*
- Wait until Medium shows `Draft Saved`, then open the `...` (three-dot) menu next to **Publish**, click **Change topics**, add up to **5 high-reach Medium topics** tailored to that story from Medium's autocomplete suggestions, and click **Save**. Verify topics persist and confirm `Draft Saved`.
- **Save as a Medium Draft** for the user to review before publishing (do **not** publish live unless explicitly instructed).
- Log every completed draft in `published_history.md`.
