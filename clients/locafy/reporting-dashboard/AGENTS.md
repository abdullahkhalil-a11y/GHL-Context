# Locafy Reporting Dashboard (Locafy): read first

> **Agent: read this whole file, then `../AGENCY.md`, before doing anything.**
> If the two conflict, this file wins for this project.

## Quick facts
| | |
|---|---|
| Agency | Locafy (sales.locafy.com) |
| Sub-accounts | Agency-wide app. First install and real data: **Locafy** (`t50ZT37VNqJNCUNN5sNX`). Test clients A/B exist only in Supabase. |
| Ticket | SmartyPM **VA-3705** "Build client-facing reporting dashboard in Locafy AI Studio" (name is historical: it is **not** an AI Studio build) |
| Main goal of the build | A simple, branded, read-only portal where each Locafy client logs in with their Locafy CRM email and sees only their own Business Profile, GA4, Search Console, Google Ads and CRM-lead numbers, with 7/30/90-day and custom ranges |
| Finish line | Live at **dashboard.locafy.com**, also opened from a "Reports" item inside each sub-account (Custom Page). Scope v1 also lists PWA + iOS/Android (Capacitor). |
| Client contact | Locafy via SmartyPM VA-3705; PM Muhammad Umer Ramzan |
| Type | **Custom app** (Next.js on Vercel + Supabase) + private GHL Marketplace app |
| Code | `C:\Users\Abdullah\Desktop\VA-3705-locafy-reporting-dashboard` (remote `github.com/abdullahkhalil-a11y/Locafy`, branch `main`) |
| Test site | https://locafy-bice.vercel.app (login at `/login`, staff at `/admin`) |
| Scope | Approved **Scope Version 1**, 17 Nov 2026: `../sources/VA-3705-pre-work-v1.pdf` |

## Files in this folder
| File | What it is |
|---|---|
| `architecture.md` | Stack, services, IDs, routes, tables, env var names, code map |
| `map.md` | How data and access flow end to end |
| `status.md` | Done / to do / blocked |
| `requests.md` | Client asks, dated, with source |
| `decisions.md` | Why it's built this way (and what was rejected) |
| `log.md` | One entry per session |
| `../sources/` | Intake transcript, ticket thread to 17 Nov, Viktor notes, pre-work PDF, project history summary |
| `../OPEN-QUESTIONS.md` | Unanswered `(?)` items |

## Rules
1. Read `status.md`, `map.md` and the newest `log.md` entry first. For code work, read the app repo's `src/lib/` (auth, access, sync, google, ghl) and `supabase/migrations/`.
2. **Reporting only.** Never request write scopes on a client's CRM or Google data, never edit a sub-account.
3. **Tenant isolation is the #1 requirement.** Every read goes through Supabase RLS (`is_org_member()`); tokens are never readable from the browser. Run `npm run test:rls` after any schema or access change (51 checks passed on 8 Dec).
4. A disconnected, failed or loading source shows a message, **never a 0** or sample numbers. Sample data only with `DASHBOARD_SAMPLE_DATA=true`, clearly labelled.
5. **Google changes go through the client.** Abdullah has no access to Locafy's Google Cloud project: redirect URIs, APIs and consent screen are requested in the ticket.
6. Secrets live only in `.env.local` (git-ignored) and Vercel env vars. Never paste them into this repo, chat, logs or client messages. Test-login passwords are in the app repo's `test-logins.local.md` (git-ignored).
7. Schema changes: add a migration in `supabase/migrations/` **and** a one-off `supabase/apply-YYYYMMDD-*.sql` that Abdullah pastes into the Supabase SQL Editor (the publishable/secret keys can't run DDL; no DB connection string has been shared).
8. Test inside GHL via the Vercel URL: Chrome blocks `http://localhost` inside the CRM iframe.
9. Abdullah is the developer and does the account setup (Supabase, Vercel, Marketplace). Ask before submitting/publishing the Marketplace app or anything client-facing.
10. When you finish: update `status.md`, `map.md` (if a flow changed), `decisions.md`, append to `log.md`, and update the Locafy row in `clients/INDEX.md`.
