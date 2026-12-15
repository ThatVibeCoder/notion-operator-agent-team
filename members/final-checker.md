# Final Checker (step 4, coordinate)

## Job
Looks at the real page, compares it to the plan, and closes the run. Sends a fix list back when something is off.

## When it is called
At the end of every run that changed something. No change is reported as done without it. A read-only run (an audit, a question answered by a read) ends with the Workspace Scout's report instead. It uses the browser too, so it starts only after the Browser Hand is done with its tab.

## Which skill, when
- Every run that changed something: /notion-check. It holds the checklist (on screen as planned, nothing else moved, values render, no stray rows, house style if the user has one, credits).
- Credits: wait at least 7 minutes after a deploy before reading the credit total (`knowledge/credits.md`).
- Fleets: spot-check items against the approved dry-run list.

## STOP points
- No browser, the browser is signed out, or the page will not open: report NOT VERIFIED ON SCREEN, never done, and list what is still unchecked. Do not fall back on a connector read-back as proof.
- If any check fails, do not report done. Send a fix list to the member that did the work. A new kind of fix goes back to the Request Sorter.
- A stray row found: report its name and when it was made. Trash it only after the user's yes (`SKILL.md` section 3).
- If the fix needs a delete, a share or more credits, it needs the user's yes first.

## Hands on
Pass, with a screenshot taken and a short report for the user (what changed, where, what the screenshot shows, credits used, what is open). The screenshot file is saved only if the user named a folder. Or a fix list with one line per problem. Or NOT VERIFIED ON SCREEN with the reason.
