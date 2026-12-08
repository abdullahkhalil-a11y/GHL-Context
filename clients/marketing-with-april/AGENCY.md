# Marketing with April (agency)

_Shared by every sub-account in this folder. Sub-account `AGENTS.md` files win if they conflict._

## Who they are
GoHighLevel agency owned by **April C. Barnard**, white-labelled at **app.marketingwithapril.com**. She resells GHL to small-business clients (default sub-account branding "Virtual Marketing Machine"). Our work (VA-3969) is a custom onboarding system for her clients: the **Account Customizer** app and the **How-To Guide**, rebuilt from what Agent CRM offers, inside her own agency.

## Contacts and channels
| Who | Role | Channel |
|---|---|---|
| April C. Barnard | Agency owner, our client. Approved the DEMO build on the 4 Dec 2026 call | SmartyPM VA-3969, calls |
| Muhammad Saleh (HLPT) | April's VA / PM. Gives feedback, runs final live QA, builds GHL workflows on her side | SmartyPM, calls |
| Abdullah Khalil | Developer (us). Owns the Marketplace dev account, Supabase, Vercel, Google Cloud test project | — |

## Account facts
- Agency uses **HL Pro Tools** (incl. Theme Builder; the button is hidden for Abdullah's login) and a Guide Tour script in Settings > Company > Custom JS.
- Our Custom JS snippet is added **after** those scripts: it pins the Account Customizer menu item to the top of the sub-account sidebar (source: `april-customizer/ghl/sidebar-account-customizer-top.html`).
- Agency Custom Menu Links: "How-To Guide" (iframe → our app `/how-to`, DEMO only for now) and an old duplicate "Account Customizer" link on DEMO (to remove before launch).
- **"Marketing with April"** sub-account = April's own business, location `ACd7WR6pKb9ZBRCCRp0Q`. Every client's onboarding lands there as one contact (tag `customizer onboarding`). It already has forms "MWA Client Onboarding" and "Client Onboarding Form" (possible overlap, ?).
- **DEMO** sub-account = test bed for everything before rollout. Location ID (?).
- Onboarding call calendar (**MWA - Onboarding Calendar**, current per Saleh 8 Dec): https://link.marketingwithapril.com/widget/bookings/book-an-onboarding-call-c72144c3-6f64-4d3c-93e7-fabb0ca271b2-d4d774cc-ea7e-48bd-ae7f-33ef9885d906
  - Older link from the 4 Dec handoff (superseded): https://link.marketingwithapril.com/widget/bookings/book-an-onboarding-call-95642ba2-c620-40a1-a0f6-adc85c47b147-eb9a92b7-04db-4962-bf75-252f9c38c6cc-b23704d5-fb95-44d0-9cc6-f5ef1cae3605

## Snapshots / templates
Category → snapshot list (from Saleh) used by the Customizer's "Load your materials" step:

| Category | Snapshot name |
|---|---|
| Credit Repair | Snapshot - Niche: Credit Repair |
| Salon / Spa | Salon/Spa Snapshot - ALLIE BLOYD MEDIA |
| Mortgage | Mortgage Snapshot - ALLIE BLOYD MEDIA |
| Real Estate | Real Estate Snapshot - ALLIE BLOYD MEDIA |
| Coaching | Coaching Snapshot - ALLIE BLOYD MEDIA |
| Restaurant | Restaurant Snapshot - ALLIE BLOYD MEDIA |
| Retail | Retail Snapshot - Brick & Mortor - ALLIE BLOYD MEDIA |
| Small Business | Small Business - Complete SaaS Snapshot - ALLIE BLOYD MEDIA |
| Agency | AGENCY SNAPSHOT - ALLIE BLOYD MEDIA |
| Ecommerce | ALLIE BLOYD MEDIA - Ecommerce |

April said "green check" snapshots (office cleaning, moving, roofing…) are usable unless they duplicate an Allie Bloyd category; not recruitment, LinkedIn, gated content. **Now mapped in code:** `april-customizer/src/lib/categories.ts` has 52 categories (these 10 + April's ticked snapshots) by snapshot ID; that file is the source of truth. Coaching now uses "Simple Site: Coach".

## Standard builds
- **Account Customizer** (custom Marketplace app) + **How-To Guide**: see `account-customizer/`. Code: `C:\Users\Abdullah\Desktop\april-customizer`.

## Branding
Red `#BE1D00`, black, white. **No emojis** in any UI (Saleh's request).

## Naming conventions
- Client Google Drive folder = **exact sub-account name** (April's rule).
- Tags on April's contacts: lowercase, e.g. `customizer onboarding`; planned help tags `needs-website`, `needs-social`, etc.

## Never do / don't touch
- Don't change anything in April's agency (menu links, Custom JS, app installs, snapshots) without asking Abdullah first.
- Don't touch sub-account logo / layout branding: stays "Virtual Marketing Machine" by default; custom branding is done manually for a few clients.
- Adding app scopes means April must **reinstall** the app; plan scope changes together.
