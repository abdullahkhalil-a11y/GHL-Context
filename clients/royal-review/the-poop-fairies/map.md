# The Poop Fairies: map

## Site
- Demo: https://demo-265b37.ingress-florina.ewp.live/ (wp-admin at /wp-admin/, user `thehelpdeskteam`). EasyWP site created by the client (by 2026-11-27). Real domain not connected yet (?).
- Theme: HomeFlow Base 1.1.8 (master copy of the theme lives here). Palette pink #C2185B / green #2E8B57 (global styles id 403).
- Pages: standard HomeFlow set + city pages, plus "Home – Version 2" (/home-version-2/, id 508) and private test page /sg-form-test/.
- Plugins: Fluent Forms (free), HomeFlow Lead Sender 1.0.2, Rank Math, Sweep&Go Core 2.2.0, Sweep&Go Client Onboarding 1.7.8 (updated 2026-12-08).
- Map: pin on her Google listing (36.8052047,-119.7710943) on Home, Service Areas, Get a Quote, Contact; city pages keep city maps.

## Lead flow 1: Sweep & Go zip form (Case A)
1. `[sng-service-area-checker]` zip box in the Version 2 hero (and /sg-form-test/).
2. In-area zip → `/sng/the-poop-fairies-llc-ftf8c-client-onboarding/?zip_code=…` (pricing → details → card steps). Out of area → `/sng/the-poop-fairies-llc-ftf8c-out-of-area/`.
3. Sign-up lands in her live Sweep & Go account (location connected by the client on 2026-12-03 via our developer account).
4. GHL side: unknown whether S&G snapshot workflows push it into her sub-account (?).

## Lead flow 2: basic quote form (Case B, on the original Home / Get a Quote)
1. Fluent Forms form ID 1 (name, email, phone, number of dogs, frequency, zip).
2. HomeFlow Lead Sender → webhook URL in Settings > HomeFlow Leads. Was pointed at the HomeFlow "New Website/Webhook Lead Created" workflow for the 30 Nov test; whether it still points there, or should point to her own sub-account, is unknown (?).
3. Tag `new lead (via homeflow)` → "Initiate AI Lead Conversion" (see homeflow-suite/map.md).

## Pipelines / tags / fields
- None of her own discussed (?).

## Integrations
- Sweep & Go plugins, licences active (one per domain, $0 from the App Store).
- Custom CSS in site styles restyles the S&G onboarding and out-of-area pages pink/green (2026-12-03).

## Gotchas
- **Never submit a test form**: the S&G form is wired to her live account.
- When her real domain goes live, the S&G licence/connection must be switched to it (licences are per domain).
- Two home pages exist (original + Version 2); she hasn't picked one (?).
- Photos are small (~18 images ≤720px, banners cropped from phone photos); originals requested 3 Dec, not received (?).
- The Client Onboarding update on 2026-12-08 was done in response to a Puppers request and was probably not what the client meant. Harmless, but don't report it as the fix.
- Test entries "Webhook Test" in Fluent Forms > Entries may still exist (?).
- The theme export from this site carries her colours and header/footer details.
