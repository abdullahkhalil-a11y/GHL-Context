# JJ Cleaning LLC (Buzhive Systems)

> **Agent: read this whole file, then `../AGENCY.md`, before doing anything.**
> If the two conflict, this file wins for this sub-account.

## Quick facts
| | |
|---|---|
| Agency | Buzhive Systems (app.buzhive.com) |
| Sub-account | JJ Cleaning LLC |
| Location ID | qhQNvBCiKqzD8ZYd9HdR (KHL subaccount 01a12d6d-7f04-72ab-a236-d63cb0654107, full control) |
| SmartyPM task | VA-2741 "Audit and Rescue JJ Cleaning LLC GHL Subaccount" (Boost) |
| Business type | Residential + commercial cleaning, 7 crews |
| Main goal of the build | Audit, repair, simplify and finish the existing system so Paulo and Andre actually use it: Maya AI calls, follow-up, scheduling, invoicing |
| Client contact / channel | Mark, in the SmartyPM VA-2741 chat |
| Type | GHL sub-account |

## Files in this folder
| File | What it is | Who edits it |
|---|---|---|
| `map.md` | How everything connects (call flow, automations, data) | Agent + you |
| `status.md` | Done / in progress / to do / blocked | Agent + you |
| `requests.md` | What the client asked for, dated, with source | Agent + you |
| `decisions.md` | Why things are built this way + naming rules | Agent + you |
| `log.md` | One entry per work session | Agent |
| `inventory/` | Snapshot of what exists in the account | **Generated only — never hand-edit** |
| `../sources/` | Intake transcript + full SmartyPM chat up to 16 Nov | Reference |

## Rules

### Before you start
1. Read `map.md`, `status.md`, and the newest entries in `requests.md` and `log.md`.
2. Re-sync the inventory before you change anything (first sync 2026-12-09; see below).
3. Confirm the task against `requests.md`. If the request isn't in there, add it before you build.

### While you work
4. **Never create something that already exists.** Search `inventory/` first.
5. Follow the naming conventions in `decisions.md`.
6. Don't delete or unpublish anything without asking first.
7. **Never put 404-447-7749 back in the Business Phone field** (Settings > Business Profile). It makes Maya answer her own transfers. See `map.md` Gotchas.
8. If the account doesn't match `map.md`, the account wins. Fix `map.md` and note it in `log.md`.

### When you finish (every time)
9. Re-sync the inventory. 10. Update `status.md`. 11. Update `map.md` if a connection changed. 12. Add any new "why" to `decisions.md`. 13. Append to `log.md`.

## Re-syncing the inventory
- **With KHL connected:** `sync_subaccount` for this location, then `subaccount_overview` / `list_resources`, and rewrite each `inventory/*.md` file. Use `read_workflow` for any workflow you touch.
- **Without KHL:** use Abdullah's Chrome (signed in to app.buzhive.com) or ask him to export the lists.
