# {{SUBACCOUNT_NAME}} ({{AGENCY}})

> **Agent: read this whole file, then `../AGENCY.md`, before doing anything.**
> If the two conflict, this file wins for this sub-account.

## Quick facts
| | |
|---|---|
| Agency | {{AGENCY}} |
| Sub-account | {{SUBACCOUNT_NAME}} |
| Location ID | {{LOCATION_ID}} |
| Business type | _e.g. med spa, roofing, coaching_ |
| Main goal of the build | _e.g. book consultations from FB ads_ |
| Client contact / channel | _e.g. #client-acme in Slack_ |
| Type | GHL sub-account / custom app / both |

## Files in this folder
| File | What it is | Who edits it |
|---|---|---|
| `map.md` | How everything connects (lead flow, automations, data) | Agent + you |
| `status.md` | Done / in progress / to do / blocked | Agent + you |
| `requests.md` | What the client asked for, dated, with source | Agent + you |
| `decisions.md` | Why things are built this way + naming rules | Agent + you |
| `log.md` | One entry per work session | Agent |
| `inventory/` | Snapshot of what exists in the account | **Generated only — never hand-edit** |

## Rules

### Before you start
1. Read `map.md`, `status.md`, and the newest entries in `requests.md` and `log.md`.
2. Check the inventory date at the top of each `inventory/` file. If it's more than 7 days old, or you're about to change something, re-sync first (see below).
3. Confirm the task against `requests.md`. If the request isn't in there, add it before you build.

### While you work
4. **Never create something that already exists.** Search `inventory/` for any workflow, form, calendar, custom field, tag, pipeline or funnel before you create it. Reuse or extend what's there.
5. Follow the naming conventions in `decisions.md`. Don't invent new ones.
6. Don't delete or unpublish anything without asking first.
7. If something in the account doesn't match `map.md`, the account is the source of truth. Fix `map.md` and note it in `log.md`.

### When you finish (every time, even for small changes)
8. Re-sync the inventory.
9. Update `status.md` (move items between sections).
10. Update `map.md` if any connection changed (new trigger, new tag, new stage, etc.).
11. Add any new "why" to `decisions.md`.
12. Append an entry to `log.md`.

## Re-syncing the inventory
- **With KHL (Kontrol HighLevel) connected:** call `sync_subaccount` for location `{{LOCATION_ID}}`, then `subaccount_overview` / `list_resources`, and rewrite each `inventory/*.md` file in the format shown in it. Use `read_workflow` for any workflow you're touching.
- **Without KHL:** ask the user to export or paste the lists, then rewrite the files.
