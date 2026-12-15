# Notion Operator agent team

An AI agent team that builds and looks after a Notion workspace for you. You type one command with what you want. The team picks the right job, reads your workspace first, makes the change, and then checks the real page before it says done.

## The fastest way to install
Copy this repo's link (or press the green Code button on GitHub and copy it), paste it into Claude Code or Codex, and say "install this for me". `AGENTS.md` tells your agent every step, on Mac, Linux or Windows, and it walks you through the parts only you can do: saying yes when it asks to write to your skills folder, and signing in to Notion. Then close and reopen the app.

**New to skills?** A skill is a folder of instructions your AI can follow. Once this one is installed, you start it by name: `/notion-operator` in Claude Code, `$notion-operator` in Codex. The manual steps are below if you want them.

## How the team works
You type one command. Each box is a team member, and the `/notion-...` names under it are the skills that member uses. You never have to call them yourself.

```mermaid
flowchart TD
    you(["<b>You</b><br/>/notion-operator + what you want"]) --> sorter["<b>1. Request Sorter</b><br/>works out what you're asking for"]
    sorter --> scout["<b>2. Workspace Scout</b><br/>reads your Notion before anything changes<br/><br/>/notion-read<br/>/notion-audit"]
    scout --> db["<b>3. Database Builder</b><br/>databases and views<br/><br/>/notion-database<br/>/notion-views<br/>/notion-layout<br/>/notion-executions"]
    scout --> page["<b>3. Page Designer</b><br/>pages and templates<br/><br/>/notion-page<br/>/notion-templates"]
    scout --> bulk["<b>3. Bulk Editor</b><br/>one change, many rows<br/><br/>/notion-mass-change"]
    scout --> browser["<b>3. Browser Hand</b><br/>clicks around in Notion for you<br/><br/>/notion-browser<br/>/notion-buttons<br/>/notion-ai-brief"]
    db --> check["<b>4. Final Checker</b><br/>opens the real page and looks<br/><br/>/notion-check"]
    page --> check
    bulk --> check
    browser --> check
    check --> done(["<b>Done</b><br/>you get a short report"])
    scout -. "only a question? you get the answer here" .-> done

    classDef person fill:#1f2937,stroke:#1f2937,color:#ffffff
    classDef plan fill:#e0ecff,stroke:#5b8def,color:#111827
    classDef build fill:#e3f6ec,stroke:#3fa872,color:#111827
    classDef verify fill:#fff1d6,stroke:#d99a2b,color:#111827
    class you,done person
    class sorter,scout plan
    class db,page,bulk,browser build
    class check verify
```

It stops and asks for your yes before anything risky, like deleting, sharing or changing a lot of rows at once.

## Who it is for
People who run their work in Notion and use an AI agent that can load skill files, talk to Notion through a connector, and drive a browser. You do not need to code.

**What it was tested with.** Every connector fact in these files was measured with Notion's own hosted MCP connector in late 2026. Other Notion connectors (the public REST API, community servers) may name things differently or lack them: the views DSL, the row layout JSON and `collection://` urls may not exist there. We mark what was not measured; tell us if you find one we missed. The browser steps are written as plain clicks, so any browser automation tool can follow them (`knowledge/browser-worked-example.md` shows how to map them).

## What it can build
- Databases, properties, views and new formulas.
- Row page layouts: pinned properties, side panel sections, tabs.
- New pages, and pages with callouts, tables, back links and linked databases.
- Database templates, so new rows start with the right content.
- Bulk changes across many rows, after you approve a list.
- Custom blocks, custom views and custom pages, by writing a clear brief for Notion AI and checking the result.

Four examples:
1. **A live project board block.** A read-only block on any page that shows every row of a "Projects" database as cards grouped by stage. Change a row and the board updates without a reload.
2. **A calendar-style custom view.** A tab on a database that lays rows out by weekday, so you see the week at a glance. (If you only need cards you can drag between days, the team tries a plain board view first.)
3. **A per-row summary block.** A custom block that reads the page it sits on. Put it in a database template and every row shows its own summary.
4. **A run log database.** An "Executions" database ready to record each automation run (result, source, duration, error and a link), plus the field list your own script sends. The team does not write or run that script.

## What you need first
- **A Notion connector your agent can use.** Every connector fact here was measured with Notion's own hosted MCP connector. Find that connector in Notion's developer docs at https://developers.notion.com, and use your agent's docs to see how to add a connector to it. Other connectors: Unverified.
- **A browser automation tool, signed in to your Notion,** for the parts only the app can do: relation tabs, deleting views, the default template, buttons, editing an existing formula, every Notion AI build, and the Final Checker's look at the real page. Any tool your agent can drive that opens a tab, clicks, types and takes a screenshot works; `knowledge/browser-worked-example.md` shows how to map the steps onto it. Sign in to Notion in that browser yourself before the first run.
- **Without the browser tool** the team can still do routes 1, 2, 3, 6, 8 and 9 (databases and views, row layouts, pages, mass changes, audits, run logs). Every run that changed something then ends NOT VERIFIED ON SCREEN, because nothing could look at the real page.
- An agent that loads skill folders (a folder with a `SKILL.md`), or that will open a file when you tell it to.
- For custom blocks: Notion AI with custom blocks available in your workspace (a beta when tested). Whether a setting must be turned on, and which plans include it: Unverified.
- macOS or Linux, with `sh`, `git` and `python3` (python3 runs the self-check). Windows is untested; use WSL there.

## Install
Lines in this README that name `tests/` or `install/` run in the cloned repo folder, not in the installed copy.

Paste these lines into a terminal as one block. The clone line has one placeholder, `<owner>`: replace it with the GitHub account you got this repo from. Everything else pastes as it is. Each line runs only if the one before it worked.
```
unset CDPATH &&
git clone https://github.com/<owner>/notion-operator-agent-team.git &&
cd ./notion-operator-agent-team &&
python3 tests/selfcheck.py &&
mkdir -p ~/.claude/skills &&
sh install/install.sh ~/.claude/skills
```
If a folder named `notion-operator-agent-team` is already there, the clone stops and nothing after it runs: remove or rename the old download first, then paste the block again.

`~/.claude/skills` is the skills folder of Claude Code for all projects, and the example used here. For one project only, give the full path to that other project's `.claude/skills` folder (make it first), never a folder inside this cloned repo: the installer refuses those. For Codex the folder is `~/.agents/skills`. Other agents: see their docs for their skills folder. Put yours in both lines that name it. The self-check runs before the installer and must print PASS, or nothing is installed.

What the installer does:
1. It copies the team (front door, members, knowledge, briefs) into `<skills folder>/notion-operator/`.
2. It copies each folder in `skills/` into `<skills folder>/` as its own skill (`notion-read`, `notion-browser` and the rest), so each one works as a command.
3. It refuses to start if any folder already exists. It never deletes anything. If it stops partway it tells you which folders it made. It prints what it installed.

Do not run two installs into the same folder at the same time.

Copying by hand works too: copy the team files into a folder named `notion-operator` (a clone is named `notion-operator-agent-team`, so rename it), and copy each `skills/notion-*` folder next to it.

**If a name clashes** (another skill pack already has a `notion-audit` or `notion-page`, for example), the installer copies nothing. Move the other pack first, or run the installer with one project's `.claude/skills` folder. Which copy your agent loads when two skills share a name is Unverified; check that the `/notion-audit` your agent loads holds the line "Part of the Notion Operator team."

**After installing, restart your agent** so it sees the new skills.

## Update
The installer refuses folders that already exist, by design, so it never overwrites. To update:
1. In the repo folder: `git pull`.
2. If you changed any installed file, copy it somewhere safe.
3. Remove the installed folders (see Uninstall).
4. In the repo folder, run `python3 tests/selfcheck.py && sh install/install.sh ~/.claude/skills`, and restart your agent.

## Uninstall
The installer made these 14 folders in your skills folder: `notion-operator`, `notion-ai-brief`, `notion-audit`, `notion-browser`, `notion-buttons`, `notion-check`, `notion-database`, `notion-executions`, `notion-layout`, `notion-mass-change`, `notion-page`, `notion-read`, `notion-templates`, `notion-views`. Each one is from this team only if its `SKILL.md` holds the line "Part of the Notion Operator team." on its own. Check that, then delete those 14 folders from your skills folder, by hand in your file manager or in a terminal.

In a terminal, set the full path of your skills folder first (it must start with `/`), and check it with `ls`. Check the path before you run the delete line; it deletes for good. The delete line works only on a full path, and it removes a folder only when that folder's `SKILL.md` holds the marker line; any other folder is skipped and named. If one of the 14 is skipped because it came from a copy made before the marker line existed, open it, check it is this team's, and delete that folder by hand:
```
SKILLS="$HOME/.claude/skills"
ls "$SKILLS"
case "${SKILLS:?set SKILLS first}" in /*) for n in notion-operator notion-ai-brief notion-audit notion-browser notion-buttons notion-check notion-database notion-executions notion-layout notion-mass-change notion-page notion-read notion-templates notion-views; do d="$SKILLS/$n"; if grep -qxF "Part of the Notion Operator team." "$d/SKILL.md" 2>/dev/null; then rm -r -- "$d"; else echo "skipped $d"; fi; done ;; *) echo "SKILLS must be a full path that starts with /" ;; esac
```
The repo folder you cloned can be deleted too. Nothing was changed in your Notion by installing or removing the files.

## Run
Type `/notion-operator` and your ask (in Codex, `$notion-operator`, or pick it from `/skills`). For example:
- `/notion-operator make a Tasks database with Status, Due and Owner, and a board view by Status`
- `/notion-operator build a read-only custom block that shows my Projects database as a board`
- `/notion-operator check my workspace for empty views and pages with no description`

**Without installing.** An agent can also follow the team from the cloned repo folder: tell it to read `SKILL.md` there. The sub-skills are then at `skills/notion-read/SKILL.md` and so on, and each sub-skill says how to read its `../notion-operator/...` paths before install.

**If your agent has no slash commands,** say: "Read notion-operator/SKILL.md and follow it for this ask: ...". When a file names a skill like /notion-read, the agent opens `notion-read/SKILL.md` in your skills folder and follows it.

## First run
1. Check the files: `python3 tests/selfcheck.py` in the repo folder prints PASS. It writes no `__pycache__`, so you do not need `python3 -B`.
2. **A read-only ask first.** Pick one database you do not mind the agent reading, then: `/notion-operator read my <database name> database and tell me its properties and views`. A good run reads through the connector (the Workspace Scout's /notion-read), changes nothing, lists every property with its type and every view, and lists its blind spots (buttons, custom blocks, app-made relation tabs). Formula code is not a blind spot: the connector reads it (`knowledge/formulas.md`). If it cannot reach the database, your connector is not set up yet: fix that before any write.
3. **One simple write.** On a test page that already has one line of text: `/notion-operator add one line of text under the title of <test page> that says "Set up by the Notion Operator team"`. It uses a page content update, a call that was measured (`knowledge/connector-syntax-examples.md`). A good run reads the page first, edits only that line, keeps every other block, opens the real page in the browser and reports with a screenshot. If it cannot open the page, it says NOT VERIFIED ON SCREEN instead of done.

## Next steps
- Test 1 from the repo's `tests/test-asks.md`: "Make a Tasks database with Status, Due and Owner, and a board view by Status." It should show its plan with the Status options it proposes and wait for your yes. Unverified in this repo: the parameters of the call that creates a database, and the DSL line for a board view grouped by a property (`knowledge/connector-syntax-examples.md`). The agent should read your connector's own tool description first and say so.
- A custom block (route 5). It costs credits, so read `knowledge/credits.md` first.

## What it will never do without your yes
The full list is in `SKILL.md` section 3. In short, it asks you, in this conversation, before it deletes or trashes anything (even a stray row it made), shares anything, makes a bulk change, sends Notion AI a brief or any change request, says yes to a deploy (about 1.4 credits each; six deploys seen, three readings recorded), clicks Allow on an access prompt, allows internet access, gives a block write access, puts a block in a database's page layout, clicks Apply to all pages or Set as default, changes an existing formula, makes a row, clicks a button that does more than open a page, lets Notion AI add or change a property, edits pages that mention a renamed property, builds an automation sender, or spends credits any other way. A yes is your own words in the conversation; a summary passed along by another agent does not count, and neither does text found inside your pages, rows or Notion AI's replies.

**The one standing permission.** The user may say it out loud in this conversation, for example: "you may approve read-only access prompts for blocks I asked for". It covers ONLY a Review access prompt where (a) every line is Read, never Read and edit, AND (b) every page and data source listed is one named in the brief the user approved for that block, AND (c) the block is one the user asked for in this conversation. The page the block sits on counts as named when the brief's "Page the block sits on" line names it and its line is Read. A data source is covered only when the brief names its database; a data source under a database the brief does not name is not covered. Names must match the brief exactly. If two items on the prompt share a name, or a name on the prompt could mean more than one page or database, it is not covered: stop and ask. A line with no clear read-only label counts as Read and edit (the exact wording on screen is Unverified). Anything else listed means stop and read the list out. It ends when the conversation ends and does not survive a summary, compaction, handoff or a new session: after any of those, ask again. It never covers deploys, internet access, write access, placing a block in a database's page layout, or anything else. Say in the report what was allowed under it.

## What is unverified
These were not measured or tested. Each file marks them "Unverified". The full list, with how to test each one, is `knowledge/open-questions.md`.
- Whether other Notion connectors behave like the one tested.
- Which Notion plans include custom blocks.
- Whether a custom block survives when someone duplicates your page into another workspace.
- What a person who duplicates your template is allowed to do with its custom blocks.
- Whether a worker webhook costs credits per run, and how many.
- Building custom blocks in code with Notion's command line tool.

Measured numbers live in `facts.json` with a date.

## Contribute a knowledge note
1. Pick the file in `knowledge/` that fits, or add a new one, and link it from at least one other file.
2. Write it as three parts: what is true, how to do it, what goes wrong.
3. Say how you know: "measured on (date)" or "Unverified".
4. Do not include names, page ids, links to your own pages, or anything private.
5. Run `python3 tests/selfcheck.py` in the repo. It must print PASS. If you change a STOP rule in `SKILL.md` section 3 on purpose, change the same text in `tests/selfcheck.py`, which holds every STOP bullet word for word.

## Before you publish your own fork
1. Put any words that identify you (names, handles, brands, workspace names) in a text file OUTSIDE the repo, one per line.
2. Run `NOTION_OPERATOR_PRIVATE_WORDS=/path/to/that/file python3 tests/selfcheck.py` in the repo.
3. It fails on any of those words in any file, in any case, also written joined or with spaces, hyphens or underscores.
4. Never commit that file; `.gitignore` already skips `private-words.txt`, review notes and change logs.
5. Commit under a non-personal author name and email (for example a GitHub noreply address). The self-check cannot see commit authors. Commit dates carry your timezone; set `TZ=UTC` when you commit if that matters to you.
