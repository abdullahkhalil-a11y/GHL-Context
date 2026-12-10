# Locafy (agency)

_Shared by every sub-account in this folder. Sub-account `AGENTS.md` files win if they conflict._

## Who they are
Locafy is a local-marketing agency (websites, Google Business Profile, SEO, Google Ads for local businesses such as dentists and plumbers). It resells GoHighLevel white-labelled at **sales.locafy.com**. Each of Locafy's client businesses has its own sub-account there. Our work (VA-3705) is a custom, read-only **client reporting dashboard** at `dashboard.locafy.com`: see `reporting-dashboard/`.

## Contacts and channels
| Who | Role | Channel |
|---|---|---|
| Locafy (client, name not recorded) (?) | Agency owner/operator; approved Scope v1 on 17 Nov 2026; handles Google Cloud, OAuth clients and DNS themselves | SmartyPM VA-3705 |
| Muhammad Umer Ramzan | Our PM; wrote the pre-work and Scope v1 | SmartyPM |
| Hussain Ahmed, Qairman Khan | Our team, tagged for the scope call | SmartyPM |
| Viktor ("Hermes") | AI agent on our side that works inside sub-accounts; built the AI Studio mockup | SmartyPM |
| Abdullah Khalil | Developer (us). Owns the GHL Marketplace dev app, Supabase, Vercel and GitHub for this build | — |

## Account facts
- White-label CRM: **sales.locafy.com**. Agency-level access is available to Abdullah (agency login `service+locafy@thehelpdeskteam.com`, which is also dashboard staff).
- **"Locafy" sub-account** = Locafy's own location, `t50ZT37VNqJNCUNN5sNX`. Used as the first real CRM install for the dashboard (887 contacts / 563 opportunities in the first 180-day sync, 4 Dec 2026).
- **Google:** Locafy runs all client Google access through **one Google account, `reporting@locafy.com`**. That account is added as a manager/user on each client's Business Profile, GA4 property and Search Console site when Locafy onboards the client. All client **Google Ads** accounts sit under the **Locafy MCC** (manager account).
- **Google Cloud:** Locafy owns it. **Abdullah has no access to the Cloud project.** Any redirect URI, API or consent-screen change must be requested from the client in the ticket.
  - Main OAuth client (Web): Business Profile, GA4, Search Console. Business Profile API **approved**; Analytics Admin, Analytics Data, Search Console and Business Profile APIs enabled. Consent screen **External, In production**.
  - A **separate** Cloud project holds the Google Ads developer token, so Ads uses a **second OAuth client** from that project. Values (client IDs, secrets, dev token, MCC id) were shared via 1Password and live only in `.env.local` / Vercel.
  - Locafy registered only `/api/google/callback` on both OAuth clients (the code routes Ads through it).
- Credentials arrive via **1Password links** to Abdullah's work email, never in chat.

## Snapshots / templates
None relevant to this build.

## Standard builds
- **Locafy Reporting Dashboard** (custom app + private Marketplace app): `reporting-dashboard/`. Code: `C:\Users\Abdullah\Desktop\VA-3705-locafy-reporting-dashboard` (remote `github.com/abdullahkhalil-a11y/Locafy`).

## Branding
Match **sales.locafy.com**. Palette in use (from the in-account AI Studio mockup): background `#f2f7fa`, navy headings `#1d2a63`, blue controls `#155eef`, white cards, system sans. Real logo files not received yet.

## Naming conventions
- Client-facing product name: "Locafy Reporting" / menu item "Reports".
- Redirect paths must not contain platform names ("ghl", "highlevel"): the Marketplace rejects them, so CRM routes live under `/api/crm/…`.

## Never do / don't touch
- **Never edit anything in a client sub-account.** The dashboard is reporting-only; GHL scopes stay read-only (plus the `oauth.*` scopes needed to mint location tokens).
- Don't publish or reuse the **original "Locafy Insights" AI Studio project** (`1794430587867891379`): it shows a fake dental client, invented numbers and "Synced Live". The copy (`1794831983349536659`) is a styling reference only.
- Don't submit or publish the Marketplace app, or change Locafy's Google setup, without Abdullah's OK.
- Never put secrets in this repo, in chat, or in client messages.
