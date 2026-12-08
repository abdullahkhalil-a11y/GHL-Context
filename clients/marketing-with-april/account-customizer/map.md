# System map — Account Customizer

_Last reviewed: 2026-12-08_

## Flow: client fills the Account Customizer
```
Client opens "Account Customizer" (sidebar top, Marketplace custom page)
  → /api/sso decrypts GHL SSO → session for that location
  → /api/customizer/state prefills from the sub-account + saved answers
  → client saves a section → /api/customizer/submit:
      1. PUT /locations/:id (agency token): business name, address, etc. (+ logoUrl, unverified)
      2. Upsert sub-account Custom Values (location token), created if missing
      3. Log to Supabase `submissions`
      4. Google Drive: folder under DRIVE_PARENT_FOLDER_ID named EXACTLY like the sub-account
           found → update, missing → create, duplicate names → error (nothing written)
           writes logo/images + "Onboarding Details" Google Doc with every answer
      5. April's sub-account (ACd7WR6pKb9ZBRCCRp0Q): upsert ONE contact per client
           match by business email, else phone; tag `customizer onboarding`
   Steps 4–5 failing = warning only; the save still succeeds.
```

## Flow: How-To Guide
```
Menu link "How-To Guide" → /how-to?account_id={{location.id}}&email=...&full_name=...
  → checklist with videos; progress stored per sub-account (Supabase howto_progress)
```

## Current form sections (fields.ts)
Wizard: Business Info, Personal Info, Branding, Social Media, Testimonials, About & Experience, Load Your Materials (category combobox → snapshot load once, then locked), then a final screen with the onboarding call booking (R-004: embed the MWA - Onboarding Calendar widget).

## Key tags (April's sub-account)
| Tag | Meaning | Added by |
|---|---|---|
| `customizer onboarding` | Contact is a client onboarding record | App, step 5 |
| `needs-website`, `needs-logo`, `needs-branding`, `needs-social` | Client ticked "I need help" (removed when unticked) | App |
| `interest-*` | Client interests | App |
| `customizer-submitted` | Final step saved → Saleh's workflow emails the team | App |

## Key contact fields (April's sub-account, created by the app)
Client Sub-Account ID, Client Sub-Account Name, Onboarding Progress, Onboarding Sections Saved, Client Drive Folder, Onboarding Last Updated.

## Key custom values (client sub-accounts)
Every form answer that isn't a location property becomes a Custom Value (Saleh wants all of them reusable, incl. testimonials, social, branding). Logo fallback: `Business Logo URL`.

## Integrations
GHL API v2 (Marketplace OAuth), Google Drive API (OAuth, one connected account), Supabase, Vercel.

## Gotchas
- `logoUrl` on PUT /locations isn't in GHL's published schema; the form warns if it doesn't stick.
- Chrome blocks localhost iframes in GHL; test via Vercel.
- Scope changes → April must reinstall the app (include "Marketing with April" sub-account).
- Drive is still on the TEST folder in Abdullah's personal Gmail.
- Duplicate "Account Customizer" custom menu link on DEMO (old; remove).
- Test contact "DEMO" (id `nEq8qCHJy743xHCPJ1tO`) exists in April's sub-account from the 3 Dec test.
