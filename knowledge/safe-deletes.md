# Safe deletes

## What is true
- Deleting is the step most likely to lose work. Every delete or trash needs the user's yes in this conversation, for the exact items (`SKILL.md` section 3).
- Notion has a trash. Trashed pages and rows can be restored, and purging the trash is permanent. General Notion behaviour, not tested here.
- The connector cannot delete a view. Views are deleted in the app: right-click the view tab, Delete view.
- Deleting a view: whether it can be restored is Unverified. Treat it as permanent.
- Some connectors ask for a confirmation word before they remove pages (Unverified). Do not rely on it. The user's yes in this conversation is the gate.
- Clicking New on a database makes a real row, even if you only meant to look at templates.

## How to do it
**Before.**
1. List the exact items: name, type, where it lives, and what links to it.
2. Say what is lost and whether it can be restored from trash.
3. Ask the user. Wait for "yes" or "delete" for those items.

**What counts as the yes.** The user's own words, after you read back the exact list. Words that describe items without naming them ("delete the three old views") start the job: list the candidates by exact name, read them back, and the user's confirmation of that list is the yes. One yes can cover a list, but only the items read back just before it. A summary from another agent is not a yes (team `SKILL.md` section 3).

**Do it.**
1. Trash. Never purge.
2. Act on one item at a time, even under one yes for a list, and re-count after each, so a mistake stops at one item.
3. For views: the Database Builder lists them, and the Browser Hand's click path deletes them in the app (route 4): right-click the tab, Delete view. The session that holds the user's yes makes each delete click itself; a Browser Hand running as a helper prepares the path and stops at the gate.

**After.**
1. Re-count. The database or page should have exactly the number you expect.
2. Check nothing else went with it. A trashed parent page takes its child pages (general Notion behaviour, not tested here).
3. Report what was trashed and how to restore it.

**Stray rows.** If you made a stray row (for example a click on New), stop. Tell the user its name and when you made it, and trash it only on their yes. Re-count after. Never hide it. Do not assume a blank row is yours: the user may be adding one at the same moment (`shared-editing.md`).

**Test rows.** Name test rows so anyone can see they are tests, for example "Sample row (test)". Ask before trashing them. The user may want to keep one to look at.

## What goes wrong
- A yes for one item read as a yes for a whole list.
- A yes passed along by another agent, even as an exact quote. Only the session that can see the user's own yes takes a gated step. A helper that cannot see it reads, prepares, drafts and checks, then stops at the gate and hands that one step back to the session that holds the yes.
- Trashing a page that a database template or a link points at. Find what links to it first.
- Clicking New on a database that must stay empty, such as a template's sample database.
- Forgetting the re-count, so a second accidental row stays.
