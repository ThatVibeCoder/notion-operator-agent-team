# Credits

## What is true
Custom blocks, views and pages run as Notion workers. Workers use credits. Measured 2026-12; readings on one custom block (1.38), one custom view (1.36) and one custom page (1.37):
- **A deploy costs about 1.4 credits (six deploys seen, three readings recorded); one early reading showed 0 before the number caught up**, for each of the three kinds. Each deploy showed two runs: the deploy and a capabilities check.
- **Viewing, clicking and editing data cost nothing** (seen once, read-and-draw blocks only). Two edits to the data behind blocks added no runs and no credits.
- **A redeploy is a new deploy.** Expect the same cost again.
- **The usage number lags.** The list of runs updates at once. The credit total showed up about 7 minutes later.

Not measured (Unverified; the full list is in `open-questions.md`):
- Which plans include custom blocks, and how many credits a plan gives each month.
- What a worker webhook costs per run (`executions-database.md`).
- Whether a Notion AI chat that does not deploy uses credits.

All numbers live in `facts.json` with a date. Update them when you measure again.

## How to do it
**Before a build.** Tell the user it is one deploy, about 1.4 credits (six deploys seen, three readings recorded). Get a yes for that one deploy. The same holds for every redeploy (`talking-to-notion-ai.md`).

**Any other spend.** If you do not know what an action costs (a worker webhook, a Notion AI chat that does not deploy, anything not in `facts.json`), say "the cost is not known" before you ask for a yes.

**During a build.** Batch every fix into one redeploy. Never redeploy without a new yes, even to test a small idea.

**After a build.**
1. Note the time of the deploy.
2. Check the run list. You should see the deploy run and the capabilities run.
3. Wait at least 7 minutes, then read the credit total for that worker.
4. Report the number in the close-out.

Where to read usage: the workspace's usage or credits screen in the app, or Notion's worker command line tool, which has a usage command per worker (seen once). Exact menu names: Unverified, they may change during the beta.

**Choosing designs.** If two designs give the same result, prefer the one that runs only at deploy. A block that only reads and draws data cost nothing after deploy (seen once). Anything that runs on a schedule or on every change, such as a webhook sender, likely costs per run (Unverified).

## What goes wrong
- Reading the credit number right after a deploy and reporting zero. Wait for the lag.
- Five small redeploys while fixing one block. That is five deploy costs.
- Assuming viewing is always free. It was free for read and draw blocks in testing. A block that calls out to the internet or runs agents was not tested.
- Building a sender that writes a row per automation run through a worker. It likely costs every run (Unverified). Ask first.
