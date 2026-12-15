# Connector versus browser

**Scope.** Every connector fact in this team was measured with Notion's own hosted MCP connector in late 2026. Other Notion connectors (the public REST API, community servers) may name things differently or lack them: the views DSL, the `<page-layout>` JSON, `collection://` urls, the `unknown` tag and the option to preserve internal links may not exist there. We mark what was not measured; tell us if you find one we missed.

## What is true
The Notion connector (the API your agent talks to) covers most building work. Some things exist only in the app. Knowing the split up front saves a failed call and a guess.

**The connector can:**
- Fetch pages and databases, including schema and the row page layout JSON. The data source url (`collection://`) returns schema, layout and templates but not views; the views come from fetching the database url.
- Read formula code, by fetching the formula property's `codeUrl` (`formulas.md`, measured on one formula, 2026-12-12). Formula results are not available in SQL (seen on three databases on 2026-12-12 (the data source lists formula properties under notAvailableInQuerySql); not in a run report).
- Read rows, with a rows query on the data source (`connector-syntax-examples.md`, "Read rows").
- Create and edit pages and page content.
- Create and change databases, properties and select options.
- Create views and change their filters, sorts and shown properties through the views DSL.
- Write the row page layout (pinned properties, side panel, Content tab modules, full width).
- Create database templates.
- Set a database icon, through a page update on the database page. Another editor can wipe it, so read it back. A plain page icon: Unverified.

The call shapes that were measured are in `connector-syntax-examples.md`.

**The connector cannot (measured, 2026-12):**
- Delete a view or change a view's type.
- Set the default database template.
- Read or create buttons. They come back as an `unknown` tag. (Editing or running one: Unverified.)
- See or create custom blocks, custom views or custom pages. They come back as `unknown` or `custom_page`. (The connector's markdown spec names a custom block tag for placing a deployed block. Not tested here: `open-questions.md`.)
- See relation tabs made in the app. The layout JSON does not show them.
- Add a relation tab.
- Set gallery card "full line" properties. They are not in the views DSL.

Other `unknown` kinds: a page fetch also returned `unknown` tags with `alt="alias"` (seen once, 2026-12-12). Keep every `unknown` tag exactly, whatever its `alt` says.

**Not tried through the connector:**
- Reorder view tabs. Only the app's drag path was used.
- Set a view's icon. Only the app's icon picker was used.
- Change an existing formula. Only the app and Notion AI were used; it is a STOP either way (`formulas.md`).
- Create a board view grouped by a property. The DSL line for it is not in this repo's sources (`open-questions.md`).

## How to do it
1. Read with the connector first. It is faster and leaves a record.
2. Build everything the connector can build.
3. Write the rest as a click list: one numbered line per click, with the screen it happens on.
4. Hand the click list to the one browser member.
5. Check the result on screen, even for connector work.

## What goes wrong
- Following these lists with a different connector without testing. Mark the result Unverified until you have.
- Treating an `unknown` tag as junk and dropping it. That deletes a button or custom block. Keep the tag exactly.
- Assuming "no relation tabs in the JSON" means there are none. Open a row in the app.
- Retrying a connector call for something it cannot do. If it is on the "cannot" list, switch to the browser at once.
- Calling formula code a blind spot. The connector read it through `codeUrl` (`formulas.md`, measured on one formula).
- Looking for views in a data source fetch. Fetch the database url.
- Taking a name from an ancestor path. Fetch the item (`token-costs.md`).
- Calling a read-back proof. A read-back shows what the API stored, not what the page shows.
