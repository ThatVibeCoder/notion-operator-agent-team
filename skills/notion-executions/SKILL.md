---
name: notion-executions
description: Sets up an Executions database that logs automation runs, writes the short field spec the user's own script must send, and lays out the choices for what writes to it. Part of the Notion Operator team; used by the Database Builder for route 9.
---

# /notion-executions

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
"Log my automation runs", "log every run of my nightly script", "I want to see failed runs", "make a run log".

## What this skill does and does not do
It builds the Notion side and writes a short spec of the fields the user's script must send. It does not write, edit or run the user's script, and it builds no sender. The two sender choices are in `../notion-operator/knowledge/executions-database.md`.

## Steps
1. Ask where the database lives and whether an Automations database already exists to relate to. If there is none, the relation is optional: ask whether to leave it out or make a small Automations database (a new database is its own route 1 plan).
2. Build the database from the design in `../notion-operator/knowledge/executions-database.md`: a title, an execution id, Result, Ran At, Duration, Source, Summary, Error, Link, Created time, and the two-way relation to Automations if there is one.
3. Add a Result Label formula if the user wants colored text. Write your own, or copy one after reading its code (`../notion-operator/knowledge/formulas.md`); say which.
4. Make three views: all executions (table), failed only (table), by source (board).
5. Lay out the row page with /notion-layout. Show the layout JSON and STOP for a yes.
6. Add two or three sample rows only if the user says yes, clearly marked as samples.
7. Write the field spec for the user's script: for each property, its exact name, its type and what to send (see "Field spec" in `../notion-operator/knowledge/executions-database.md`), plus the database's name and where it lives.
8. Write out the two sender choices. Build nothing.

## Checks before done
- The relation shows on both databases, if one was made.
- The failed view shows only failed rows.
- The user has the field spec and the sender choices in writing.

## STOP
Before the row layout write (show the JSON). Before building any sender: a worker webhook sender likely also costs credits per run (Unverified).

## Read
`../notion-operator/knowledge/executions-database.md`, `../notion-operator/knowledge/credits.md`, `../notion-operator/knowledge/page-layout.md`, `../notion-operator/knowledge/formulas.md`
