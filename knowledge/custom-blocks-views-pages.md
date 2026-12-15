# Custom blocks, custom views and custom pages

## What is true
Notion AI can build small live apps on your data (a beta when tested, 2026-12). Three kinds:
- **Custom block:** sits on any page. Inserted with `/custom block`.
- **Custom view:** a tab on one database. Add view, then Custom.
- **Custom page:** a whole page. New, then Custom page.

Seen in test builds (2026-12):
- They read databases live. A row changed through the connector showed on a board with no reload.
- One build with write access to one database worked: dragging a card to another day changed that row's Day property.
- A block can read the page it sits on, so one block serves every row page.
- A deployed block gets its own slash command for any page, no rebuild. On each new page it shows a "Review access" prompt, which needs the user's yes like any other (`talking-to-notion-ai.md`).
- A redeploy updated every copy (seen once). A block in a database template comes along into new rows.
- **Layout module route:** in Customize layout, the add-module menu has a Custom blocks section. Added there and applied to all pages, the block showed on every row page with no per-page access prompt (seen once). Row pages that already held the block in their body then showed it twice.
- The connector cannot see or create them. They show as `unknown` or `custom_page`: keep that tag exactly when editing a page.
- About 1.4 credits per deploy (six deploys seen, three readings recorded). Viewing and editing data cost nothing (seen once, `credits.md`).

## How to do it
Every step, with the user's yes at the brief, the deploy and each access prompt, is in `talking-to-notion-ai.md`. Do not follow a shorter copy anywhere else.

**The layout module is a STOP.** It puts the block on every row page of the database at once, for everyone who opens them, and in one test no per-page access prompt appeared (seen once). It needs its own yes (team `SKILL.md` section 3). Before asking, say which databases the block reads, and warn that row pages which already hold the block in their body (inserted by hand or from a template) will show it twice.

**Pick one route per database.** Either the layout module or a block in the page body or template, not both. To remove the layout module: Customize layout, the module's menu, Remove from layout, Apply.
STOP before Remove from layout and Apply: Apply changes every row page of the database at once. Name the database and the block, and wait for the user's yes (team `SKILL.md` section 3).

**A page that is not a database row** (a home page, a dashboard): the block goes in the page body. The layout module route does not apply.

**A board you can drag.** A custom view with write access to one database was measured: dragging a card to another day changed that row's Day property. Try a native board view first (route 1); whether a native board grouped by a multi-select lets you drag cards between groups is Unverified here. Use the custom view only as the fallback, with its gates.

## What goes wrong
- Empty values on screen. Notion AI's first drafts often mis-read rich-text properties. Check every field.
- The Customize layout preview says "Custom blocks are unavailable". The real row page renders the block. Check a real row page, not the preview.
- Odd clicks. In one build a name opened side peek and a small arrow selected the row. Say what each click does.
- An unasked redeploy, which costs credits.
- Notion AI warned that very large diagrams may not fit at its minimum zoom. Unverified.

## Unverified
The full list, with how to test each one, is in `open-questions.md`. In short:
- Which plans include them.
- Whether they survive a duplicate into another workspace.
- What someone who duplicates your template can do with them.
- Building them in code with Notion's worker command line tool (seen in Notion's docs, not tested here).
