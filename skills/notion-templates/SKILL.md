---
name: notion-templates
description: Creates Notion database templates through the Notion connector and hands the default-template click to the browser. Part of the Notion Operator team; used by the Page Designer, who owns route 7, and the Browser Hand for the default click.
---

# /notion-templates

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
Route 7: "make this a template", "new rows should start with this", "save this look as a template". Route 7 owns the whole job. Route 4 (the Browser Hand) only does the default-template click and template duplicates, from a click list this skill writes; the gated default click is made by the session that holds the user's yes.

## Steps
The click paths are in `../notion-operator/knowledge/database-templates.md`.
1. Decide the content of the template page with the user. If they did not say what it holds, propose it in the plan for them to approve. If it should hold a custom block, the block must already be deployed.
2. If the template needs a button or custom block that lives on another template, do not rebuild it. The Browser Hand duplicates that template in the app so the button carries, then edits the copy.
3. Otherwise create the template with the connector (create a page under the data source with the template option on).
4. Give it a clear name that says what it is.
5. Setting it as the default is app-only, and always a STOP (team `SKILL.md` section 3): it changes every new row, and it likely replaces the default the database already has (general Notion behaviour, not tested here). Read back the current default, tell the user what it is, and ask. Only on a yes, the session that holds that yes makes the click itself, following the Browser Hand's click path (/notion-browser); a Browser Hand running as a helper prepares the path and stops at the gate.
6. Test row: ask first. Only on a yes, make one test row from the template, name it clearly as a test, check it on screen, then report its name and when it was made, and trash it only on the user's yes.

## Checks before done
- The template shows in the template list.
- If a test row was approved: it shows the content, buttons and custom blocks, and it was reported for trashing.
- The default is set only if the user said yes.

## Read
`../notion-operator/knowledge/database-templates.md`, `../notion-operator/knowledge/buttons.md`, `../notion-operator/knowledge/custom-blocks-views-pages.md`, `../notion-operator/knowledge/connector-syntax-examples.md`
