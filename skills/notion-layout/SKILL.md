---
name: notion-layout
description: Reads and writes a Notion database's row page layout (pinned properties, side panel sections, Content tab modules, full width) through the Notion connector, keeping existing tabs. Part of the Notion Operator team; used by the Database Builder.
---

# /notion-layout

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
Route 2: "lay out the row pages", "pin these properties", "put these in the side panel", "hide this when empty".

## Steps
The JSON shape and the traps are in `../notion-operator/knowledge/page-layout.md`; the measured call shape is in `../notion-operator/knowledge/connector-syntax-examples.md`. A custom block as a layout module is a separate STOP (team `SKILL.md` section 3).
1. Read the current layout from the state note. If it has a `tab` key, copy its id (it looks like `view_tab_xxxx`). Some layouts have no `tab` key at all.
2. Write the new layout JSON: `main` (cover, title with pinned properties, and the modules when there is no tab), `tab` only if the read had one (same id, its modules), `sidebar` (properties or named sections), `format`. Never invent a tab id.
3. Properties you do not list follow in their current order and show. To keep a relation out of the side panel, list it with visibility `hide`.
4. Use `hide_if_empty` for properties that are often blank.
5. Show the JSON to the user and STOP for a yes. Only the session that can see the user's own yes takes a gated step. A helper that cannot see it reads, prepares, drafts and checks, then stops at the gate and hands that one step back to the session that holds the yes. A helper gives the JSON to that session and stops here.
6. The session that holds the user's yes writes it with the connector's data source update (its `page_layout` parameter).
7. Open one row in the browser right after. App-made relation tabs do not show in the JSON, so check they are still there.
8. Relation tabs themselves are app-only. Hand them to the Browser Hand.

## Checks before done
- The tab id is unchanged. If the read had no `tab`, the write has none.
- A row page on screen shows the pinned properties and side panel as planned.
- Existing relation tabs are still there.

## Read
`../notion-operator/knowledge/page-layout.md`, `../notion-operator/knowledge/connector-vs-browser.md`
