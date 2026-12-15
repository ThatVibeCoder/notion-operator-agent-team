# For the AI agent installing this team

Someone pasted this repo's link and asked you to install it. It is just skill files: copy them into their skills folder. Keep every message short and plain.

1. **Clone the repo** into a new folder in their Downloads folder. Run the next step from inside it.
2. **Install it.** Run `python3 tests/selfcheck.py` first. If it does not print PASS, stop and show them the output. Then, on Mac or Linux: `mkdir -p <skills folder> && sh install/install.sh <skills folder>`
   - Claude Code: `~/.claude/skills`
   - Codex: `~/.agents/skills`
   - Windows: copy the files by hand, as the README section "Install" says.
   - If your app asks for permission to write there, ask the person to approve it. Never overwrite or delete a folder that is already there.
3. **Connect Notion**, if Notion's own connector is not connected yet. They sign in themselves.
   - Claude Code: `claude mcp add --transport http --scope user notion https://mcp.notion.com/mcp`, then they restart, type `/mcp`, pick notion and sign in.
   - Codex: `codex mcp add notion --url https://mcp.notion.com/mcp`, then `codex mcp login notion` if no sign-in window opened.
4. **Check the browser.** See if you can open a browser that is signed in to their Notion. If not, help them set one up. The team uses it to look at the finished page. Without it the team still works, but it cannot check the real page.
5. **Tell them to restart the app**, then start the team with what they want built: `/notion-operator` in Claude Code, `$notion-operator` in Codex.
