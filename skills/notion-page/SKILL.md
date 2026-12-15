---
name: notion-page
description: Makes new Notion pages and edits existing ones (callouts, links, toggles, tables, linked databases) through the Notion connector, re-fetching before every edit. Part of the Notion Operator team; used by the Page Designer.
---

# /notion-page

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
Route 3: "make a page called X inside Y", "design this page", "add a back link", "put the links in callouts", "add a linked view of Tasks".

## Block syntax
Do not invent block syntax. Before you write content, read the connector's own markdown spec. On Notion's hosted connector it is the resource `notion://docs/notion-flavored-markdown-spec`. It holds callouts, colors, tables, toggles and the rest. Two things from one run (2026-12-12, seen once) are in `../notion-operator/knowledge/connector-syntax-examples.md`, "Write page content".

## Make a new page
1. Find the parent page and fetch it. Search the parent for a page with the same name; if one exists, stop and ask.
2. Say in the plan: the title, the parent, and that the new page lands as a new block at the bottom of the parent (seen once, 2026-12-12), so the parent looks different after. If the user wants it somewhere else on the parent, say where it will go. If the title starts with an emoji and the ask does not say, ask whether it is title text or the page icon.
3. If text on the parent warns against edits ("do not edit this page"), tell the user what it says before the write and go on only when they say to (team `SKILL.md` section 3).
4. Adding one plain block or one plain page the user asked for is not on the STOP list. A page under a database is a row, and making a row needs a yes (team `SKILL.md` section 3). A bulk change is one change across many rows or pages (route 6). Section 3 gates a bulk change. Making up to five plain pages the user asked for by name is not one: each is one plain page the user asked for, and the plan names every one. More than five: show the full list and wait for a yes, as for a bulk change. Everything on the list in `../notion-operator/SKILL.md` section 3 still needs a yes.
5. Decide the row count before you create the page. A markdown pipe table has a first label line, and in one run it showed as a line of the table (seen once, 2026-12-12): "a table of three rows" came out as four lines. If the user gave a number, say how you read it, or use the spec's table form with no header row.
6. Re-fetch the parent right before you create. If the re-fetch shows someone changed the parent since the plan, or a page with the same name is there now: stop, show the difference, and ask. Then create it with the connector's page creation call, with the parent page as parent, and the content written from the spec. Turn on the option that preserves internal links if the user wants plain links.
7. To place it somewhere other than the bottom: re-fetch the parent right before you reposition, and stop, show the difference and ask if someone changed it since your last fetch. Then move its child page tag with a content update on the parent (step 5 under Steps; into a toggle worked, into a callout was rejected). Whether the create call takes a position: Unverified; read your connector's tool description.
8. Read the new page back, and fetch the parent again to see where the page landed. The Final Checker looks at both on screen.

## Steps
For an existing page.
1. Re-fetch the page right before you edit. Never edit from a copy you fetched earlier.
2. Find the exact text you will replace in the fresh fetch. If your match text is missing, someone probably moved the page. Re-fetch and look before trying again.
3. Keep every `unknown` tag (buttons, custom blocks, custom pages, aliases) exactly as it was. If you replace the whole content, the tag must be in the new text or the item is lost.
4. When creating pages with internal links, the connector may turn them into page mentions. If the user wants plain links, use the option that preserves internal links, or fix it with a content update.
5. Wrapping child page tags that are already on the page in a toggle worked in one content update. Moving a child page tag to a new spot gave two results in testing: moving tags into a toggle inside a callout worked in one content update, and moving a tag into a callout was rejected. It depends on the target, so read back after every move.
6. If the user has a house style, follow it (`../notion-operator/knowledge/house-style-example.md`).
7. Read the page back.

## Checks before done
- The page on screen matches the plan.
- Buttons and custom blocks are still on the page.
- No block was moved or removed that the plan did not name.
- A new page: the parent was re-fetched right before the create and before any move, it sits where the plan said, and the report says the parent now shows it.

## Read
`../notion-operator/knowledge/shared-editing.md`, `../notion-operator/knowledge/buttons.md`, `../notion-operator/knowledge/properties-and-renames.md`, `../notion-operator/knowledge/house-style-example.md`, `../notion-operator/knowledge/connector-syntax-examples.md`
