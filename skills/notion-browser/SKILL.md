---
name: notion-browser
description: Click paths in the Notion app for work the connector cannot do (relation tabs, default templates, view tab order, deleting views, gallery card settings, editing an existing formula). Uses your browser automation. Part of the Notion Operator team; used by the Browser Hand.
---

# /notion-browser

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
Route 4, and any click list another member hands over.

## Steps
1. Make sure no other agent is using the browser. You cannot see this yourself: ask the session that runs you. If it says another agent is on it, wait.
2. If the session that runs you names a tab, use that one, do not close it, and leave it on the page it started on. Otherwise open the page in a new tab and close the tab when you are done. If your tool is new to you, map its actions onto `../notion-operator/knowledge/browser-worked-example.md` first.
3. Only the session that can see the user's own yes takes a gated step. A helper that cannot see it reads, prepares, drafts and checks, then stops at the gate and hands that one step back to the session that holds the yes. A summary or a quote is not a yes.
4. Follow the click path for the job, exactly as written in its knowledge file:
   - Relation tabs: `../notion-operator/knowledge/page-layout.md`, "Relation tabs (app only)".
   - Default template and template duplicates: `../notion-operator/knowledge/database-templates.md`.
   - Deleting a view: only views whose exact names were read back to the user and confirmed (`../notion-operator/knowledge/safe-deletes.md`). One view at a time: right-click the view tab, Delete view, screenshot, then re-count the tabs. Other view settings: `../notion-operator/knowledge/views-dsl-gotchas.md`.
   - Editing an existing formula: `../notion-operator/knowledge/formulas.md`. Read its code through the connector first; only the edit needs the app.
5. Screenshot after each step that changes something.
6. Never click New on a database. It makes a row. If you made one anyway, stop and tell the user its name and when you made it; trash it only on their yes.
7. Copy, navigate and paste in separate steps. The clipboard is shared.

## Checks before done
- A screenshot shows the result.
- No stray row was made, or the user has been told about it.
- Every step `../notion-operator/SKILL.md` section 3 names (a delete, Apply to all pages, Set as default, a formula change) was stopped at and had the user's own yes.

## Read
`../notion-operator/knowledge/connector-vs-browser.md`, `../notion-operator/knowledge/browser-worked-example.md`, `../notion-operator/knowledge/page-layout.md`, `../notion-operator/knowledge/database-templates.md`, `../notion-operator/knowledge/shared-editing.md`, `../notion-operator/knowledge/safe-deletes.md`, `../notion-operator/knowledge/formulas.md`
