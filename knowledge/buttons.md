# Buttons

## What is true
Notion buttons are invisible to the connector except as a placeholder. Tested 2026-12.

- A fetch shows a button as an `unknown` tag with `alt="button"`. It does not show what the button does.
- The connector cannot read or create a button (tested). Whether it can edit or run one: Unverified.
- When you replace a page's whole content through the connector, a button survives only if its `unknown` tag is in the new text.
- In the app, a button's settings live behind a gear: a When and Do panel. The drag handle (left of the button) and the gear (right of it) show only while you hover the button.
- The gear panel has no control named Save. Its save control is Done. Escape does not close the panel: click the gear again to close it without saving, or leave the page. (Done on three buttons, 2026-12-12.)
- After a paste, a small menu shows at the far right of the pasted block with three choices: Dismiss, Paste and sync, Link to page. Dismiss keeps a plain copy. "Paste and sync" makes a synced block. "Link to page" is also wrong for a button.
- Pasting on an empty line replaced that line. No empty block was left behind (seen on three buttons, 2026-12-12).
- A pasted copy keeps the actions of the button it came from (inferred: each of three copied back buttons had to be re-pointed, 2026-12-12). Treat a copied back button as still opening the old page until you have read its panel.

## How to do it
**Read a button.**
1. Hover the button. Click the gear at its right.
2. Read the When and Do panel. Write down every action.
3. Click the gear again to close the panel without saving. Never click Done when you are only reading, even if you changed nothing.

**Copy a button to another page.**
1. Read every action on the source button first ("Read a button"). Copy it only when every action can be read. Then hover the button and click its drag handle. It selects the button and opens a menu.
2. Press Escape. The selection stays.
3. Copy.
4. In a separate step, open the target page. Re-fetch it right before you write to it (`shared-editing.md`, "Before every edit"). If it differs from your plan, stop and say what changed.
5. Click the end of the title, press End, then Return.
6. Paste. In the menu at the far right of the pasted block, choose Dismiss to keep it a plain copy.
7. Screenshot. The button sits on the line under the title, with no empty line left over.
8. If the copy must open a different page, re-point it (next).

Pasting one plain button the user asked for adds one plain block. Adding one plain block or one plain page the user asked for is not on the STOP list (team `SKILL.md` section 3). Everything on the list in SKILL.md section 3 still needs a yes, custom blocks included. The same button on many pages is a bulk change. A bulk change is one change across many rows or pages (route 6).

**Re-point a copied button.** For a button whose one action opens a page. Done on three back buttons, 2026-12-12.
1. To start: hover the button and click the gear at its right. Re-point only the copy you pasted in this same run. A button that was already on the page before this run is not a job for this recipe: tell the user; they change it in the app. Before any edit, read every action in the gear panel: the button must have exactly one action, and it must be a readable open-page action. Confirm it is a plain copy, not a synced block: you chose Dismiss in this run and the screenshot shows it. If it is synced, or you are not sure: STOP and tell the user, because Done would change every synced copy at once, and that is a bulk change. If any of this does not hold, close the panel with the gear and STOP.
2. In the action row that reads "Open ... in Full page", click the page name. Full page is one of several open modes (side peek and center peek are others), so the row may name another mode.
3. In the page picker, paste the full link of the target page. A pasted link returned exactly one result (seen on three buttons, 2026-12-12). Typing a name can return many pages with the same name.
4. Pick that one result. If the pasted link returns no result or more than one, close the panel with the gear and STOP.
5. Read the action row again. It must now name the target page. If it does not, or you cannot tell, close the panel with the gear and STOP.
6. Re-fetch the page right before you save (`shared-editing.md`, "Before every edit"). If it shows a change you did not make, close the panel with the gear, STOP and say what changed. Then click Done. This is the one time Done is right: you are changing the target on purpose.
7. Reload the page.
8. Open the gear panel again and re-read it. It must show exactly one action, and that action opens the target page. Close the panel with the gear, not Done.
9. Click the button to test it. It is allowed because you just read every action and the one action only opens a page. Check it lands on the target page, then go back.

**Many pages need the same button.** Put it in a database template, and make new templates by duplicating that one in the app (`database-templates.md`).

**Back buttons.** A common pattern: a button at the top of a page that opens another page. Decide the rule once (for example "every back button opens the parent page"). To check one, first read every action in its gear panel ("Read a button"). STOP: click it only if every action just opens a page. An action that does more (it edits a property, adds a row, sends something) needs the user's yes for that click. If you cannot read every action, never click it, even with a yes (team `SKILL.md` section 3).

## What goes wrong
- A content replace without the `unknown` tag deletes the button. There is no warning.
- Pasting or clicking Done from an old fetch. Someone may have changed the page since. Re-fetch right before each write.
- Pasting synced by mistake. Editing one copy then changes all of them.
- Re-pointing a button that was on the page before this run. This recipe is only for the copy you pasted in this run. If the older button is synced, Done changes every copy.
- The clipboard is shared between agents on the same machine. A paste once brought in another agent's text. Copy and paste back to back, and screenshot after.
- A browser safety check may reject one batch that copies, navigates and pastes. Split it into three calls.
- Clicking Done in the gear panel while reading can change the button. Close with the gear.
- Pressing Escape and thinking the gear panel closed. It did not.
- Leaving a copied back button pointing at the page it was copied from.
- Checking the gear panel without a reload after a re-point. Reload first, then re-read.
- A custom block near the button may show "Some linked records are unavailable" for a moment while you edit (seen once, 2026-12-12). Reload before you call it damage.
- Clicking a button to test it before reading its actions. A button named "Back" can also have actions that change data.
