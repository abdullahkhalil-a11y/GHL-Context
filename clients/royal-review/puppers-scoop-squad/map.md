# Puppers Scoop Squad: map

## Sites
- **New demo (ours):** https://puppers-scoop-squad-1-265b37.ingress-bonde.ewp.live/ (wp-admin user `thehelpdeskteam`, login shared 2026-12-02). Theme copied from the PF demo (stylesheet `homeflow-theme-P2RVHLy7GMgMo3hf`); navy/blue/gold palette (global styles id 12).
- **Current live site:** https://puppersscoopsquad.com, a temporary WordPress site (custom theme) the agency owner made after their old provider shut the old site down. Branding source. We have no login.
- Pages: Home (with FAQ), About, Services + Weekly Scooping, One-Time Cleanups, Deodorizing, Dog Parks & Shared Areas, Service Areas + Southport (/service-areas/southport/, id 60), Get a Quote, Contact, Blog + 1 post, Privacy, Terms.
- Plugins: Fluent Forms (free, no form placed yet), Rank Math (meta set on all 17 pages, Privacy/Terms noindex, 9 Dec), WPCode, WordPress Importer, Sweep&Go Core 2.2.0 + Client Onboarding 1.7.8 (connected 9 Dec, S&G org 5309, slug puppers-scoop-squad-shh7j). No Lead Sender.

## Lead flow (current)
1. "Get a Quote" buttons → their hosted Sweep & Go register page (client.sweepandgo.com/…/register (?)).
2. Google Ads conversion fires on click of those /register links.
3. Sign-up lands in their Sweep & Go account. GHL side unknown (?).

## Lead flow (target, per VA-4035 done criteria)
- S&G Core + Client Onboarding on the demo, location connected via our developer account, zip form on Get a Quote and Home. Fallback if they opt out of S&G: Royal Review native form or Gravity form (per transcript) / our basic Fluent form.

## Tracking
- Google Ads tag `AW-18417015251` site-wide via WPCode (header). Conversion event send_to `AW-18417015251/pUZWCMvWysQdENOz9c1E` ("Submit lead form") on clicks to S&G /register (no thank-you page exists).

## Integrations
- Sweep & Go: on 2026-12-08 the client added support@homeflowsuite.com as Staff (Developer) in (presumably) Puppers' S&G account (?). Licences for the demo domain not bought yet.

## Gotchas
- Three different WordPress sites are in play (PF demo, Puppers demo, puppersscoopsquad.com); check which one a request means.
- The 8 Dec "update the S&G plugins" email: the Puppers demo has none and we can't see the live site; the likely real ask is to install them here (?).
- Once the S&G form is connected, never submit test forms.
- The conversion counts clicks to sign-up, not completed sign-ups.
- Rank Math meta isn't exposed over REST; set it in the editor.
- About hero crops faces on wide screens; Deodorizing and Dog Parks share one photo.
- The task transcript assumed a Royal Review-native build and domain purchase "through GHL"; the actual build is WordPress on EasyWP. Domain route still open (?).
