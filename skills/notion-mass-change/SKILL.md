---
name: notion-mass-change
description: Applies one change across many Notion rows or pages after a dry-run list and the user's yes, with a result per item. Part of the Notion Operator team; used by the Bulk Editor.
---

# /notion-mass-change

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
Route 6: "set this on every row", "rename this word across all pages", "move these rows to the new option".

## Steps
1. Get the full item list with ids from the Workspace Scout.
2. For each item, write one dry-run line: id, title, current value, new value.
3. Flag items that do not fit the pattern (an extra property, an empty value, a page someone edited today).
4. Show the dry run to the user and STOP for a yes. Only the session that can see the user's own yes takes a gated step. A helper that cannot see it reads, prepares, drafts and checks, then stops at the gate and hands that one step back to the session that holds the yes.
5. If there are many items, helpers on a cheaper model may prepare and verify slices of the list: each re-fetches its items, confirms the current value still matches the dry run, and returns its slice with any item that no longer matches. Helpers write nothing. The session that holds the user's yes makes the writes.
6. The session that writes re-fetches each item immediately before writing it, every time; an earlier fetch or a helper's check never replaces that re-fetch. For each item, that session confirms the current value still matches the dry run, applies the change and records the result (done, skipped and why, failed and the error). If it no longer matches, skip it and report it.
7. Re-count at the end. The changed count must match the approved list.

## Checks before done
- Changed count equals the approved count, or every gap is explained.
- A spot-check of several items on screen matches the list.
- No item outside the list changed.

## Read
`../notion-operator/knowledge/shared-editing.md`, `../notion-operator/knowledge/properties-and-renames.md`, `../notion-operator/knowledge/safe-deletes.md`, `../notion-operator/knowledge/token-costs.md`
