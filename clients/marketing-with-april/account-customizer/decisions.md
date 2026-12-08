# Decisions & conventions — Account Customizer & How-To Guide

## Naming conventions
- Drive client folder = exact sub-account name. Doc inside = "Onboarding Details".
- Tags on April's contacts: lowercase words (`customizer onboarding`); help tags `needs-<thing>`.
- Custom values: human-readable Title Case names from `fields.ts` (e.g. `Business Logo URL`).

## Decisions log
_Newest at the top._

### 2026-12-08 · Roll out to All sub-accounts
- **Why:** new client accounts should get the Customizer and How-To Guide automatically, with no per-account setup. App installed on All sub-accounts and How-To menu link set to All (plus each SaaS plan, if April uses them).

### 2026-12-08 · Test on dedicated test sub-accounts
- **Why:** Saleh approved creating test sub-accounts (e.g. "Test" `RnHDyNb8rxURrNn8Zu6c`) so snapshot loads and category locks don't touch DEMO or real clients.

### 2026-12-08 · Onboarding calendar embedded, not just linked
- **Why:** Saleh asked for the MWA - Onboarding Calendar to show on the final screen. Embedded like GHL's own embed code (iframe + `form_embed.js` from the same white-label domain) with a new-tab link as fallback.

### 2026-12-07 · Snapshot load uses `override: false`
- **Why:** an existing client's own funnels, workflows and custom values must never be replaced by a niche snapshot. Conflicting assets are skipped.

### 2026-12-07 · Built-in sub-account fields first, custom values for the rest
- **Why:** Abdullah: map to GHL's default fields where they exist. Name, phone, website, address go to the Business Profile; Facebook, Instagram, LinkedIn, YouTube also go to the sub-account's built-in social links (merged with existing). Everything else is a custom value. Business Email is written to both, since email isn't in the documented PUT schema.

### 2026-12-07 · Every change merged to main and pushed
- **Why:** Abdullah wants each finished change on a feature branch, then merged into `main` and pushed (Vercel deploys main). No long-lived branches.

### 2026-12-07 · Categories matched by snapshot ID, labels kept plain
- **Why:** renaming a snapshot in GHL won't break the mapping. Client-facing labels say nothing about "snapshot" or vendors. Overlaps: Coaching → "Simple Site: Coach"; Real Estate → Allie Bloyd version. "Not listed" loads nothing and is followed up on the call.

### 2026-12-07 · Final-submit email via tag + workflow, not Conversations API
- **Why:** avoids adding the conversations scope, which would force April to reinstall. App adds tag `customizer-submitted`; Saleh's workflow sends the email.

### 2026-12-04 · Category field loads a snapshot once, then locks
- **Why:** April wants clients to get their niche materials automatically; snapshot load is permanent, she accepted that.

### 2026-12-04 · Sub-account branding stays "Virtual Marketing Machine"
- **Why:** only a few clients get custom branding, done manually. Out of scope.

### 2026-12-03 · One contact per client in April's sub-account
- **Why:** April tracks clients there. Match by business email, else phone, so updates don't duplicate.

### 2026-12-02 · Build in April's own agency, not Agent CRM
- **Why:** she has her own agency (app.marketingwithapril.com). Agent CRM's version is a funnel page + paid "GHL Customizer" JS; we replace it with our own Marketplace app.
- **Alternatives rejected:** GHL survey + workflows only (can't update location profile/logo or Drive reliably).

### 2026-12-02 · Stack: Next.js 16 + Supabase + Vercel, private Marketplace app
- **Why:** Abdullah's stack; agency-level install covers many sub-accounts with one app; custom page gives SSO (knows the location) without the client logging in.

### 2026-12-02 · Drive on Abdullah's personal Gmail first, April's at the end
- **Why:** his work Google (baam.com Workspace) blocks no-org Cloud projects. Saleh's plan: build/test on personal, switch at launch.

### 2026-12-02 · Steps 4–5 (Drive, agency contact) are non-blocking
- **Why:** the client's save into their own sub-account must never fail because of Drive or April's CRM.
