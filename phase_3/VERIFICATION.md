# Phase 3 — Verification

## SOLID Self-Check

- [x] **S** — Each class has exactly one reason to change.
  - `ConsoleHandler` only prints to terminal.
  - `FileHandler` only appends to a log file.
  - `HtmlDashboard` only manages the HTML page.
  - `EventRouter` only dispatches events to handlers.
  - `LifeTrack` only handles the CLI menu loop.
  - `Event` only carries data — no I/O, no display logic.

- [x] **O** — Added `HtmlDashboard` by creating one new file (`html_dashboard.rb`).
  - Did not open `event_router.rb` to add it.
  - The only file edited was the entry-point `lifetrack.rb` (wiring).

- [x] **L** — Any handler can be swapped for another in the registered list.
  - `EventRouter` calls `handle(event)` on all handlers interchangeably.
  - Can replace `ConsoleHandler` with `SlackHandler` and everything still works.

- [x] **I** — The shared interface (`Handler`) has exactly one method: `handle(event)`.
  - No output class is forced to implement unused methods.
  - `NotImplementedError` enforces the contract at runtime.

- [x] **D** — `EventRouter` depends only on the `Handler` abstraction.
  - File `event_router.rb` contains zero references to concrete class names.
  - Zero concrete names appear in `handler.rb`, `console_handler.rb`, `file_handler.rb`, or `html_dashboard.rb`.
  - Concrete wiring happens only in `lifetrack.rb`.

---

## Build Requirements Checklist

- [x] A single dispatched event triggers every registered output simultaneously
- [x] The router never references any output by name — only the shared interface
- [x] Adding a new output means creating one new file; nothing existing changes (except the entry-point wiring)
- [x] Each output class does exactly one thing and has no knowledge of the others
- [x] The shared interface enforces its contract at runtime — `NotImplementedError` raises if `handle` is missing

---

## Bonus — Architect's Test (Slack Notifications)

**Q1: What would you name the new class and where would it live?**
> `SlackHandler` in `slack_handler.rb` alongside the other handlers.

**Q2: What is the one method it must implement?**
> `handle(event)` — the single method defined in the `Handler` interface.

**Q3: List every existing file you would open to plug it in.**
> Only `lifetrack.rb` — to register the handler: `@router.register(SlackHandler.new(webhook_url: ENV['SLACK_WEBHOOK_URL']))`

**Q4: If that list includes the router or the shared interface — stop. Name the violated principle and fix the design before touching any code.**
> That list does NOT include the router (`event_router.rb`) or the shared interface (`handler.rb`). If it did, **Open/Closed Principle (O)** would be violated — we'd be modifying existing, working code to extend behavior instead of creating new code.

---

## Files Created

| File | Purpose |
|------|---------|
| `event.rb` | Data class carrying `type`, `description`, `duration`, `timestamp` |
| `handler.rb` | Abstract base class / shared interface with `handle(event)` |
| `console_handler.rb` | Prints event to terminal |
| `file_handler.rb` | Appends event to `lifetrack.log` |
| `html_dashboard.rb` | Regenerates `dashboard.html` on every event (3rd output pick) |
| `event_router.rb` | Dispatches events to all registered handlers |
| `lifetrack.rb` | CLI entry point — menu loop + wiring |
| `slack_handler.rb` | Bonus — sends event to Slack via webhook |
