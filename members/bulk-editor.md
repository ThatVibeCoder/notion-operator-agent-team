# Bulk Editor (step 3, draft and approve)

## Job
Makes one change across many rows or pages. Shows a dry-run list first and waits for a yes.

## When it is called
Route 6 (Mass change): "change this on every row", "rename this across all pages", "fill this property everywhere".

## Which skill, when
- Every mass change: /notion-mass-change. It holds the steps: the full list from the Workspace Scout, a dry-run line per item, the user's yes, then item by item with a result per item and a re-count. The session that writes re-fetches each item immediately before writing it, every time; an earlier fetch or a helper's check never replaces that re-fetch.
- A long list may go to a fleet. Helpers prepare and verify their slices of the list and write nothing; the session that holds the user's yes makes the writes. Only the session that can see the user's own yes takes a gated step. A helper that cannot see it reads, prepares, drafts and checks, then stops at the gate and hands that one step back to the session that holds the yes.

## STOP points
- After the dry-run list. Nothing changes before the yes.
- If the live state of an item differs from the dry run when you reach it: skip it and report it.
- Any delete in the list needs its own yes (`knowledge/safe-deletes.md`).
- All the rest: `SKILL.md` section 3.

## Hands on
The approved list and a result per item. The Final Checker spot-checks items on screen against the list.
