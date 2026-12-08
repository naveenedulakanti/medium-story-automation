# Medium Story Automation — Project Guide & Answers (Easy Edition)

Welcome! This guide explains your whole project in simple, everyday language so anyone—even a school student—can understand how it works before you upload it to GitHub.

---

## What Does This Project Do in 30 Seconds?

Think of this folder (`Medium`) as a **robot newsroom desk**:
1. You put story ideas or news links in a to-do list (`topic_queue.md`).
2. An AI assistant checks that list. If the list is empty, it searches the internet for trending news.
3. It checks your history log (`published_history.md`) so it never repeats an old story.
4. It writes a fresh Medium article, creates 2 custom pictures (`cover.jpg` and `section.jpg`), opens Medium in a browser, pastes the article, adds 2 Unsplash photos + up to 5 reach topics, and saves it as a **Draft** (so you can review it before publishing).

---

## Question 1: If I push this to GitHub and someone clones it, do they *have* to use Antigravity—or can they use Claude, Cursor, Grok, or ChatGPT?

### Short Answer
- **Right now (before making changes):** It is built specifically for **Antigravity**.
- **After applying the changes in Document 2 (`GITHUB_AND_MULTI_TOOL_CHANGES.md`):** Someone else can use it with **Claude, Cursor, Antigravity, ChatGPT, or Grok**, depending on how much automation they want.

### Why There Is a Difference (Think of It Like Cars vs. Maps)
Your markdown files (`editorial_guidelines.md`, `topic_queue.md`, `published_history.md`) are like a **recipe book**—*any* AI can read them!
What changes between tools is **what hands the AI has**:

| AI Tool | Can it read your recipe files? | Can it save files in your folder? | Can it open Medium & type the draft automatically? |
| :--- | :--- | :--- | :--- |
| **Antigravity** (what you used) | Yes | Yes | **Yes** (built-in browser, image generator, web search & scheduler) |
| **Claude Code / Cursor** | Yes | Yes | **Yes, with a small add-on** (if they connect a browser add-on like Playwright MCP / Chrome DevTools MCP) |
| **ChatGPT / Grok (Web Chat)** | Only if you paste or upload the files | No (cannot directly edit your computer's folders automatically) | **No** (it writes the article for you in chat, and you copy-paste it into Medium yourself) |

**Bottom line:** Once you add the universal instruction files listed in Document 2, **every AI tool can follow your exact writing system**, and coding-agent tools (Antigravity, Claude Code, Cursor) can automate the whole workflow.

---

## Question 2: What language is my automation in, and what tools/parts does it use?

Surprise: **there is no complicated Python or JavaScript backend code!** Your project is mostly written in **plain English instructions**, backed by a few helper files:

| Part of Your Project | Language / Format | What It Actually Does (in plain words) | Where It Lives Right Now |
| :--- | :--- | :--- | :--- |
| **1. Writing Rules, Queue & History** | **Markdown (`.md`)** (plain text with simple headings) | Tells the AI how to write (`editorial_guidelines.md`), what topics you want next (`topic_queue.md`), and what it already wrote (`published_history.md`). | Inside this `Medium` folder |
| **2. Pop-Up Queue Window** | **PowerShell (`.ps1`)** + **Windows Batch (`.cmd`)** | Opens the simple Windows box (`Add_Topics.cmd` → `Add_Topics_To_Queue.ps1`) so you can type topics and save them without touching code. | Inside this `Medium` folder |
| **3. Scheduled Automation Brain** | **JSON (`.json`)** + **Cron schedule** | Tells Antigravity when to wake up (`9:00 AM IST` daily or when you click **Run Now**) and gives it the step-by-step checklist. | Outside this folder (in your personal Antigravity config folder) |
| **4. Chat Shortcut (`/medium-story`)** | **Markdown Skill (`SKILL.md`)** | Lets you trigger the workflow by typing `/medium-story` in chat. | Outside this folder (in your personal Antigravity config folder) |
| **5. AI Superpowers Used During a Run** | Built-in AI tools | **Web Search** (finds facts/news), **Image Generator** (creates `cover.jpg` & `section.jpg`), and **Browser Tool** (opens `medium.com/new-story`, inserts Unsplash photos, adds 5 topics, saves Draft). | Built into Antigravity |

> **Important GitHub catch:** Notice rows 3 and 4 currently live **outside** your `Medium` folder! If you push to GitHub today without copying them in (see Document 2), people cloning your repo won't get the automation instructions.

---

## Question 3: What prerequisites are needed to run this on *any* machine?

Think of prerequisites in two buckets: **what everyone needs** vs. **what depends on their computer/AI tool**.

### A. Needed by Everyone (Any Machine)
1. **Git** — to download (`git clone`) the project from GitHub.
2. **A Medium account** — signed in inside the browser they will use.
3. **Internet connection** — to research trending news, search Unsplash photos, and save drafts on `medium.com`.
4. **An AI assistant** — Antigravity, Claude Code, Cursor, ChatGPT, or Grok.

### B. Extra Prerequisites Depending on Which Setup They Choose
- **Option 1: Using Antigravity (1-click full automation)**
  - Antigravity app installed.
  - Signed into Medium inside Antigravity's browser.
  - Project files placed cleanly (or using relative paths after Document 2's fixes).
- **Option 2: Using Cursor or Claude Code (full local + browser automation)**
  - Cursor or Claude Code installed.
  - **Node.js** (usually needed to run browser add-ons like Playwright MCP or Chrome DevTools MCP so the AI can click around Medium).
  - An image tool (or just rely on Medium's built-in Unsplash image picker, which needs zero external image tool!).
- **Option 3: Using the Windows Pop-Up Topic Box (`Add_Topics.cmd`)**
  - **Windows PC** (because `.cmd` and `.NET Windows Forms` only run on Windows).
  - On **Mac or Linux**, no extra app is needed—just open `topic_queue.md` in any text editor (or use a small Python script if you add one later).
- **Option 4: Using ChatGPT or Grok in a web browser**
  - Just a web browser! No installs needed—the user copies the prompt + files and pastes the generated story into Medium manually.

---

## Question 4: Simple Workflow & Architecture Diagrams

### Diagram 1: How One Automation Run Flows (Step-by-Step)

```mermaid
flowchart TD
    Start(["Start: 9:00 AM Daily Schedule, Run Now, or /medium-story"]) --> ReadFiles["Read Guidelines, Topic Queue, and History"]
    ReadFiles --> CheckQueue{"Is there a topic in topic_queue.md?"}
    CheckQueue -- "Yes" --> PickQueue["Pick the TOP item from Pending Topics"]
    CheckQueue -- "No" --> SearchTrend["Search web for today's trending topics"]
    SearchTrend --> DupCheck{"Already in published_history.md?"}
    DupCheck -- "Yes" --> SearchTrend
    DupCheck -- "No" --> PickTrend["Select best original topic"]
    PickQueue --> Research["Research facts & context on the web"]
    PickTrend --> Research
    Research --> WriteStory["Write 800-1,400 word SEO story + 5 topics"]
    WriteStory --> GenImg["Generate local cover.jpg & section.jpg"]
    GenImg --> SaveLocal["Save story.md & images in stories/YYYY-MM-DD-slug/"]
    SaveLocal --> OpenMed["Open medium.com/new-story in Browser"]
    OpenMed --> PasteBody["Enter Title, Subtitle & Body"]
    PasteBody --> Unsplash["Insert 2 Unsplash images via Medium '+' menu"]
    Unsplash --> AddTopics["Open '...' -> Change topics & save up to 5 topics"]
    AddTopics --> DraftSaved["Verify 'Draft Saved' (Never click Publish)"]
    DraftSaved --> UpdateLogs["Update published_history.md & move queue item to Processed"]
    UpdateLogs --> End(["Done! Ready for your review on Medium"])
```

---

### Diagram 2: Whole-Project Architecture (How All the Pieces Connect)

```mermaid
flowchart LR
    subgraph User["You (The Writer / Operator)"]
        U1["Double-click Add_Topics.cmd"]
        U2["Or edit topic_queue.md / ask in chat"]
        U3["Review & Publish Draft on Medium"]
    end

    subgraph Repo["GitHub Project Folder (Medium/)"]
        Q["topic_queue.md (To-Do Topics)"]
        G["editorial_guidelines.md (Writing & SEO Rules)"]
        H["published_history.md (Anti-Duplicate Log)"]
        GUI["Add_Topics.cmd + Add_Topics_To_Queue.ps1"]
        S["stories/YYYY-MM-DD-slug/ (story.md, cover.jpg, section.jpg)"]
    end

    subgraph Engine["AI Automation Layer (Antigravity / Other AI Tools)"]
        Sched["Trigger: Daily 9 AM / Run Now / Chat Command"]
        Web["Web Search Tool"]
        Img["Image Generator"]
        Brw["Browser Automation"]
    end

    subgraph Cloud["External Services"]
        Net["Live News & Web Sources"]
        Med["Medium.com (Draft Editor + Unsplash + Topics)"]
    end

    U1 --> GUI --> Q
    U2 --> Q
    Sched --> Q
    Sched --> G
    Sched --> H
    Sched --> Web <--> Net
    Sched --> Img --> S
    Sched --> S
    Sched --> Brw <--> Med
    Brw --> H
    Med --> U3
```

---

### Quick Summary of the Diagrams
- **Top to Bottom (Workflow):** Check queue first -> pick trending topic only if queue is empty -> research -> write -> save locally -> paste into Medium -> add Unsplash photos + 5 topics -> save draft -> update history.
- **Left to Right (Architecture):** You feed topics -> Project folder stores rules, queue, history, and saved stories -> AI Engine connects those files to Web Search, Image Generation, and Medium.com -> You review and publish whenever you want!
