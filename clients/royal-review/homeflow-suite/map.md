# HomeFlow Suite: map

## What's in the sub-account (checked 24 Nov 2026)
- Funnels: SEO, AI Agent, Assistant Onboarding, Website & Ads Management, plus a waitlist form. Domain homeflowsuite.com.
- Sites > Websites: empty. WordPress: not activated. No Sweep & Go app, no Zapier or webhook app installed.

## Lead flow: website quote form → GHL (Case B, non-S&G clients)
1. **Entry:** Fluent Forms quote form (form ID 1 on the PF demo) on Get a Quote / Contact of a client site. Fields: name, email, phone (text), number of dogs, frequency, zip.
2. **Sender:** our plugin **HomeFlow Lead Sender** 1.0.2 (WP Settings > HomeFlow Leads; paste webhook URL; shows last response, "HTTP 200" = received). Payload keys sent: `cell_phone_number`, `number_of_dogs`, `clean_up_frequency`, `postal_code`, plus name and email (exact keys ?).
3. **Workflow:** **"HomeFlow: New Website/Webhook Lead Created"**, trigger Inbound Webhook → Create Contact → skip if already in follow-up → reset old quote/follow-up fields and tags → add tag → start workflow **"Initiate AI Lead Conversion"**. Sends no staff notifications itself.
4. **Tag:** `new lead (via homeflow)` (shown as "New lead (via homeflow)" in the workflow).
5. **Pipeline / stages / calendars:** none mentioned (?).
- Where it lives: found in **HomeFlow Assistant (Development)** (XzzLQ42sqJR43o30CP34) on 25 Nov, but the 30 Nov test contact was found under **HomeFlow Suite > Contacts** (?). See Gotchas.
- Number of dogs and frequency reach GHL, but which contact fields store them is unknown (?).

## Lead flow: Sweep & Go clients (Case A)
- Zip form on the site (S&G Core + Client Onboarding plugins) → sign-up goes straight into the scooper's own Sweep & Go account. Nothing passes through this sub-account. (Whether S&G snapshot workflows then sync it into the scooper's GHL sub-account is unknown ?)

## Custom fields / values
- Online-quote fields exist agency-wide (line items, total cost, "Send Web Quote" trigger, price per number of dogs); exact names not recorded (?).

## Integrations
- GHL Inbound Webhook (premium trigger, billed per run).
- Sweep & Go: developer account support@homeflowsuite.com (openapi.sweepandgo.com); App Store (appstore.scoopandgo.com) for the $0 plugin licences, one licence per domain, paid with a $0 gift card the client supplied.
- No Zapier.

## Custom app
- Not a custom app. The related deliverables are the playbook (https://claude.ai/artifact/6tgPkd4Hv8qTPtAvLWxEP6), the AI prompt and HomeFlow-Website-Kit.zip.

## Gotchas
- **Which sub-account owns the website-lead workflow** is unclear (HomeFlow Assistant (Development) vs HomeFlow Suite) (?).
- The workflow reads the phone only from `cell_phone_number`; `phone`/`phone_number` are ignored.
- Every test lead triggers "Initiate AI Lead Conversion" and a billed Inbound Webhook run.
- Test contact **"Webhook Test"** (webhook.test@example.com) created 30 Nov; cleanup was asked of Abdullah, not confirmed (?).
- Free WP Webhooks plugin fails on EasyWP (save link adds `:81` port). Don't use it.
- Fluent Forms free has no Phone field and no webhooks; that's why the Lead Sender exists.
- Scooping R Us booking form = Fluent Forms Pro + ~980-line custom snippet (Fluent Snippets, Settings > "SRU Booking" holds that client's S&G API key and locations) + GHL webhook. Copy needs each client's own S&G key, locations and webhook.
