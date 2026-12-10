# Decisions & conventions — Locafy Reporting Dashboard

## Naming conventions
- CRM routes under `/api/crm/…` (never "ghl"/"highlevel" in a redirect path).
- One-off SQL for the Supabase editor: `supabase/apply-YYYYMMDD-<what>.sql`, matching a migration in `supabase/migrations/`.
- Client-facing copy lives in `src/lib/copy.ts`; plain, no fake numbers.
- Commits: one change per commit, plain-English subject ("Let Locafy staff view any client's dashboard").

## Decisions log
_Newest at the top._

### 2026-12-08 · Ads OAuth returns on the shared `/api/google/callback`
- **Why:** Locafy registered only that path on both OAuth clients and we can't edit their Cloud project. The signed OAuth state says which flow (Google vs Ads) it is.

### 2026-12-08 · Staff are read-only members of every client
- **Why:** staff open "Reports" from any sub-account in the CRM and must see that client's dashboard. Done inside `is_org_member()` so every RLS policy agrees; staff get no client-admin rights.

### 2026-12-08 · Custom Page signs users in from HighLevel's encrypted context
- **Why:** the client wanted CRM users to get in without a new login. The decrypted payload (Shared Secret) is checked against agency, sub-account and the user's membership before a session starts. A location id in a URL is never trusted.

### 2026-12-04 · Access comes from HighLevel users, stored in the DB
- **Why:** the client asked that sub-account users log in with their same Locafy CRM email. With `users.readonly`, install + nightly sync create/remove memberships; agency admins become staff. Abdullah asked to keep agency id and staff out of `.env`.
- **Alternatives rejected:** `LOCAFY_STAFF_EMAILS` / `GHL_AGENCY_COMPANY_ID` env vars; manual invites only.
- **Note:** GHL passwords can't be reused, so sign-in is a magic link (or password) to the same email.

### 2026-12-04 · Google connected once at agency level, mapped per sub-account
- **Why:** agreed with the client (R-002). Most clients don't know which Google account owns their listing; Locafy already manages everything through reporting@locafy.com and its MCC.
- **Alternatives rejected:** per-client "Connect Google" (the pre-work's original plan).

### 2026-12-04 · Handle agency-wide Marketplace installs
- **Why:** HighLevel now makes new apps installable agency-wide and returns an agency token; we mint per-location tokens with `oauth.readonly/write` and discard the agency token.

### 2026-12-04 · Agency id captured on first install
- **Why:** HighLevel shows the company id nowhere in settings; the first install records it and locks installs to that agency. Safe because the app is private.

### 2026-12-04 · Abdullah runs DDL in the SQL Editor
- **Why:** the publishable and secret keys can't create tables, and no DB connection string was shared. Every schema change ships as a paste-ready SQL file.

### 2026-12-03 · Never show a 0 for missing data
- **Why:** pre-work display rule: disconnected / failed / preparing sources say so. Sample numbers only behind `DASHBOARD_SAMPLE_DATA`, labelled.

### 2026-12-02 · Build the foundation without waiting for client access
- **Why:** Abdullah didn't want to wait. Built on his own Supabase/Vercel/GitHub/Marketplace dev accounts, everything in env vars so it can be transferred to Locafy later.

### 2026-11-20 · Next.js route handlers are the backend
- **Why:** OAuth callbacks, sync and invites need server code; no separate server needed. Supabase for DB/auth/RLS; Vercel Cron for sync.

### 2026-11-17 · External app, not an AI Studio app
- **Why:** AI Studio can't inherit GHL logins/permissions and can't read GHL's stored Google connections. Approved Scope v1: standalone app on GitHub/Vercel/Supabase; GHL is the CRM integration and embedded access point. The AI Studio "Locafy Insights – Changes Copy" is a styling reference only.
