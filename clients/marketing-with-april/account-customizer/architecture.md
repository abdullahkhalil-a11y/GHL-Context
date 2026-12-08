# Architecture — Account Customizer & How-To Guide

_Last reviewed: 2026-12-08 against main (`285e7b6`)._

## Stack
- **Next.js 16** (App Router, `src/`, cacheComponents on), **yarn**, route handlers as the backend.
- UI: **shadcn/ui** (new-york), themed in `src/app/globals.css`. Forms: React Hook Form + zod. Data: React Query + axios (session token attached automatically).
- **Supabase** project `wvjqmjlnoapgjiukflzr`: tables `ghl_tokens`, `google_tokens`, `submissions`, `howto_progress`, `snapshot_loads` (category lock). RLS on, no policies, anon/authenticated grants revoked; server uses the service-role key only. Schema: `supabase/migrations/0001_init.sql`, `0002_category_lock.sql`.
- **Vercel**: https://april-customizer.vercel.app

## GHL Marketplace app
- Private app **"Account Customizer"**, id `6b1049c9dde1def33fadc25c`, on Abdullah's developer account.
- Agency-level OAuth install; April picks all/some sub-accounts. Non-selected sub-accounts get a "not enabled" message (GHL refuses the location token).
- **Custom Page** module → `{APP_URL}/customizer` in the sub-account left nav (iframe). GHL SSO payload decrypted with the Shared Secret at `/api/sso` → signed session.
- Redirect: `{APP_URL}/api/oauth/callback` (+ `http://localhost:3000/...` for dev).
- Scopes: `locations.readonly locations.write locations/customValues.readonly locations/customValues.write locations/customFields.readonly locations/customFields.write medias.readonly medias.write oauth.readonly oauth.write contacts.readonly contacts.write`
- Currently installed on **DEMO** + **Marketing with April**.

## How-To Guide
Agency Custom Menu Link "How-To Guide" (iframe) → `{APP_URL}/how-to?account_id={{location.id}}&email={{user.email}}&full_name={{user.name}}`. Progress saved per sub-account in `howto_progress`. DEMO only for now.

## Google Drive
- GCP project `april-customizer` on Abdullah's **personal Gmail** (his work Google, baam.com Workspace, blocks no-org projects). Consent screen External, in production, unverified.
- OAuth web client "April Customizer Web", redirect `{APP_URL}/api/google/callback`. One-time connect: `{APP_URL}/api/google/connect?token=ADMIN_TOKEN`.
- Test parent folder "April Clients (TEST)" = `DRIVE_PARENT_FOLDER_ID`. **Switch to April's Drive before launch** (re-run connect with her account, change folder id, add her as GCP Owner).
- `/privacy` page exists for the consent screen.

## Env vars (names only)
`APP_URL, SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, GHL_CLIENT_ID, GHL_CLIENT_SECRET, GHL_SSO_KEY, GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET, DRIVE_PARENT_FOLDER_ID, AGENCY_LOCATION_ID, ADMIN_TOKEN, NEXT_PUBLIC_BRAND_LOGO_URL, NEXT_PUBLIC_TRAINING_URL, NEXT_PUBLIC_SUPPORT_URL, NEXT_PUBLIC_WELCOME_VIDEO_URL, NEXT_PUBLIC_LOGO_HELP_URL, NEXT_PUBLIC_ONBOARDING_CALL_URL` (the last three: empty = hidden)

## Code map
| File | Purpose |
|---|---|
| `src/lib/fields.ts` | **The form as data**: sections, fields, `target` (`location` prop, `customValue` name, `logo`, `file`). Most form changes start here. |
| `src/lib/categories.ts` | Category → snapshot ID list (52) for "Load Your Materials". |
| `src/lib/customizer-schema.ts` | Per-section zod schema built from fields.ts. |
| `src/app/api/customizer/submit/route.ts` | Saves one section (5 steps, see `map.md`). |
| `src/app/api/customizer/state/route.ts` | Prefill: current sub-account values + saved answers. |
| `src/lib/ghl.ts` | OAuth tokens (agency + `/oauth/locationToken`), `call()`, get/updateLocation, custom values, uploadMedia. |
| `src/lib/agency-crm.ts` | Contact upsert in April's sub-account; creates the contact fields. |
| `src/lib/drive.ts` | Find/create client folder by exact name, putFile, writeDetailsDoc. |
| `src/lib/howto.ts` | How-To phases/steps (placeholders). |
| `src/lib/session.ts`, `api/sso` | SSO decrypt → session token. |
| `src/components/customizer/*` | `customizer-app.tsx`, `section-form.tsx`, `section-nav.tsx`, `field-control.tsx`. |
| `src/components/how-to/how-to-app.tsx` | Checklist UI. |
| `ghl/sidebar-order.html` | Agency Custom JS: Account Customizer first, How-To Guide second (replaces the old pin snippet). |
| `SETUP.md` | Setup steps. |
