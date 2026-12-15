# Token costs

## What is true
Some connector calls return far more text than you need. Measured 2026-12.

- Fetching a database, or updating a data source, returned about 3,000 tokens of ancestor path each time: every parent page up the tree.
- Fetching the data source url (`collection://...`) gives the schema, row layout and templates with less noise. It does not return views. Views come from the database url fetch, which carries the ancestor path.
- Names in an ancestor path can be stale. One row page's ancestor path gave its database an old name; the database fetch and the screen showed the current one. Many ancestors came back with empty titles (seen once, 2026-12-12).
- Listing view ids across many databases is simple, repetitive work.
- Page fetches include the whole page content. Big pages are expensive to fetch again and again.

## How to do it
1. **Fetch the data source url** when you only need schema, layout or templates. For views, fetch the database url once and keep the list in the state note.
2. **Keep a state note.** The Workspace Scout writes down what it read. Builders work from the note and re-fetch only the page they are about to edit.
3. **Send listing work to a cheap helper.** "List every view id and name in these ten databases" is a good job for a helper on a cheaper model. It returns a short list, not ten full fetches.
4. **Split big audits.** One helper per page tree. Each returns findings only.
5. **Re-fetch before an edit, not before a read.** You must re-fetch before editing (`shared-editing.md`). You do not need to re-fetch to answer a question you answered a minute ago.
6. **Ask for less.** If the connector lets you fetch one block or one view, do that instead of the whole page.

## What goes wrong
- The orchestrator fetching every database itself and filling its context with ancestor paths. Later reasoning gets worse.
- A helper sent to list ids that also "fixes" things. Its brief must say read-only.
- Skipping the re-fetch before an edit to save tokens. That trades a few tokens for a lost change.
- Taking a page or database name from an ancestor path. Never do it; fetch the item itself.
- Many full page fetches in a loop during a mass change. Fetch each item once, right before you change it.
