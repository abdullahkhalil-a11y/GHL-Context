# 2nd Chance Credit Solutions (Credit Repair Cloud) — VA-3844

> **Agent: read this whole file, then `../AGENCY.md`, before doing anything.**
> If the two conflict, this file wins for this sub-account.
> Then read `status.md` (current state, verified vs assumed) and `map.md`.

## Quick facts
| | |
|---|---|
| Agency | Credit Repair Cloud (white-label Marketing Hub, hub.creditrepaircloud.com) |
| Sub-account | 2nd Chance Credit Solutions |
| Location ID | XyS1SCXGjuArFdmET7CA (KHL subaccount id 01a20e83-f044-75fb-8915-640f3adf023d, full control) |
| Business type | Credit repair company |
| Main goal of the build | VA-3844: CRM pipeline + AI chat agent covering the whole lead-to-client journey (Meta + referral leads → sign up in CRC → onboarding), with human hand-off, notifications and reminders |
| Client contact / channel | Owner: Neil Mustafa (Account Admin in the Hub). SmartyPM task VA-3844 |
| Related tasks | VA-3849 (Hamza M): 14-Day prospect text/email campaign. Landing page and Voice AI are separate tasks |
| Domains | 2ndchancecs.com (main, DNS/hosting by CRC). GHL sending domain **reply.2ndchancecs.com** (verified 8 Dec). Default sender still getcredithelpnow.com. Signup site 2ndchancecs.getcredithelpnow.com. Client portal secureclientaccess.com |
| Type | GHL sub-account fed by CRC's integration |

## Files in this folder
| File | What it is |
|---|---|
| `status.md` | Done / waiting / to do, **verified vs assumed kept apart**. Start here |
| `map.md` | How leads, CRC sync, bots and workflows connect |
| `requests.md` | What the client asked for, dated, with source |
| `decisions.md` | Ground rules and why things are built this way |
| `log.md` | One entry per work session |
| `inventory/` | Snapshot of the account from KHL (first filled 2026-12-08) |
| `testing/` | **Testing kit:** rules for local test sessions (`README.md`), 30-scenario bot checklist, journey tests, current v2 prompt + KB |
| `files/` | Copies of the project files: scope PDFs, intake chat, build tracker/plan/audit, Sales Bot v2 setup pack, client package + replies, DNS proof screenshots |

## Links (Claude artifacts; open while signed in to claude.ai)
- Client package (AI instructions, KB, samples, 30-scenario test guide): https://claude.ai/artifact/JMkFHbpEzaxvgDzPyfggyQ (PDF in `files/client-package/`)
- Open promises to the client: https://claude.ai/artifact/RAmH82DNy81CHerSEDUGed
- Combined campaign schedule: https://claude.ai/artifact/RjjV6qEKtMDeADwRKtdb2X
- 72h campaign pause/resume explainer: https://claude.ai/artifact/LdC2u37wHV9UaGMMjNH4QB

## Testing from this folder (local Claude Code)
Read `testing/README.md` first. Short version: Sales Bot v2 stays Mode Off and is tested only in "Try your agent" (never Save while testing); no publishing; fake test contacts with Abdullah's phone/email only; no client messages, deletions or CRC actions without Abdullah's OK; KHL for workflow checks, Sonnet subagents for browser work. Record results in `status.md` + `log.md`.

## Rules (specific to this account)
1. **Everything stays Draft / Off until the client approves.** Never publish a draft workflow, never set Sales Bot v2 to Auto-Pilot, never switch off the General Support Bot without the client's approval relayed by Abdullah.
2. **No double messages:** an old and a new version of a sending workflow are never both published.
3. Test only with fake contacts using Abdullah's own phone/email. No CRC purchases, credit reports or disputes.
4. Abdullah approves each batch of changes before anything is changed.
5. Before KHL `update_workflow`, note that KHL keeps pre/post snapshots; `rollback_push` undoes.
6. Don't delete/re-add the sending domain (it would get a new DKIM key) and don't use GHL's Auto-Configure DNS.
7. Explain any non-GHL tool (CRC, cPanel, eNom, Mailgun, WHMCS) in plain words; Abdullah knows GHL and software, not credit-repair tools.
8. When reporting, separate **verified** (checked, with date/source) from **assumed**.
9. Keep token use low: browser checks via Sonnet subagents; KHL for workflow reads/builds where it's faster.
10. No logins in any tracked file; use `../CREDENTIALS.md` (git-ignored).

## General pack rules
- Before: read `map.md`, `status.md`, newest `requests.md` and `log.md`. Re-sync inventory if you're about to change something.
- While: never create something that already exists; don't delete or unpublish without asking; the account wins over `map.md` — fix the map and log it.
- After: update `status.md`, `map.md`, `decisions.md`, add a `log.md` entry.

## Re-syncing the inventory
KHL is connected (agency "Credit Repair Cloud"): `sync_subaccount` for XyS1SCXGjuArFdmET7CA, then `subaccount_overview` / `list_resources`, and fill `inventory/*.md` per `inventory/README.md`. Use `read_workflow` for any workflow you touch.
