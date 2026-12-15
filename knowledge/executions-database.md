# Executions database

## What is true
An Executions database is a run log for automations: one row per run. A design that was built with sample rows in 2026-12. No sender was built, so it has not logged a real run:

| Property | Type | Notes |
|---|---|---|
| Execution | Title | Short name of the run |
| Execution ID | Text | The id from the runner |
| Automation | Relation, two-way | To an Automations database. The other side can be named "Executions" |
| Result | Select | Success, Failed, Running, Skipped |
| Result Label | Formula | Optional colored text from Result. Write your own, or read an existing one's code first (`formulas.md`) |
| Ran At | Date | When it started |
| Duration (sec) | Number | |
| Source | Select | Where it ran, for example GitHub Actions, a database function, a scheduled AI agent, Notion, Other |
| Summary | Text | One line |
| Error | Text | Empty on success |
| Link | URL | To the run's own log |
| Created Time | Created time | |

Views: All Executions (table), Failed (table, Result is Failed), By Source (board).
Row layout (built): some properties pinned, side panel sections for Details and Dates. Which properties to pin is a suggestion, not measured: for example Result Label and Ran At.

## How to do it
1. Build the database and the two-way relation (/notion-executions).
2. Add views and the row layout.
3. Write the field spec (below) for the user.
4. Decide the sender: what writes a row after each run. Default: direct API. Offer the webhook only if the runner cannot reach the Notion API.
   - **Direct API from the runner (default).** The user's script itself calls the Notion API at the end of its run. No Notion credits expected (a design choice, not measured). The script needs its own access to the Notion API; setting that up is the user's job, see Notion's developer docs.
   - **A Notion worker webhook (only if the runner cannot reach the Notion API).** The runner calls a webhook and a Notion worker writes the row. Whether it costs credits per run, and how many: Unverified; plan as if it does.
5. Ask the user to pick. Build nothing until they do.

**What the team does and does not do.** It builds the Notion side (the database, views, layout) and writes the field spec. It does not write, edit or run the user's script, and it builds no sender. Adding the call to the script is the user's step, or a separate job outside this team.

**Field spec.** A short list the user's script needs, one line per property it fills:
- Execution (title): a short name of the run, for example the job name and date.
- Execution ID (text): the runner's own run id.
- Result (select): exactly one of Success, Failed, Running, Skipped.
- Ran At (date): when it started, with time.
- Duration (sec) (number).
- Source (select): one of the options in the database.
- Summary (text): one line.
- Error (text): empty on success.
- Link (url): the run's own log.
- Automation (relation): the page of the automation, if the relation exists.
Created Time fills itself. Add the database's name and where it lives. The exact API request format is not in this repo's sources: point the user to Notion's developer docs.

## What goes wrong
- Wiring a credit-costing sender for an automation that runs every few minutes.
- A one-way relation, so the Automations side cannot show its runs in a tab.
- Free-text Result values. Keep it a select, so the Failed view works.
- An Automations database with no rows. The relation then has nothing to link to, and it stays blank on every run.
- Source options that do not match the "where it runs" options on the Automations side. Keep the two lists the same, or say in a description why they differ.
- No default on Result. A row made by hand starts blank and never shows in the Failed view.
- A sample row left on Running. No sender will ever close it, so it looks stuck.
- A name the user does not use. Check what their other dashboards already call it before naming it.
