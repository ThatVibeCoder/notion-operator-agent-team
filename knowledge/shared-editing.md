# Shared editing

## What is true
Other people and other agents may edit the same page while you work. The user may be watching and changing it at the same moment. Seen during one long session in 2026-12.

- A content edit through the connector matches old text and replaces it. If someone moved or changed that text, the match fails.
- A match failure usually means the page changed under you, not that you made a typo.
- The browser and its clipboard are shared between agents on the same machine. One paste brought in another agent's text.
- A browser safety check may reject one batch that copies, changes page and pastes.

## How to do it
**Before every edit.**
1. Re-fetch the page. The session that writes re-fetches each item immediately before writing it, every time; an earlier fetch or a helper's check never replaces that re-fetch.
2. Build your match text from the fresh fetch.
3. If the page differs from your plan, stop and say what changed.

**If a match fails.**
1. Do not retry with a looser match.
2. Re-fetch. Find what moved.
3. If someone else made the change, never undo it. Work around it or ask.

**Browser work.**
1. Only one browser agent at a time. You cannot see other agents' tabs yourself: ask the session that runs you whether the browser is free. Fleets do connector reads and checks, never browser work; the session that holds the user's yes makes the writes.
2. Copy, navigate and paste in three separate steps.
3. Screenshot after every paste. Undo at once if the paste is wrong.
4. If the session that runs you names a tab, use that one, do not close it, and leave it on the page it started on. Otherwise open your own tab and close it when you are done.

**When the user is editing too.** Make one small change, say what changed, and stop. Small visible steps are easier for both of you to follow than a big batch.

## What goes wrong
- Editing from a fetch made ten minutes ago, which overwrites the user's newer change.
- Undoing a change you did not make, because it looked wrong.
- Calling a flicker damage. While one block was being edited, a custom block nearby showed "Some linked records are unavailable" for a moment (seen once, 2026-12-12). Reload the page before you report it.
- Two browser agents at once. Clicks land in the wrong tab and pastes mix.
- A long batch of browser actions that fails halfway, with no screenshot to show where.
