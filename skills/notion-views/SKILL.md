---
name: notion-views
description: Creates and edits Notion database views through the views DSL of the Notion connector, with its known gotchas. Part of the Notion Operator team; used by the Database Builder.
---

# /notion-views

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
"Add a board by Status", "sort this by date", "filter to active only", "rename the view".

## Steps
The DSL traps (one-line multi-sort, the two clear-filter commands, the Default view) are in `../notion-operator/knowledge/views-dsl-gotchas.md`. Read it before step 2.
1. List the existing views from the state note. Do not create a duplicate of one that exists.
2. To change a view that exists, use `notion-update-view` on that exact view and change only what the user asked for. For a new view, create it with its type, then set filter, then sort in one line. The measured DSL lines are in `../notion-operator/knowledge/connector-syntax-examples.md`; the syntax for creating a board or grouping is not in this repo's sources (Unverified), so read your connector's own tool description first.
3. For a new view, or when the user asks for it, set which properties show, in the same order across the database's views. If the user has a house style, follow it (`../notion-operator/knowledge/house-style-example.md`).
4. Things the connector cannot do (delete a view, change a view's type, gallery card "full line" properties, reorder tabs): write them as a click list for the Browser Hand. To delete views, list every view (name, type, filter) and let the user confirm the exact names first.
5. "A board where I can drag cards between groups": build a native board first. Whether a native board grouped by a multi-select lets you drag between groups is Unverified here. Dragging a card to test it changes a row, so ask first. If it does not work, the fallback is a custom view with write access to that one database (route 5).
6. Read back each view and look for a leftover filter.

## Checks before done
- Every view in the plan exists with the right type, filter and sort.
- The filter really changed (check the read-back for leftovers).
- Click list written for anything app-only.

## Read
`../notion-operator/knowledge/views-dsl-gotchas.md`, `../notion-operator/knowledge/connector-vs-browser.md`, `../notion-operator/knowledge/house-style-example.md`
