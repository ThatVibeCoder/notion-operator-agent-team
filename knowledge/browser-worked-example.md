# Browser worked example

The knowledge files write click paths in plain words ("hover the button, click the gear"). This file shows one path written out as the generic actions most browser automation tools have, so you can map them onto your own tool. The action names below are generic, not any one tool's names.

## What is true
Most browser tools offer the same handful of actions: open a tab, go to a url, read the page (a snapshot or the visible text), find an element, hover, click, press a key, take a screenshot, close the tab. A Notion click path is a list of these.

## How to do it
**Example: read what a button does** (from `buttons.md`, "Read a button"). It changes nothing.

| # | Plain words | Generic action |
|---|---|---|
| 1 | Make sure no other agent uses the browser | Ask the session that runs the team; do not start if a tab of another agent is active |
| 2 | Open your own tab (or use the tab the session named) | `open_tab` |
| 3 | Go to the page | `navigate(url of the page)` |
| 4 | Find the button | `read_page`, then `find("button named Back")` |
| 5 | Hover it. The handle (left) and the gear (right) show only on hover | `hover(button)` |
| 6 | Click the gear | `find("gear at the right of the button")`, then `click(gear)` |
| 7 | Read the When and Do panel | `screenshot`, then `read_page` and write the panel down |
| 8 | Close without saving | `click(gear)` again. Escape does not close this panel. Never `click(Done)` when you only read |
| 9 | Prove nothing changed | `screenshot` |
| 10 | Close your tab (a tab the session named: leave it open, on the page it started on) | `close_tab` |

Rules that hold for every path:
- One action per step for anything that copies, navigates or pastes. A browser safety check may reject a batch that does all three.
- A screenshot after every step that changes something.
- Stop at every step the team's `SKILL.md` section 3 names (a delete, a share, Apply to all pages, Set as default, a deploy, an access grant) and get the user's own yes. Only the session that can see the user's own yes takes a gated step. A helper that cannot see it reads, prepares, drafts and checks, then stops at the gate and hands that one step back to the session that holds the yes.
- A Notion AI build has its own click list in `talking-to-notion-ai.md`, "The clicks".

## What goes wrong
- Clicking by screen position after the page scrolled. Find the element again before each click.
- Reusing another agent's tab. Open and close your own, unless the session that runs you named a tab to use; then leave that tab open, on the page it started on.
- Skipping the last screenshot, so nobody can see where a failed run stopped.
