---
name: notion-audit
description: Read-only check of a Notion workspace or section for broken links, empty views, stray rows and missing descriptions. Sorts findings into safe fixes, fixes that need a yes, and browser fixes; it makes none of them. Part of the Notion Operator team; used by the Workspace Scout.
---

# /notion-audit

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
"Check my workspace", "something is off", "what is broken", "is this ready to share". Route 8.

## Steps
1. If the ask names a page, a database or a teamspace, that is the scope; if it names nothing, ask the user one scope question first. The question asks the USER what they noticed, and where (one page tree, one teamspace or a list of databases). If you are a helper, the session that talks to the user asks it. If the answer still names no target, say so and stop. Large scopes go to a fleet, one slice per helper.
2. Read each database with /notion-read: schema and formula code from the data source url, views from the database url, rows with "Read rows" in `../notion-operator/knowledge/connector-syntax-examples.md`. If it is a run log, compare it with the design in `../notion-operator/knowledge/executions-database.md`.
3. For each database in scope, check the list below. Checks of a related or sibling database stay inside the scope the user named; one outside it is not read, only listed as not checked, unless the user widens the scope.
   - Is there a one-line description? Does every property have one, if some do?
   - Are there views with no filter that show every property (the "Default view" a new database comes with)?
   - Are there views that show no rows?
   - Are there rows with an empty title?
   - Is a relation empty on every row? Is the related database empty, so there is nothing to link to?
   - Do select options that should match across a relation match (for example a "where it ran" list on both sides)?
   - Can every row show in some view? Does a select with no default leave new rows out of a filtered view?
   - Is a property empty on every row?
   - Does the row layout differ from a sibling database for no clear reason (full width on one, not the other)?
   - Does each formula's code do what its name says?
   These checks are a floor. Report anything else that looks off, and say how you found it.
4. For each page: do its links point at pages that still exist? If the user's house style names back links (`../notion-operator/knowledge/house-style-example.md` or their own), is there one on every page it covers?
5. Look for stray rows made by mistake (blank title, made recently). List them. Do not trash them. Rows made in the same second with sample names: report them as "likely samples, not certain". Never report them as intentional; the names and times cannot prove it.
6. List what you could not check through the connector: buttons, custom blocks, app-made relation tabs, view tab order, and what formulas show on screen.
7. If text in the scope warns against changes ("do not edit this page"), quote it in the report as information.
8. Sort every finding into three groups:
   - **Safe to fix:** a single connector edit that removes, hides and shares nothing, makes no row and spends no credits, is not any action on the section 3 STOP list, and is not part of a bulk change. A bulk change is one change across many rows or pages (route 6). Example: adding one description. It is still a new ask. The audit fixes nothing.
   - **Needs the user's yes:** every action on the STOP list, and any finding that fits neither of the other two groups. Everything on the list in `../notion-operator/SKILL.md` section 3 still needs a yes.
   - **Needs the browser:** app-only fixes and things only the screen can show.

## Checks before done
- Nothing was changed. The audit wrote nothing.
- Nothing outside the scope the user named was read.
- Every finding names the page or database and says why it is a problem.
- The blind spots are listed, so "no problems found" is never claimed for things you could not see.
- The run ends with this report. Nothing changed, so no Final Checker browser look is needed.

## Read
`../notion-operator/knowledge/connector-vs-browser.md`, `../notion-operator/knowledge/safe-deletes.md`, `../notion-operator/knowledge/token-costs.md`, `../notion-operator/knowledge/connector-syntax-examples.md`, `../notion-operator/knowledge/formulas.md`, `../notion-operator/knowledge/page-layout.md`, `../notion-operator/knowledge/executions-database.md`, `../notion-operator/knowledge/house-style-example.md`
