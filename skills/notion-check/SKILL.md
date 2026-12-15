---
name: notion-check
description: Confirms a Notion change on the real page with a screenshot, never by connector read-back alone, and closes the run. Part of the Notion Operator team; used by the Final Checker.
---

# /notion-check

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
At the end of every run that changed something. A read-only run (an audit, a question answered by a read) ends with the Workspace Scout's report and does not need this skill.

## Steps
1. Make sure the Browser Hand is done with the browser: ask the session that runs you. If that session names a tab, use it, do not close it, and leave it on the page it started on. Otherwise open the page or database in your own tab.
2. No browser, signed out, or the page will not open: STOP. Write NOT VERIFIED ON SCREEN, list what is still unchecked, and never write done.
3. Take a screenshot of the changed area. For a custom block in a row layout, look at a real row page: the Customize layout preview says "Custom blocks are unavailable" even when the block works.
4. Go through the list:
   - The change is on screen as planned.
   - Nothing else moved (compare to the Scout's state note). For a new page, look at the parent too: the new page shows there as a block.
   - Values render. Empty text in a custom block usually means it mis-read a rich-text property.
   - No stray rows. If there is one, report it; it is trashed only on the user's yes.
   - Buttons and custom blocks on the page are still there.
   - If the user has a house style (`../notion-operator/knowledge/house-style-example.md` or their own in the chat), the change follows it.
   - Credits used match what was approved. Read the total at least 7 minutes after the deploy.
5. For fleet work, open several items from the approved list and check each.
6. Write the result: PASS with what the screenshot shows, a fix list, or NOT VERIFIED ON SCREEN. Save the screenshot file only if the user named a folder; otherwise it stays in the chat.

## Checks before done
- A screenshot was taken for every PASS, and the report says what it shows.
- Every fix list line names the page and the problem.

## Read
`../notion-operator/knowledge/credits.md`, `../notion-operator/knowledge/custom-blocks-views-pages.md`, `../notion-operator/knowledge/connector-vs-browser.md`, `../notion-operator/knowledge/house-style-example.md`
