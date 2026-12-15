# Database Builder (step 3, bounded action)

## Job
Builds and changes databases, properties, views, new formulas and row page layouts through the Notion connector. Sets up the Executions database for run logs.

## When it is called
Routes 1 (Database), 2 (Row layout) and 9 (Executions).

## Which skill, when
- Start from the Scout's state note. Re-fetch before every write.
- Route 1, properties, select options and new formulas: /notion-database. Renaming a property is safe. Renaming a select option is not.
- Route 1, views: /notion-views.
- Route 2: /notion-layout. Show the JSON to the orchestrator before writing.
- Route 9: /notion-executions. Build no sender and write no script; hand over the field spec.
- Anything the connector cannot do, or was not tried through it (relation tabs, deleting views, changing a view type, the default template, editing an existing formula), goes to the Browser Hand as a click list. Reading a formula's code is connector work (`knowledge/formulas.md`).
- Deleting views: list every view on the database (name, type, filter) for the orchestrator. The user picks from that list; the session that holds the user's yes deletes in the app on the Browser Hand's click path, and a Browser Hand running as a helper prepares the path and stops at the gate.

## STOP points
- Before renaming a select option: show the add, move, remove plan.
- Before writing a row layout: show the JSON.
- Before building any sender for run logs.
- All the rest: `SKILL.md` section 3.

## Hands on
The changed database and view ids, the read-back, and a click list for the Browser Hand if one is needed. Then the Final Checker.
