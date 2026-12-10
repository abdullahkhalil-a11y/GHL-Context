# System map — Locafy Reporting Dashboard

_Last reviewed: 2026-12-09_

## The big picture
```
                Locafy CRM (sales.locafy.com, GHL)                Google (via reporting@locafy.com + Locafy MCC)
                 │ private Marketplace app (read-only)              │ one agency OAuth connection (+ separate Ads client)
                 ▼                                                  ▼
        Vercel: Next.js app ── daily cron 06:00 UTC ── sync adapters ──► Supabase (reporting_metrics, RLS)
                 ▲
  Clients open it at dashboard.locafy.com (test: locafy-bice.vercel.app)
  or from "Reports" inside their sub-account (Custom Page → /embed, auto sign-in)
```

## Flow: Locafy installs the app (once, and again after scope changes)
```
Abdullah/Locafy admin opens the install link (HighLevel v2 location chooser)
  → picks sub-accounts → /api/crm/callback
  → agency token received → first install stores agency company id (ghl_agency); other agencies refused
  → for each chosen sub-account: mint location token, save encrypted (ghl_connections), create org + ghl_location
  → read that sub-account's users (users.readonly) → create logins + memberships
       agency admins → staff_members (staff)
  → backfill leads history
```

## Flow: who can see what
```
HighLevel users of sub-account X  ──(install + nightly sync)──► members of org X (viewer/admin)
Removed in HighLevel             ──(nightly sync)────────────► access removed
Locafy agency admins             ──────────────────────────────► staff: /admin + read-only view of every client
Staff can also add/remove people by email in /admin (invite email if no login yet)
Every query → RLS is_org_member() → only that org's rows. Location id in a URL proves nothing.
```
Sign-in: `/login` with the same email as in the CRM, "Email me a link" (or password for test/staff logins). GHL passwords can't be reused. Inside the CRM, the Custom Page signs them in automatically.

## Flow: Google data
```
Staff (in /admin) → Connect Google  (reporting@locafy.com, main OAuth client)  → google_accounts
                  → Connect Google Ads (reporting@locafy.com, Ads OAuth client) → google_accounts
Staff map each sub-account → GBP location · GA4 property · Search Console site · Ads customer id (google_properties)
Daily cron → adapters pull per mapped asset → reporting_metrics (upsert, no duplicates on reconnect)
Clients never connect anything; their Integrations page only shows status + the matched asset.
```

## Flow: CRM leads
```
Daily cron (or /api/cron/sync?location=&days=) → ghl-leads adapter with the location token
  → new contacts by day and by source; new opportunities by day and pipeline stage → reporting_metrics
```

## Dashboard sections
| Section | Source | Main metrics (pre-work p.5–6) |
|---|---|---|
| Overview | all | summary cards, period-over-period change |
| Business Profile | GBP Performance API | impressions (Search/Maps), website clicks, calls, direction requests; reviews/business info separately |
| Website and search | GA4 Data API, Search Console | users, sessions, engagement, top pages, sources; clicks, impressions, CTR, position, queries, pages, devices, countries |
| Advertising | Google Ads API | spend, impressions, clicks, CTR, CPC, conversions, value, campaigns |
| CRM leads | GHL contacts + opportunities | new contacts (by source), new opportunities (by stage) |
| Integrations | — | per-source status; admins see connect links only where relevant |
Date controls: Last 7 / 30 / 90 days + custom range, with previous-period comparison.

## Key custom fields / values / tags
None. The app writes nothing to any sub-account.

## Integrations & outside systems
GHL API v2 (Marketplace OAuth, read-only), Google Business Profile / GA4 Data / Search Console / Google Ads APIs, Supabase (DB + Auth; built-in email sender, ~2 emails/hour), Vercel (hosting + cron), GitHub.

## Gotchas
- **Supabase built-in email** allows only ~2 sign-in emails per hour: magic links fail silently in testing. Use the password tab, and set up custom SMTP before launch.
- Magic-link "otp_expired" usually means the link was already used (second request cancels the first, or a mail scanner opened it).
- Supabase Site URL is `https://locafy-bice.vercel.app`; redirect URLs allow `https://locafy-bice.vercel.app/**` and `http://localhost:3000/**`. Add `https://dashboard.locafy.com/**` at launch.
- The install link's `redirect_uri` decides where you land (localhost vs Vercel).
- HighLevel installs new apps agency-wide; code must handle the agency token (fixed 4 Dec).
- Redirect paths can't contain "ghl"/"highlevel" (Marketplace rejects them).
- Business Profile and Ads adapters have **not yet run against real data**.
- Ads developer token may be test-only until it has Basic access.
- `docs/requirements.md` / `implementation-brief.md` in the app repo predate the build and still describe per-client Google connect and "build not started". This pack is newer.
- Don't use the original "Locafy Insights" AI Studio project (fake data).
