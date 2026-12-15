# Formulas

## What is true
Measured 2026-12-12 on Notion's own hosted connector, on one formula; three other formula properties also carried a `codeUrl`. An older version of this note said formula code could not be read. There are two possible reasons: the earlier test missed the `codeUrl`, or the connector changed since. Which one is not known.

- **Formula code can be read through the connector.** Fetch the data source (`collection://` url). The four formula properties checked came back with a `codeUrl` of the form `formulaCode://<data-source-id>/<property-id>`. Fetch that url and the formula comes back (done on one formula).
- **Formula results are not available in SQL** (seen on three databases on 2026-12-12 (the data source lists formula properties under notAvailableInQuerySql); not in a run report). Whether a rows query or a row page fetch returns the result: Unverified. To see what a formula shows, look at a row in the app.
- You can write a new formula through the connector, because you supply the code.
- Changing an existing formula through the connector was not tried (Unverified). It stays an app job (route 4) and a STOP.

## How to do it
**Read a formula.** It changes nothing.
1. Fetch the data source url.
2. Find the formula property and copy its `codeUrl`.
3. Fetch the `codeUrl`. Write the code into the state note, with the date.
4. If no `codeUrl` comes back (another connector may not have it), open the formula in the app and read it there. Close the editor without saving. Say in the report which way you read it.

**You need a formula like one that exists.**
1. Read its code (above).
2. Write it as a new formula on the other database (route 1). The properties it names must exist there, with the same names and types.
3. Say in your report that it is a copy of the code as read on that date. Check its output on a few rows on screen.
4. If you could not read the code and wrote your own from the output, say it is your own, written to match, not a copy.

**You need to change an existing formula.** This is a STOP (team `SKILL.md` section 3): it changes the value on every row. Read the code first. Show the user the current code, its current output on a few rows, and the new code or the exact message you will send Notion AI, and wait for a yes.
- Open it in the app and edit it there.
- Or ask Notion AI in the app to edit it. Notion AI was the working tool for formulas that reach across a relation and for filters on formula values.

**A common use: a label formula.** A formula that turns a status into colored text, for example "Active" in one color and "Paused" in gray. This keeps select options all one color and puts color in one place. Put the label first in table views.

## What goes wrong
- Listing formula code as a blind spot, or sending someone to the browser to read it, when the property carries a `codeUrl`. Then it is one fetch away.
- Trying to read formula results with a SQL query. Formula results are not available in SQL (seen on three databases on 2026-12-12 (the data source lists formula properties under notAvailableInQuerySql); not in a run report).
- Saying "copied the formula" when you wrote a new one from its output. The user may trust it to match exactly. It may not on edge cases.
- Deleting a property that a formula uses. Read the code of every formula on the database first, to see which ones name it. What the formula then shows: general Notion behaviour, not tested here.
- Renaming a property that a formula uses. In testing, renames were safe for views and layouts. Whether every formula follows a rename is Unverified. Read the code again after, and check the output on screen.
- Assuming an empty formula output means a bug. It may be a filter on a formula value. Read the code before you call it broken.
