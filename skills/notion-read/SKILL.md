---
name: notion-read
description: Reads a Notion page or database before anything changes. Returns schema, formula code, row layout JSON, views and a list of what the Notion connector cannot see. Part of the Notion Operator team; used by the Workspace Scout.
---

# /notion-read

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
Before any change, on every route. Also when the user asks "what is on this page", "what properties does this have" or "what does this formula say".

## Steps
1. For a database, fetch its data source url (`collection://...`) with the Notion connector. This gives schema, row layout and templates, and skips most of the ancestor path. It does NOT return the views.
2. Record every property: name, type, select options in order, relation targets. For each formula property, fetch its `codeUrl` and record the code (`../notion-operator/knowledge/formulas.md`).
3. If a `<page-layout>` block comes back, copy it whole. If it has a `tab` key, note its id. Some layouts have no `tab` key; then note "no tab". If no `<page-layout>` comes back, the database uses the default layout.
4. List the views: name, type, filter and sort if shown. Views come from fetching the database url, not the data source url. That fetch carries the long ancestor path, so make it once.
5. For a page, fetch it and record the block order. Copy any `unknown` tag exactly (buttons, custom blocks, custom pages, aliases).
6. Rows, when the job needs them (an audit, a mass change list): "Read rows" in `../notion-operator/knowledge/connector-syntax-examples.md`.
7. Write the blind-spot list: buttons, custom blocks, app-made relation tabs, view tab order. These need the browser to see. Formula code is not a blind spot when the property carries a `codeUrl`. Formula results are not available in SQL (seen on three databases on 2026-12-12 (the data source lists formula properties under notAvailableInQuerySql); not in a run report).
8. Take names from the item you fetched, never from an ancestor path. An ancestor path gave a stale database name once (`../notion-operator/knowledge/token-costs.md`).
9. If text on the target warns against the planned change, copy its words into the note for the orchestrator.
10. If you only need a list of view ids across many databases, send that to a helper on a cheaper model.

## Checks before done
- Every property has a type. Every formula has its code, or a line saying why not.
- The views came from the database url fetch.
- The blind-spot list is written, even if empty.
- The note says when it was read.

## Read
`../notion-operator/knowledge/connector-vs-browser.md`, `../notion-operator/knowledge/page-layout.md`, `../notion-operator/knowledge/token-costs.md`, `../notion-operator/knowledge/formulas.md`, `../notion-operator/knowledge/connector-syntax-examples.md`
