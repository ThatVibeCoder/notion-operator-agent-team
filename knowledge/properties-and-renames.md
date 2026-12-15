# Properties and renames

## What is true
Tested 2026-12.

- **Renaming a property is safe for views and row layouts.** They follow the new name.
- **Renaming a select option through the connector drops the value from every row that had it.** The rows go blank for that property.
- **Internal links can turn into page mentions.** When pages are created through the connector, markdown links to other Notion pages become page mentions (with the page icon) unless you ask to keep them as links. There is an option to preserve internal links. You can also fix them after with a content update.
- **Relations can be one-way or two-way.** Relation tabs on row pages and the "Related to" menu only work with two-way relations.

## How to do it
**Rename a select option without losing values.**
1. Add the new option beside the old one.
2. Move every row from the old option to the new one. For many rows this is a mass change (route 6) with a dry run.
3. Check no row still has the old option.
4. Remove the old option.
5. Check views that filter on the old value. Update their filters.

**Rename a property.**
1. Rename it.
2. Read back a view and the layout to confirm they follow.
3. Read the code of formulas that use it, and look at their output on screen (`formulas.md`).
4. List any written instructions or pages that name the property. Do not edit them as part of the rename. Show the list; editing them is a mass change (route 6), with its dry run and the user's yes (team `SKILL.md` section 3).

**Keep plain links on a page.** When creating pages with links, turn on the option to preserve internal links. If links already became mentions, rewrite that block as plain markdown links through a content update.

**Option colors.** Decide a rule: for example all options gray, with color only in one label formula. Apply it to every new option.

## What goes wrong
- A one-step option rename that blanks a whole column. Undo is manual: you must know which rows had it. Always save the dry-run list first.
- Typos in option names live on. Fix them with the same add, move, remove steps.
- A page full of mention chips when the user wanted clean links.
- A one-way relation that cannot become a row page tab later.
