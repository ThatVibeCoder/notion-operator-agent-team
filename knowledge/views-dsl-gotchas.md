# Views DSL gotchas

## What is true
The connector creates and edits views with a short text language (the views DSL). Traps found by testing (2026-12):

- **Multi-sort is one line.** Two `SORT BY` lines keep only the last one. Write one line with commas:
  `SORT BY "Last Updated" ASC, "Status" ASC`
- **Clearing a filter takes two commands.** An old filter can survive `CLEAR FILTER`. Send `CLEAR QUICK FILTER` as well.
- **New databases are born with a "Default view".** It is a table that shows every property. You cannot delete it through the connector. Rename it and set its properties, or delete it in the app with a yes.
- **The connector cannot delete a view or change its type.** To turn a table into a board, either create a new board view, or duplicate and delete in the app.
- **Gallery "full line" properties are app-only.** The view setting behind them is not in the DSL.
- **View icons are set in the app.** In testing they were set with the icon picker next to the view name. Through the connector: Unverified.
- **Creating a board or grouping by a property:** the DSL line for it is not in this repo's sources. Read your connector's own tool description; until you have tested it, mark it Unverified. The lines that were measured are in `connector-syntax-examples.md`.

## How to do it
1. Read the existing views first. Do not create a second "All" view.
2. Create the new view with its type.
3. Set filter, then sort in one line, then shown properties.
4. Read the view back. Look for a leftover filter.
5. In the app: delete unwanted views (right-click the tab, Delete view; only views whose exact names the user confirmed, see `safe-deletes.md`), set a view icon (the small icon left of the view name, then the icon picker), reorder tabs by dragging (`browser-worked-example.md` shows how to write a click path), set gallery full-line properties (view settings, Property visibility, Style properties, Compact card settings).

## What goes wrong
- A "filtered" view still shows old rows because the quick filter stayed. Send both clear commands.
- Sorting by two properties silently sorts by one.
- A database ends up with two near-identical tables because the Default view was ignored.
- Views on one database show different columns in a different order. Pick one column set and use it on every table view of that database.
- Renaming a property breaks nothing here: views follow property renames.
