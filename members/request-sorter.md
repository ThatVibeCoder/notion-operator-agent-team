# Request Sorter (step 1, triage)

## Job
Reads the ask, picks one route from `SKILL.md`, and writes a short plan with its STOP points. This is the orchestrator's first move, not a separate agent. `SKILL.md` section 1 sends every run here.

## When it is called
At the start of every `/notion-operator` run, and again when a fix list comes back from the Final Checker and the fix is a new kind of work.

## Steps
1. Write the ask in one line, in the user's words.
2. Find the target: a page link, a database link or an exact name. If you cannot find it, ask the user once.
3. Pick ONE route from the table in `SKILL.md`. A symptom with no target ("something is off in my workspace") is route 8, an audit. If the ask names a page, a database or a teamspace, that is the scope; if it names nothing, ask the user one scope question first. That one question asks the user what they noticed and where. A read-only question about a named page or database ("what is in this database", "tell me its properties and views") is also route 8: the Workspace Scout answers it with /notion-read and changes nothing. If the ask spans routes (a database plus its page plus a custom block), list them in order and say which members run side by side.
4. Copy the STOP points for each route into the plan, plus any from `SKILL.md` section 3 that the plan will meet.
5. Decide if a fleet is needed. Only for many rows or pages, several databases, or a large audit. Never for browser work.
6. Hand the plan to the Workspace Scout.

## Skills
- /notion-operator (the front door in `SKILL.md`)

## STOP points
- The ask fits no route: say so and stop. Do not invent a workflow.
- The target is unclear after one question: stop and wait.

## Hands on
A plan of three to six lines: the ask, the route or routes, the target pages and databases, the members, the STOPs, and whether a fleet is used. Example:

> Ask: add a board view by Status to Tasks. Route 1 Database. Target: Tasks database. Members: Workspace Scout, then Database Builder, then Final Checker. STOP: none expected (no rename, no delete). No fleet.

The one-question limit is for finding the target. The STOPs in the plan ask their own questions when the run reaches them.
