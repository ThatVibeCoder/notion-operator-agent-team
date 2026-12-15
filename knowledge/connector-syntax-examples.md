# Connector syntax examples

## What is true
Only syntax that was written down during the measured runs (Notion's own hosted MCP connector, 2026-12) is here. Property names are swapped for generic ones. Anything the runs did not record is listed under "Unverified" at the end. Before you guess a call, read your connector's own tool description; it is the live source.

**Tools that were used** (names as that connector gave them): `notion-fetch`, `notion-update-page`, `notion-update-data-source`, `notion-update-view`, `notion-create-view`, `notion-create-pages`, `notion-query-data-sources`, `notion-move-pages`. In some agents these tools load on demand, so you may have to load them before the first call.

## How to do it
**Read a database's schema and row layout.** `notion-fetch` on the data source url, `collection://<data source id>`. This returns the schema, the templates and, if the database has a custom layout, a `<page-layout>` block. It skips most of the long ancestor path (`token-costs.md`). It does not return the views.

**Read a database's views.** `notion-fetch` on the database url (the database page, not the data source). The view list shows each view's name, type, filter and sort.

**Read a formula's code.** In the data source fetch, the four formula properties checked each carried a `codeUrl` of the form `formulaCode://<data-source-id>/<property-id>`. `notion-fetch` on that url returns the formula (`formulas.md`). Measured 2026-12-12 on one formula. If a formula has no `codeUrl`, read it in the browser.

**Read rows.** `notion-query-data-sources` in rows mode. Shape used in one run (2026-12-12, seen once; check it against your connector's tool description):
```
{"data":{"mode":"rows","data_source_url":"collection://<data source id>","limit":100}}
```
Rows mode leaves empty properties out of each row, so an empty relation shows as a missing key, not as an empty value. The helper's report says SQL mode shows it as null (not checked again). Formula results are not available in SQL (seen on three databases on 2026-12-12 (the data source lists formula properties under notAvailableInQuerySql); not in a run report). Rows mode returns at most 100 rows and has no cursor (Notion's own docs, read 2026-12-15). Check `has_more`. If it is true, split the read with filters until each part comes back with `has_more` false. If you cannot confirm the full list, say the read is incomplete, and do not make a bulk change or remove a select option from it.

**Views DSL lines** (sent through the view tools):
```
SORT BY "Last Updated" ASC, "Status" ASC
CLEAR FILTER
CLEAR QUICK FILTER
```
Multi-sort goes on one line. Send both clear lines to remove a filter (`views-dsl-gotchas.md`).

**Write a row layout.** `notion-update-data-source` with the `page_layout` parameter. Shape that worked:
```
{"main":[{"type":"cover"},{"type":"title","pinnedProperties":["Status","Owner"],"propertyLabels":"hide"}],
 "tab":{"id":"view_tab_xxxx","modules":[{"type":"property","property":"Notes"},{"type":"relations"},{"type":"discussions"},{"type":"editor"}]},
 "sidebar":[{"type":"properties","properties":[{"property":"Due"},{"property":"Projects","visibility":"hide"}]}],
 "format":{"pageFullWidth":true}}
```
Side panel with named sections:
```
{"type":"properties","sections":[{"name":"Details","properties":[{"property":"Due"}]},{"name":"Dates","properties":[{"property":"Created"}]}]}
```
Per property: `"visibility":"hide"` or `"visibility":"hide_if_empty"`. A files property can take `"config":{"style":"landscape"}`. Keep the existing `tab.id` (`page-layout.md`). If the layout you read has no `tab` key, leave `tab` out of what you write and keep the modules in `main`. A `views` module was rejected.

**Create a database template.** `notion-create-pages` with the page under the data source and `as_template: true`. To confirm a default set in the app, read back the database's `default_page_template`.

**Keep plain links when creating pages.** `notion-create-pages` with `preserve_internal_links: true`. Without it, internal markdown links became page mentions.

**Make a new page under a page.** `notion-create-pages` with the parent page as the parent. The new page lands as a child page block at the bottom of the parent (seen once, 2026-12-12). To place it elsewhere, see "Move child page tags" below.

**Write page content.** Do not guess block syntax. The connector ships its own markdown spec as a resource: `notion://docs/notion-flavored-markdown-spec`. Read it before writing callouts, colors, tables or toggles. From one run (2026-12-12, seen once): a gray callout was written with the opening tag `<callout color="gray_bg">`, and it showed with no icon; a plain table was written as a markdown pipe table. A pipe table's first line is a label line and it showed as a line of the table, so three data rows made four lines; the spec also has a table form with no header row. Copy the full shapes from the spec, not from this note.

**Edit page content.** Two content operations were used: `update_content` (replace one exact old text with new text; build the old text from a fresh fetch) and `replace_content` (the whole page). With `replace_content`, a button survives only if its `<unknown ... alt="button"/>` tag is in the new text, copied exactly.

**Move child page tags.** Moving tags into a toggle inside a callout worked in one `update_content` call (remove the tag at the old spot and add it at the new one). Moving a page tag into a callout was rejected with "Cannot add a page by using the corresponding tag with a URL".

**Set a database icon.** `notion-update-page` on the database page id, with an `icon` value. Read the parent page back after; another editor can wipe it.

## Unverified
Not recorded in this repo's sources. Read your connector's tool description, test on a test page, and record what you find (`open-questions.md`):
- The parameters of the call that creates a database, and its property and select option syntax.
- Any DDL statement. The sources say select options were changed by DDL (and that a rename that way drops row values), but quote no statement.
- The DSL line to create a board view, or to group a view by a property.
- The DSL line for a filter.
- The parameters of `notion-create-view`, `notion-update-view` and `notion-move-pages`, and of `notion-query-data-sources` beyond the one rows shape above.
- Whether `notion-create-pages` takes a position on the parent.
- Changing an existing formula through the connector.

## What goes wrong
- Guessing a call from these examples on another connector. Other connectors may not have the views DSL or `page_layout` at all (`connector-vs-browser.md`).
- Copying the layout example without your own property names and your own `tab.id`, or copying its `tab` into a layout that has none.
- Retrying a rejected shape with small changes. If the connector rejects it twice, write it as an app click list.
