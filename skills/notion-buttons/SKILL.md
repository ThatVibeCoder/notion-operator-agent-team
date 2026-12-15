---
name: notion-buttons
description: Reads, copies and re-points Notion buttons in the app, since the Notion connector cannot see or create them. Uses your browser automation. Part of the Notion Operator team; used by the Browser Hand.
---

# /notion-buttons

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
"What does this button do", "copy this button to the other pages", "add a back button", "this copied back button opens the wrong page" (for a button that was already on the page, this skill reads it and tells the user what to change in the app; it does not edit it).

## Steps
The click paths are in `../notion-operator/knowledge/buttons.md`. Follow them exactly.
1. To read a button: "Read a button". The handle and the gear show only on hover. The panel's save control is named Done (there is no Save): never click Done when you are only reading. Close the panel by clicking the gear again; Escape does not close it.
2. To copy a button to another page: "Copy a button to another page". Read every action on the source button first (step 1 of that recipe); copy only when every action can be read. Copy, navigate and paste are three separate steps. Re-fetch the target page right before you write to it, and stop if it differs from your plan (`../notion-operator/knowledge/shared-editing.md`). In the menu at the far right of the pasted block choose Dismiss (the plain copy), not "Paste and sync" and not "Link to page".
3. Screenshot after pasting. If the paste shows text from another agent, undo at once.
4. To make a copy open a different page: "Re-point a copied button", numbered steps 1 to 9 in `../notion-operator/knowledge/buttons.md`. Do them in that order and skip none. Re-point only the copy you pasted in this same run. A button that was already on the page before this run is not a job for this recipe: tell the user; they change it in the app. Before any edit, read every action in the gear panel: the button must have exactly one action, and it must be a readable open-page action. Confirm it is a plain copy, not a synced block: you chose Dismiss in this run and the screenshot shows it. If it is synced, or you are not sure: STOP and tell the user, because Done would change every synced copy at once, and that is a bulk change. If any of this does not hold, close the panel with the gear and STOP. Then, in order: click the page name in the action row and paste the target page's full link in the page picker (steps 2 and 3). Pick the one result; if the pasted link does not return exactly one result, close the panel with the gear and STOP (step 4). Read the action row again: it must name the target page, and if it does not or you cannot tell, close the panel with the gear and STOP (step 5). Re-fetch the page right before you save, and if it shows a change you did not make, close the panel with the gear and STOP; then click Done (step 6). Done is right here and only here, because you are changing the target on purpose. Reload, re-read the panel, then click to test (steps 7 to 9).
5. Pasting one plain button the user asked for adds one plain block. Adding one plain block or one plain page the user asked for is not on the STOP list. Everything on the list in `../notion-operator/SKILL.md` section 3 still needs a yes, custom blocks included. The same button on many pages is a bulk change. A bulk change is one change across many rows or pages (route 6).
6. To check a button by clicking it (for example a back button): read every action first. Click only if every action just opens a page; anything else needs the user's yes for that click. If you cannot read every action, never click it, even with a yes.
7. For many pages, prefer a template that holds the button (`../notion-operator/knowledge/database-templates.md`).

## Checks before done
- The button shows on the target page.
- After a reload, its gear panel was read again and shows exactly one action, the right one.
- A back button was clicked and landed on the right page.
- No panel was closed with Done on a button you only read.
- It is a plain copy, not synced.
- A re-pointed button was pasted in this run. No button that was already on the page was re-pointed.
- The page was re-fetched right before the paste and right before Done.

## Read
`../notion-operator/knowledge/buttons.md`, `../notion-operator/knowledge/shared-editing.md`
