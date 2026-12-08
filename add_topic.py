#!/usr/bin/env python3
"""Cross-platform helper to add topics or URLs to topic_queue.md (Windows, macOS, Linux)."""

from pathlib import Path
import sys

QUEUE_PATH = Path(__file__).resolve().parent / "topic_queue.md"


def parse_queue(path: Path) -> tuple[list[str], list[str]]:
    pending: list[str] = []
    processed: list[str] = []
    if not path.exists():
        return pending, processed

    section = "pending"
    for raw in path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if line.startswith("## Pending Topics"):
            section = "pending"
            continue
        if line.startswith("## Processed Topics"):
            section = "processed"
            continue
        if not line or line.startswith("#") or line.startswith("<!--") or line == "-->":
            continue
        if line.startswith(("Put one topic", "The automation always", "Only when")):
            continue
        if section == "pending":
            cleaned = line.removeprefix("- [ ] ").removeprefix("- ").strip()
            if cleaned:
                pending.append(cleaned)
        else:
            processed.append(line)
    return pending, processed


def save_queue(path: Path, pending: list[str], processed: list[str]) -> None:
    lines = [
        "# Medium Topic Queue",
        "",
        "Put one topic, reference, or news URL per line under **Pending Topics** (any plain line, bullet, or `- [ ]` checkbox works).",
        "The automation always processes the **top** pending item first, then moves it to **Processed Topics**.",
        "Only when **Pending Topics** is completely empty will it research a trending topic automatically.",
        "",
        "## Pending Topics",
    ]
    for item in pending:
        clean = item.strip().removeprefix("- [ ] ").removeprefix("- ").strip()
        if clean:
            lines.append(f"- [ ] {clean}")
    lines.extend(["", "## Processed Topics"])
    lines.extend(p for p in processed if p.strip())
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> None:
    pending, processed = parse_queue(QUEUE_PATH)

    if len(sys.argv) > 1:
        new_items = [arg.strip() for arg in sys.argv[1:] if arg.strip()]
        pending.extend(new_items)
        save_queue(QUEUE_PATH, pending, processed)
        print(f"Added {len(new_items)} topic(s). Total pending: {len(pending)}")
        return

    try:
        import tkinter as tk
        from tkinter import messagebox

        root = tk.Tk()
        root.title("Medium Topic Queue Editor")
        root.geometry("680x460")

        tk.Label(
            root,
            text="Enter or paste topics, references, or news URLs (one per line):",
            anchor="w",
            justify="left",
            padx=12,
            pady=10,
        ).pack(fill="x")

        box = tk.Text(root, wrap="word", font=("Segoe UI", 10))
        box.pack(fill="both", expand=True, padx=12, pady=4)
        box.insert("1.0", "\n".join(pending))

        def on_save() -> None:
            updated = [ln.strip() for ln in box.get("1.0", "end").splitlines() if ln.strip()]
            save_queue(QUEUE_PATH, updated, processed)
            messagebox.showinfo("Saved", f"Saved {len(updated)} pending topic(s) to topic_queue.md.")

        btn_row = tk.Frame(root, pady=10, padx=12)
        btn_row.pack(fill="x")
        tk.Button(btn_row, text="Save Queue", command=on_save, width=14).pack(side="right", padx=4)
        tk.Button(btn_row, text="Close", command=root.destroy, width=10).pack(side="right")
        root.mainloop()
    except Exception:
        print("Enter topics or news URLs one per line (empty line to save):")
        entered: list[str] = []
        while True:
            line = input("> ").strip()
            if not line:
                break
            entered.append(line)
        if entered:
            pending.extend(entered)
            save_queue(QUEUE_PATH, pending, processed)
            print(f"Saved! Total pending: {len(pending)}")


if __name__ == "__main__":
    main()
