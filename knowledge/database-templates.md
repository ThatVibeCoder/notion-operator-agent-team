# Database templates

## What is true
A database template is a page that new rows can start from. Tested 2026-12.

- The connector can create a template: create a page under the data source with the template option on (`as_template`).
- The connector cannot set the default template. That is a click in the app. Afterwards you can read back the database's default template field to confirm.
- A template can hold buttons and custom blocks. A row made from it gets them.
- In testing, a row made from a template with a custom block got the block. It showed its empty state. The block reads the page it sits on.
- Rebuilding a template from scratch loses any button you cannot create through the connector.

## How to do it
**Create through the connector.** Build the page content, then create it as a template under the data source. Name it for what it gives, for example "Project with summary".

**Set the default (app).** Always a STOP (team `SKILL.md` section 3): it changes every new row. Read back the current default first and tell the user what it is. Route 7 owns the template; the Browser Hand writes only this click path. The session that holds the user's yes makes the click itself; a Browser Hand running as a helper prepares the path and stops at the gate.
1. Click the small arrow next to New. Not New itself, which makes a row.
2. On the template, open its menu, Set as default, then "For all views".
3. Read back the default template to confirm.

**Make a variant of an existing template (app).** Use this when the template has a button that must carry.
1. Arrow next to New, then the template's menu, Duplicate.
2. On the copy, menu, Edit.
3. Triple-click the title to rename it. Select-all did not select the title in testing.
4. To swap a block: hover it and click the drag handle. STOP: Delete removes the block, so ask the user first (team `SKILL.md` section 3) and wait for a yes for that block. Only then click Delete and type the new block's slash command.

**Test.** Ask first: a test row is a real row. Only on a yes, create one row from the template, name it clearly as a test, look at it, then tell the user its name and when you made it, and trash it only on their yes.

## What goes wrong
- Clicking New instead of its arrow creates a real row. Stop, tell the user its name and when you made it, and trash it only on their yes. Re-count after (`safe-deletes.md`, "Stray rows").
- Setting a default changes every new row, also other people's. STOP and ask, on every database.
- A test row left behind looks like real data. Name it clearly as a test and remove it with a yes.
- Custom blocks in a template that other people duplicate into their own workspace: Unverified whether they survive. Keep them out of shared templates until tested.
