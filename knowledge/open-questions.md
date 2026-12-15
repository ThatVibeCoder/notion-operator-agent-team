# Open questions

What is not known yet. Each item is Unverified. If you test one, move the answer into the right knowledge file with the date, and delete it here.

## Custom blocks
1. **Do custom blocks survive a duplicate into another workspace?** For example when someone duplicates a template you share. Not tested. Until it is, keep custom blocks out of anything others will duplicate.
2. **Which Notion plans include custom blocks?** They were a beta when tested. Unknown.
3. **What can a person who duplicated your page do with its blocks?** Can they Allow access to their own databases, redeploy, or edit the brief? Unknown.
4. **Can the per-page Allow click always be avoided?** The layout module route showed the block on row pages with no Allow click, seen once. Whether this holds for every database and every viewer is unknown.
5. **Building in code.** Notion's docs describe building custom blocks with its worker command line tool. Not tested here.
6. **Very large diagrams.** Notion AI warned they may not fit at the minimum zoom. Not tested.
7. **The exact words of the Review access dialog.** Does each line show a clear read-only label, and what does an edit line say? Not recorded. Until it is, a line with no clear read-only label counts as Read and edit.
8. **Can Notion AI narrow the access when asked?** If an access prompt lists more than the brief, telling Notion AI to fix it was never tried.
9. **How to send the brief.** The exact send control in the "describe your idea" box was not recorded.

## Credits
10. **Monthly credit allowance per plan.** Unknown.
11. **Does a worker webhook that writes a row cost credits per run, and how many?** Unknown.
12. **Does a block that calls the internet cost per view?** Only read-and-draw blocks were measured.
13. **Does a Notion AI chat that does not deploy use credits?** For example asking it to change a formula. Not measured.

## Connector
14. **Does every formula follow a property rename?** Views and layouts did. Formulas were not checked. To test: read the code through its `codeUrl` before and after a rename (`formulas.md`).
15. **What exactly happens to app-made relation tabs if a layout write uses a new tab id, or adds a `tab` to a layout that had none?** Only writes that kept the same id were tested.
16. **Other Notion connectors.** Every connector fact here was measured with Notion's own hosted MCP connector in late 2026. Whether another connector has the views DSL, the layout JSON, `collection://` urls or the `unknown` tag is unknown.
17. **Can the connector edit or run a button?** Reading and creating failed. Editing and running were not tried.
18. **Can a deleted view be restored?** Not tested. Treat a view delete as permanent.
19. **The views DSL line for a board, or for grouping.** Not in this repo's sources. Only `SORT BY`, `CLEAR FILTER` and `CLEAR QUICK FILTER` were recorded.
20. **The DDL statements for creating a database or changing select options.** The sources say select options were changed by DDL, but quote no statement.
21. **Can a page icon (not a database icon) be set through the connector?** Only the database icon was set.
22. **Can the connector place a deployed custom block?** Its markdown spec names a custom block tag that takes a definition id. Not tested here. Placing a custom block is gated either way (team `SKILL.md` section 3).
23. **Can the connector change an existing formula?** Reading works (`formulas.md`). Changing was only done in the app. It is a STOP either way.
24. **Does the page creation call take a position on the parent?** A new page landed at the bottom of its parent (seen once).
25. **Does SQL mode show an empty property as null?** One helper's report says so; rows mode leaves empty properties out.

## The app
26. **Does a native board grouped by a multi-select property let you drag a card between groups?** Not tested here. A custom view with write access to one database was the measured way to drag.
27. **Is a view icon settable through the connector?** Only the app's icon picker was used.

## How to test one
1. Write the test as an ask in the style of the repo's `tests/test-asks.md` (not installed): steps and what you expect.
2. Use a test page or a test workspace, never real data.
3. Record the result with the date and how you measured it.
4. Update `facts.json` if a number changed.

## What goes wrong
- Writing a guess into a knowledge file as fact. Mark it Unverified until tested.
- Testing on a shared template. Use a copy.
