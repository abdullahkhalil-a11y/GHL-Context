# Architecture — Locafy Reporting Dashboard

_Last reviewed: 2026-12-09 against `main` at `e3bd024` (in sync with origin)._

## Stack
- **Next.js 16.4** (App Router, `src/`), React 19, TypeScript, **npm**. Route handlers are the backend (no separate server).
- **Tailwind CSS 4** + **Recharts 3**.
- **Supabase**: Postgres + Auth (password and magic link) + Row-Level Security. Project ref `anwrmgybwtgjpeyxjofc` (Abdullah's account).
- **Vercel**: https://locafy-bice.vercel.app. Cron `0 6 * * *` → `/api/cron/sync` (daily, 06:00 UTC).
- **GitHub**: `abdullahkhalil-a11y/Locafy`. Vercel deploys `main`.
- Stack named by the approved pre-work (page 3): Next.js, React, TypeScript, Tailwind, Recharts, Vercel, Supabase, GitHub as source of truth.

## GHL Marketplace app
- Private app on Abdullah's Marketplace developer account. App/version id `6b1310ae21b13518535b3851`. Draft, not submitted.
- Install: HighLevel v2 location chooser (`/v2/oauth/chooselocation` + `version_id`). New apps install **agency-wide**: we get one agency token, use it once to mint a **location token per chosen sub-account** (`/oauth/locationToken`), then discard it.
- The first install records Locafy's **agency company id** in the DB (`ghl_agency`); after that only installs from that agency are accepted.
- Scopes: `contacts.readonly opportunities.readonly locations.readonly users.readonly oauth.readonly oauth.write`. Adding a scope means **reinstalling**.
- Redirect URIs: `http://localhost:3000/api/crm/callback`, `https://locafy-bice.vercel.app/api/crm/callback`, `https://dashboard.locafy.com/api/crm/callback`.
- Install link is guarded by `GHL_INSTALL_SECRET` (`/api/crm/install?key=…`).
- **Custom Page** → `/embed`: the page asks HighLevel for the encrypted user context, `/api/embed/session` decrypts it with the app's **Shared Secret**, checks agency, sub-account and user access, and starts a Supabase session with no email. Auth cookies are partitioned/`SameSite=None` so they survive in the iframe; HighLevel and Locafy domains may frame the site.

## Google
- **One agency connection**, not per client. Staff click **Connect Google** and **Connect Google Ads** in `/admin` and sign in as `reporting@locafy.com`. Tokens stored encrypted in `google_accounts`.
- Main client scopes: `business.manage`, `analytics.readonly`, `webmasters.readonly`. Ads: `adwords` + developer token + `login-customer-id` (Locafy MCC).
- Ads uses a **separate OAuth client** (other Cloud project). Locafy registered only `/api/google/callback` on both clients, so the Ads flow returns there and the signed OAuth state picks the flow (`/api/google-ads/callback` still exists).
- Staff map each sub-account to its GBP location, GA4 property, Search Console site and Ads account in `/admin` (`google_properties`).

## Routes
| Route | Purpose |
|---|---|
| `/login`, `/auth/confirm`, `/auth/signout` | Supabase sign-in (password tab + "Email me a link") |
| `/dashboard` | Overview; `/dashboard/[section]` = Business Profile, Website and search, Advertising, CRM leads; `/dashboard/integrations` = status only for clients |
| `/admin` | Staff only: clients, access (add/remove by email, viewer/admin), Google connections, asset mapping, "View dashboard" per sub-account |
| `/embed` | HighLevel Custom Page entry (SSO) |
| `/api/crm/install`, `/api/crm/callback` | Marketplace install + OAuth |
| `/api/google/connect|callback`, `/api/google-ads/connect|callback` | Agency Google OAuth |
| `/api/embed/session`, `/api/embed/status` | Custom Page SSO |
| `/api/cron/sync` | Daily sync (needs `CRON_SECRET`); `?location=<id>&days=<n>` backfills one location |

## Database (Supabase)
`organizations, profiles, organization_members, ghl_locations, ghl_connections, google_connections, google_properties, reporting_metrics, sync_jobs, audit_logs, invitations` (pre-work model) + `google_accounts, ghl_agency, staff_members`.
- Migrations: `20261203000000_initial_schema`, `20261203000100_report_functions`, `20261205000000_agency_google`, `20261205000100_ghl_users_and_staff`, `20261208000000_staff_read_all`.
- One-off SQL for the editor: `setup-all.sql` (run 4 Dec), `seed-test-clients.sql` (run 4 Dec), `apply-20261205-all.sql` (staff table existed by 4 Dec evening, so it was run), `apply-20261208-staff.sql` (?).
- Staff are read-only members of every org via `is_org_member()`; they get no client-admin rights.
- Credentials (GHL/Google tokens) are encrypted with `TOKEN_ENCRYPTION_KEY` and never selectable by client roles.

## Env vars (names only; values in `.env.local` and Vercel)
`NEXT_PUBLIC_SUPABASE_URL, NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY, NEXT_PUBLIC_SITE_URL, DASHBOARD_SAMPLE_DATA, SUPABASE_SECRET_KEY, TOKEN_ENCRYPTION_KEY, OAUTH_STATE_SECRET, CRON_SECRET, SYNC_LOOKBACK_DAYS, GHL_CLIENT_ID, GHL_CLIENT_SECRET, GHL_REDIRECT_URI, GHL_AGENCY_COMPANY_ID (optional now; DB wins), GHL_INSTALL_SECRET, GHL_SHARED_SECRET, GHL_SCOPES, GHL_API_VERSION, GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET, GOOGLE_REDIRECT_URI, GOOGLE_ADS_CLIENT_ID, GOOGLE_ADS_CLIENT_SECRET, GOOGLE_ADS_REDIRECT_URI, GOOGLE_ADS_DEVELOPER_TOKEN, GOOGLE_ADS_LOGIN_CUSTOMER_ID, GOOGLE_ADS_API_VERSION`

## Code map
| Path | Purpose |
|---|---|
| `src/lib/auth.ts`, `authz.ts`, `dashboard-context.ts` | Who is signed in, which locations they can see |
| `src/lib/access/sync-ghl-users.ts`, `ensure-user.ts` | Access derived from HighLevel users (after install and nightly) |
| `src/lib/ghl/` | `client.ts` (tokens, API calls), `config.ts` (scopes), `sso.ts` (Custom Page decrypt) |
| `src/lib/google/` | OAuth flow, asset listing for the mapping screen |
| `src/lib/sync/` | Runner, registry, writer; `adapters/`: `ghl-leads`, `google-business-profile`, `google-analytics`, `search-console`, `google-ads` |
| `src/lib/reporting/` | Metric catalog, aggregation, repository, labelled sample data |
| `src/lib/crypto.ts`, `oauth-state.ts`, `audit.ts` | Token encryption, signed OAuth state, audit log |
| `src/lib/copy.ts` | Client-facing text (empty/expired/restricted states) |
| `supabase/` | Migrations, one-off apply files, test seed |
| `scripts/test-rls.mjs` | `npm run test:rls` tenant-isolation checks (in-memory Postgres) |
| `docs/requirements.md`, `docs/implementation-brief.md` | Early planning docs (written 20 Nov, before the build; partly outdated, e.g. per-client Google connect) |
