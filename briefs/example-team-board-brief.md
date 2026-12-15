# Example brief: a read-only project board

A complete worked example. It uses a generic "Projects" database. Swap in your own names and links. Like every brief, it is shown to the user, and pasted only after the user says yes to it and to one deploy (`briefs/custom-block-brief-template.md`).

---

**What to build:** custom block

**Name:** Project Board

**In one line:** A live board of every project, grouped by stage, so anyone can see at a glance what is in progress, what is next and what is done.

**Data it reads:**
- Database: Projects ([link to your Projects database])
  - Name (title)
  - Stage (select: Idea, Doing, Review, Done)
  - Owner (person; show the first name)
  - Client (relation to Clients; show the related page's name)
  - Summary (text, one or two sentences)
  - Risk (select: Low, Medium, High)
  - Due (date)
- Database: Clients ([link])
  - Name (title)

**Page the block sits on:** Projects Home

**Does it read that page:** It does not depend on the page. It shows all projects.

**Layout, top to bottom:**
1. A header line: "Projects" on the left. On the right, small counts: "N doing, N in review, N done".
2. Four columns, one per Stage, in this order: Idea, Doing, Review, Done. Each column has its name and count at the top.
3. In each column, one card per project, sorted by Due. A card shows:
   - Name, in bold
   - Owner's first name, small and gray
   - Client name, small and gray
   - Summary, up to two lines, then cut with an ellipsis
   - Risk as a small dot: Low gray, Medium the accent color, High dark gray. Show the word on hover.
   - Due as "Due in 3 days" or "3 days late"
4. If a column has no projects, show "None" in gray.

**What clicking does:**
- Click a card: opens that project's row in side peek.
- Nothing else is clickable.

**Access:** Read-only. No writes to any database.

**Empty state:** If there are no projects at all, show one gray line: "No projects yet. Add a row to Projects."

**Look:** Plain and minimal. A few gray tones and one accent color (#2F80ED). Follows Notion light and dark mode. No emoji, no shadows, thin borders, rounded corners on cards.

**Do not:** No charts. No buttons. No internet access. No write access.

**When done:** Ask me before you deploy. Deploy once.

---

## Why it is written this way
- Each property has its type, so the build does not mis-read text fields as empty.
- One click action only, so there is no surprise behaviour.
- Read-only, so the Review access list should show the page named above and one or two databases with Read access, and nothing else. Read that list out to the user before you Allow.
- Four fixed columns in a fixed order, so the board does not change shape when a stage has no projects.
