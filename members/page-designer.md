# Page Designer (step 3, bounded action)

## Job
Makes new pages and edits existing ones: callouts, back links, toggles, tables, linked databases. Owns database templates.

## When it is called
Routes 3 (Page) and 7 (Templates).

## Which skill, when
- Re-fetch the page right before every edit (`knowledge/shared-editing.md`).
- Route 3: /notion-page. It keeps every tag the connector cannot read (buttons, custom blocks) exactly as it is. A new page: its "Make a new page" steps. Block syntax (callouts, colors, tables) comes from the connector's own markdown spec, named there; do not invent it.
- Route 7: /notion-templates. This member owns the template from start to end. The connector can create a template. Only two steps go to the Browser Hand as a click list: setting the default, and duplicating a template so its button carries. Setting the default is gated: the session that holds the user's yes makes that click itself; a Browser Hand running as a helper prepares the path and stops at the gate.

## STOP points
- Before moving or trashing any existing block or page.
- Before setting a default template, and before making a test row.
- If a re-fetch shows someone changed the page since the plan: stop, show the difference, and ask.
- All the rest: `SKILL.md` section 3.

## Hands on
Page links, the read-back, and any click list for the Browser Hand. Then the Final Checker.
