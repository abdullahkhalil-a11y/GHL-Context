# Account Customizer & How-To Guide (Marketing with April): read first

> **Agent: read this whole file, then `../AGENCY.md`, before doing anything.**
> If the two conflict, this file wins for this project.

## Quick facts
| | |
|---|---|
| Agency | Marketing with April (app.marketingwithapril.com) |
| Sub-accounts | Installed agency-wide; tested on **DEMO** (location ?) and **Marketing with April** (`ACd7WR6pKb9ZBRCCRp0Q`, receives the client contacts) |
| Ticket | SmartyPM **VA-3969** "Build Automated Client Onboarding Form & Drive Sync System" |
| Main goal of the build | Each client fills a multi-step onboarding form inside their sub-account; answers fill the sub-account (profile, logo, custom values), a Google Drive folder named like the sub-account, and a contact in April's own sub-account. Plus a branded How-To checklist. |
| Deadlines | Done before **20 Dec 2026**; launch to all new clients **1 Jan 2027**. Live QA with Saleh required. |
| Client contact | April (owner), Saleh (PM) via SmartyPM VA-3969 |
| Type | **Custom app** (GHL Marketplace private app + Next.js on Vercel) + agency menu link |
| Code | `C:\Users\Abdullah\Desktop\april-customizer` (remote github.com/abdullahkhalil-a11y/april-customizer) |
| Live | https://april-customizer.vercel.app |
| Plan doc | https://claude.ai/artifact/RhUzZQsButmwtcce2rjABo |

## Files in this folder
| File | What it is |
|---|---|
| `architecture.md` | App stack, services, IDs, env vars, code map |
| `map.md` | What a save does, end to end, and what it writes where |
| `status.md` | Done / to do / blocked |
| `requests.md` | Client asks, dated, with source |
| `decisions.md` | Why things are built this way |
| `log.md` | One entry per session |
| `../sources/` | VA-3969 transcript and the 4 Dec handoff (full detail) |
| `../OPEN-QUESTIONS.md` | Unanswered `(?)` items |

## Rules
1. Read `status.md`, `map.md` and the newest `log.md` entry first. For code work, read `src/lib/fields.ts`, `src/app/api/customizer/submit/route.ts` and `src/components/customizer/*` in the app repo.
2. Code changes: feature branch → merge into `main` → push (Abdullah's standing preference; Vercel deploys main). **Don't change anything in April's GHL agency without asking Abdullah.** Use **yarn**.
3. Abdullah is a software engineer and sets up Supabase, Vercel, Google Cloud and the Marketplace app himself; you write code and plans. Secrets live in `.env.local` / Vercel env vars, never in this repo.
4. Test inside GHL via Vercel: Chrome blocks `http://localhost` iframes in GHL.
5. Never rename a How-To step id once it's used (progress is keyed on it).
6. When you finish: update `status.md`, `map.md` (if data flow changed), `decisions.md` (new whys), append to `log.md`, and update the row in `clients/INDEX.md`.
