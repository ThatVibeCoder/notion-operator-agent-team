---
name: notion-database
description: Creates and changes Notion databases, properties and new formulas through the Notion connector, with safe select option renames. Part of the Notion Operator team; used by the Database Builder.
---

# /notion-database

Part of the Notion Operator team.

Paths: after install, this skill sits next to the team folder `notion-operator/`, so the files below are at `../notion-operator/...`. Those paths do not exist before install. Read in the repo, swap `../notion-operator/` for `../../` in every path below: `../notion-operator/SKILL.md` is then `../../SKILL.md`.

Gates: read the whole STOP list in ../notion-operator/SKILL.md section 3 before you act. It covers deploys, access, deletes, shares, spending, bulk changes, new rows, formula edits and defaults.

## When to use
Route 1: "make a database for X", "add a property", "rename this property", "add an option", "add a formula".

## Steps
1. Start from the Workspace Scout's state note. Re-fetch before you write.
2. To create: name the database, list each property with its type (and the options of each select), and the parent page. If the user did not name the options, propose them in the plan for the user to approve. Call shapes: `../notion-operator/knowledge/connector-syntax-examples.md`. Write a short description that fits on one line. If the user has a house style, follow it (`../notion-operator/knowledge/house-style-example.md`).
3. A new database comes with a "Default view" table showing every property. Plan to rename it or replace it in /notion-views.
4. To rename a property: follow "Rename a property" in `../notion-operator/knowledge/properties-and-renames.md`.
5. To rename a select option: never in place. Follow "Rename a select option without losing values" in the same file. Show the plan and STOP for a yes.
6. To add a relation: decide one-way or two-way. Relation tabs on row pages only work with two-way relations.
7. A new formula: write your own code. To copy one that exists, read its code first through its `codeUrl` (`../notion-operator/knowledge/formulas.md`), and check the properties it names exist here. Say "copied" only when you read the code; if you wrote it from the output, say so. Changing an existing formula is route 4.
8. Read the database back and compare to the plan.

## Checks before done
- Every property in the plan exists with the right type.
- No row lost a select value.
- No row was created by mistake.

## Read
`../notion-operator/knowledge/properties-and-renames.md`, `../notion-operator/knowledge/views-dsl-gotchas.md`, `../notion-operator/knowledge/formulas.md`, `../notion-operator/knowledge/house-style-example.md`
