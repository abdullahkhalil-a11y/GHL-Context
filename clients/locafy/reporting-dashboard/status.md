# Status — Locafy Reporting Dashboard

_Last updated: 2026-12-09 (main at `e3bd024`, pushed). Items marked (?) could not be confirmed from the records; check `../OPEN-QUESTIONS.md`._

## Next steps (in order)
1. [ ] Confirm the 8 Dec changes are live: run `supabase/apply-20261208-staff.sql` (?), check Vercel redeployed `e3bd024`, and all env vars are set on Vercel (?).
2. [ ] Configure the **Custom Page** ("Reports") in the Marketplace app → `https://locafy-bice.vercel.app/embed`, reinstall if needed, and test it inside the Locafy sub-account as an agency admin and as a sub-account user (?).
3. [ ] Get the **Google Ads OAuth client** (second Cloud project) into `.env.local` + Vercel (?).
4. [ ] Locafy staff do the one-time **Connect Google** and **Connect Google Ads** sign-ins with reporting@locafy.com in `/admin`, then map each sub-account to its GBP / GA4 / Search Console / Ads assets.
5. [ ] First real Google sync; check numbers against Google's own UIs (GBP, GA4, Search Console, Ads). Fix metric mappings per the pre-work calculation guardrails (no summing percentages).
6. [ ] Custom SMTP sender for Supabase Auth (e.g. Resend) and branded email text ("Sign in to your Locafy reports").
7. [ ] Branding: real Locafy logo/app icons from the client; final look check against sales.locafy.com.
8. [ ] Launch: `dashboard.locafy.com` DNS → Vercel, add it to Supabase redirect URLs, Marketplace redirect/Custom Page URLs, `NEXT_PUBLIC_SITE_URL`; QA with two real sub-accounts (each sees only its own data; signed-out sees nothing; mobile; all filters).
9. [ ] Install the app on the remaining client sub-accounts.
10. [ ] Mobile: PWA, then Capacitor iOS/Android (needs Apple/Google developer accounts) — confirm still wanted (?).
11. [ ] Update the app repo's README/docs (they still say "build not started").

## Blocked / waiting on client
- [ ] Google Ads OAuth client ID/secret (?) — via 1Password.
- [ ] reporting@locafy.com sign-ins + asset mapping — Locafy staff.
- [ ] Logo files; list of staff who manage the dashboard.
- [ ] DNS for dashboard.locafy.com.
- [ ] Full spec (copy ends at 5.3 "Password reco…").
- [ ] Hosting ownership decision (GitHub/Vercel/Supabase transfer).

## Done
- [x] 2026-12-08 — Google Ads sign-in handled on the shared `/api/google/callback` (Locafy registered only that path on both OAuth clients).
- [x] 2026-12-08 — Staff can view any client's dashboard (read-only), sub-account switcher, "View dashboard" links in `/admin`; 51 isolation checks pass.
- [x] 2026-12-08 — Custom Page SSO: `/embed` opens the dashboard inside the CRM with automatic sign-in (GHL Shared Secret), iframe-safe cookies.
- [x] 2026-12-04 — Supabase Site URL + redirect URLs fixed (magic links no longer land on localhost); sign-in form explains the email rate limit.
- [x] 2026-12-04 — Agency id stored in DB on first install; staff in DB (`staff_members`); access derived from HighLevel users (install + nightly); `service+locafy@thehelpdeskteam.com` made staff.
- [x] 2026-12-04 — Google reworked to one agency connection (reporting@locafy.com) + separate Ads connection + per-sub-account asset mapping in `/admin`; client Connect buttons removed. GBP and Ads sync adapters built (not yet run on real data).
- [x] 2026-12-04 — `/admin` staff page: clients, connection status, grant/remove access by email.
- [x] 2026-12-04 — Marketplace app configured (draft): redirect URIs, read-only scopes + `users.readonly` + `oauth.*`; agency-wide install handled; Locafy sub-account installed; first 180-day leads sync: 887 contacts, 563 opportunities.
- [x] 2026-12-04 — Deployed to Vercel (locafy-bice.vercel.app); Supabase tables created and seeded with Test Client A/B; isolation verified by signing in as both.
- [x] 2026-12-04 — Google OAuth client (main), Ads developer token and MCC id received from client and stored in `.env.local`.
- [x] 2026-12-03 — Browser check with sample data, layout fixes.
- [x] 2026-12-02/03 — Foundation: schema + RLS (26 checks), sign-in, dashboard pages, date ranges, honest empty states, preview mode.
- [x] 2026-12-01 — Client created the main OAuth client, Business Profile API approved, consent screen External + In production.
- [x] 2026-11-25 — Client proposed (and we accepted) pulling all Google data through reporting@locafy.com + the Locafy MCC.
- [x] 2026-11-20 — Next.js scaffold; access request sent to client (17 Nov).
- [x] 2026-11-17 — Scope Version 1 approved by client.
