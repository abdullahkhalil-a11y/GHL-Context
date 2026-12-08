# Testing — how a local Claude session tests this account

Files here:
- `30-scenarios.md` — bot test checklist (run in "Try your agent").
- `sales-bot-v2-prompt.md` — current v2 prompt + actions (from the setup pack).
- `sales-bot-v2-kb.md` — current KB text.
- `journeys.md` — live-walkthrough journey tests (workflows, test contacts).

## Hard rules (ask Abdullah first for anything outside these)
1. **Sales Bot v2 stays Mode Off.** Test only in "Try your agent". Never click Save while just testing. Check Mode = Off before any Save when editing.
2. **No publishing.** Drafts stay Draft. Don't touch live workflows, the General Support Bot, or Domain Configuration.
3. **Test contacts only:** fake name (e.g. "VA3844 Test <date>"), Abdullah's own phone/email. Never real leads. Never anything in CRC (no purchases, reports, disputes).
4. **No messages to the client** (SmartyPM, email, SMS) without Abdullah's OK. Drafts go in `../files/client-package/`.
5. **Deleting** anything (contacts, opportunities, workflows) needs Abdullah's OK.
6. **Tools:** KHL (`mcp__kontrolhighlevel-vps__*`, agency "Credit Repair Cloud", location XyS1SCXGjuArFdmET7CA) for reading/checking workflows (`read_workflow`, `list_resources`). Browser work (bot test chat, UI-only settings) in a **Sonnet subagent** to save tokens; it reports back.
7. Write results back: tick `../status.md`, add a `../log.md` entry, keep verified vs assumed separate.
