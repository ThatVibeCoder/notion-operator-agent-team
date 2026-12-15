# Custom block brief: fill-in template

Copy this, fill every line, and show it to the user before pasting it into Notion AI. Only the session that can see the user's own yes takes a gated step. A helper that cannot see it reads, prepares, drafts and checks, then stops at the gate and hands that one step back to the session that holds the yes. A helper gives the filled brief to that session, which shows it to the user. Nothing is pasted until the user says yes to the brief and to one deploy (`knowledge/talking-to-notion-ai.md`). A complete worked example is `briefs/example-team-board-brief.md`. Delete the hints in brackets. A line left empty is a guess Notion AI will make for you.

---

**What to build:** [custom block / custom view on one database / custom page]

**Name:** [short name, for example "Project Board". Notion AI may also give it a worker name: note it, you need it to update the block later.]

**In one line:** [what it shows and who it is for]

**Data it reads:**
- Database: [exact name] ([link])
  - [Property name] ([type: title / text / select with options A, B, C / relation to X / number / date / formula output as text])
  - [one line per property it uses]
- Database: [second one, if any]

**Page the block sits on:** [page name. Required: the access prompt for this page (Read) counts as named only when it is named here.]

**Does it read that page:** [Does it read the page it sits on? For example "show only the members related to the row page this block is on". If not, say "it does not depend on the page".]

**Layout, top to bottom:**
1. [header: what text, what numbers]
2. [main area: cards, columns, lanes, a table, a diagram]
3. [footer or empty area]

**What clicking does:**
- [Click a card: opens that row in side peek]
- [Click a filter: shows only that status]
- [Anything not listed does nothing]

**Access:** [Pick one]
- Read-only. No writes to any database.
- May edit ONE database: [name], only the property [name], only when [the user drags a card / picks from a menu].

**Empty state:** [what to show when there are no rows]

**Look:** [for example: plain and minimal, a few gray tones, one accent color (#hex), follows Notion light and dark mode, no emoji, no shadows]

**Do not:** [anything it must not add, for example "no charts", "no internet access", "no extra buttons"]

**When done:** Ask me before you deploy. Deploy once.

---

## Checks before you paste it
- The page the block sits on is named.
- Every property name is spelled exactly as in the database, with its type.
- Rich-text properties are named as text, so the build reads them.
- Access is read-only, or one database with a yes from the user.
- The user has seen this brief and said yes to it and to one deploy.
- The click list says what every click does.
