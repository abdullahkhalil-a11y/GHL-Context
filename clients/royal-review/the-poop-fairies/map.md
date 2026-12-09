# The Poop Fairies: map

## Site
- Demo: https://demo-265b37.ingress-florina.ewp.live/ (wp-admin at /wp-admin/, user `thehelpdeskteam`). EasyWP site created by the client (by 2026-11-27). Real domain: thepoopfairies.com, not connected yet (see Domain below).
- Theme: HomeFlow Base 1.1.8 (master copy of the theme lives here). Palette pink #C2185B / green #2E8B57 (global styles id 403).
- Pages: standard HomeFlow set + city pages. **Front page = id 508** (was "Home – Version 2", retitled "Home" on 2026-12-09; zip-form hero). Old Home id 101 retitled "Home (original, not used)", set private; /home/ redirects to the front page. Private test page /sg-form-test/.
- Plugins: Fluent Forms (free), HomeFlow Lead Sender 1.0.2, Rank Math, Sweep&Go Core 2.2.0, Sweep&Go Client Onboarding 1.7.8 (updated 2026-12-08).
- Map: pin on her Google listing (36.8052047,-119.7710943) on Home, Service Areas, Get a Quote, Contact; city pages keep city maps.

## Lead flow 1: Sweep & Go zip form (Case A)
1. `[sng-service-area-checker]` zip box in the Home hero (page 508) and /sg-form-test/.
2. In-area zip → `/sng/the-poop-fairies-llc-ftf8c-client-onboarding/?zip_code=…` (pricing → details → card steps). Out of area → `/sng/the-poop-fairies-llc-ftf8c-out-of-area/`.
3. Sign-up lands in her live Sweep & Go account (location connected by the client on 2026-12-03 via our developer account).
4. GHL side: unknown whether S&G snapshot workflows push it into her sub-account (?).

## Lead flow 2: basic quote form (Case B, on Get a Quote; the old Home is now private)
1. Fluent Forms form ID 1 (name, email, phone, number of dogs, frequency, zip).
2. HomeFlow Lead Sender → webhook URL in Settings > HomeFlow Leads. Was pointed at the HomeFlow "New Website/Webhook Lead Created" workflow for the 30 Nov test; whether it still points there, or should point to her own sub-account, is unknown (?).
3. Tag `new lead (via homeflow)` → "Initiate AI Lead Conversion" (see homeflow-suite/map.md).

## Domain (checked 2026-12-09)
- thepoopfairies.com uses Google Domains nameservers (ns-cloud-a*.googledomains.com), so it's most likely managed by Squarespace Domains now (?). Current @ A record 199.34.228.177 = her old site. www CNAME → thepoopfairies.com already in place. MX = Google Workspace + Mailgun: never touch.
- EasyWP target (from the client's "Domain on another provider" screenshot, Step 2/3): ALIAS/ANAME @ → ingress-florina.easywp.com; CNAME www → thepoopfairies.com. Fallback where ALIAS isn't supported (GoDaddy etc.): two A records on @ → 63.250.43.136 and 63.250.43.137 (EasyWP guide).
- After DNS: EasyWP Step 3/3, SSL, move the S&G licence/connection to the new domain.
- Message for Jennifer: project file client-sites/poop-fairies-dns-message.md (drafted 2026-12-09).

## Pipelines / tags / fields
- None of her own discussed (?).

## Integrations
- Sweep & Go plugins, licences active (one per domain, $0 from the App Store).
- Custom CSS in site styles restyles the S&G onboarding and out-of-area pages pink/green (2026-12-03).

## Gotchas
- **Never submit a test form**: the S&G form is wired to her live account.
- When her real domain goes live, the S&G licence/connection must be switched to it (licences are per domain).
- **SSL risk:** EasyWP help says free Let's Encrypt SSL only works for domains on Namecheap or Namecheap FreeDNS. Check the EasyWP SSL tab before she switches DNS (?).
- wp-admin notice "Client Onboarding needs the main Sweep&Go plugin" is a false alarm: Core 2.2.0 is active and the form renders.
- Photos are small (~18 images ≤720px, banners cropped from phone photos); originals requested 3 Dec, not received (?).
- The Client Onboarding update on 2026-12-08 was done in response to a Puppers request and was probably not what the client meant. Harmless, but don't report it as the fix.
- Test entries "Webhook Test" in Fluent Forms > Entries may still exist (?).
- The theme export from this site carries her colours and header/footer details.
