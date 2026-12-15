# Row page layout

## What is true
Every row in a database opens as a page. The "customized page layout" is shared by all rows: what is pinned under the title, the tabs, the side panel, sections, hide-if-empty, full width. Tested 2026-12.

**Reading it.** Fetch the data source (`collection://` url). A `<page-layout>` block comes back with:
- `main`: cover, title with `pinnedProperties` and `propertyLabels`, property modules, relations, discussions, editor.
- `tab`: not always there. When it is, it has an `id` like `view_tab_xxxx` and its modules. Some layouts have no `tab` key: two custom layouts read on 2026-12-12 had `main` and `sidebar` only, with the editor, discussions and property modules in `main`.
- `sidebar`: a properties list, or named `sections`. Each property can have `visibility` of `hide` or `hide_if_empty`.
- `format`: for example `pageFullWidth`.

A database still on the default layout returns no `<page-layout>` at all.

**What the JSON leaves out.** Relation tabs made in the app. They exist but do not show.

## How to do it
1. Read the layout. If it has a `tab` key, copy its `id`. If it has none, there is no id to keep.
2. Write a new layout through the connector's data source update, `page_layout` parameter (`connector-syntax-examples.md`). Shape:
   ```
   {"main":[{"type":"cover"},{"type":"title","pinnedProperties":["Status","Owner"],"propertyLabels":"hide"}],
    "tab":{"id":"view_tab_xxxx","modules":[{"type":"property","property":"Notes"},{"type":"editor"}]},
    "sidebar":[{"type":"properties","sections":[{"name":"Details","properties":[{"property":"Due"}]}]}],
    "format":{"pageFullWidth":true}}
   ```
3. If the read had a `tab`, keep the same `tab.id`. With the same id, app-made relation tabs survived two layout writes in testing. If the read had no `tab`, write none: leave the `tab` key out and put the modules in `main`, as the read showed them. Never invent a tab id.
4. Properties you do not list follow in their current order and show. To keep one out of the side panel, list it with `"visibility":"hide"`.
5. Open a row in the app right after.

**Relation tabs (app only).** Open a row, the menu at top right, Appearance and layout, Customize layout. Hover the tab row, click plus after the last tab, pick a relation under "Related to". It only lists two-way relations. Set the new tab's view, then click Apply to all pages. Nothing saves until you do. Apply to all pages changes every row page, so it needs the user's yes first (team `SKILL.md` section 3). A custom block added here as a layout module is its own STOP (`custom-blocks-views-pages.md`).

## What goes wrong
- Writing a layout with a new tab id, or adding a `tab` to a layout that had none. Assume this can drop the app-made tabs. Unverified what exactly happens.
- Stalling because the read shows no `tab`. Some layouts have none (seen absent on two layouts); write the layout without one.
- A `views` module in the layout was rejected by the connector.
- "View details" (the side panel toggle) is per viewer, not a layout change. Close it after checking.
- Forgetting Apply to all pages in the app. Cancel discards everything.
