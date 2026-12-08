# Royal Review (agency)

GoHighLevel agency, white-labelled at app.royalreview.io. Our client is the agency owner, who runs **HomeFlow**: products for pooper-scooper businesses. The new product we work on is **HomeFlow websites**: one WordPress site per scooper business, same page structure, branding changes per client.

## Contacts and channels
| Who | Role | Channel |
|---|---|---|
| Brent Winterton (confirmed 9 Dec: "this is Brent" in VA-4035) | Agency/HomeFlow owner, our client. Posts in VA-3857 | SmartyPM VA-3857 |
| Stephen, Puppers Scoop Squad owner | End client; Brent named him main contact for VA-4035 (9 Dec). Backend/access questions still go to Brent. Posts as "Client" in VA-4035 (their sub-account) | SmartyPM VA-4035 |
| support@homeflowsuite.com | Our Sweep & Go developer account + Sweep & Go App Store login. Added as Staff (Developer) in scooper S&G accounts | Shared HomeFlow inbox (Namecheap Private Email, privateemail.com), used by the owner and anyone on HomeFlow clients. We got access 9 Dec (VA-3857); login in CREDENTIALS.md. Ignore mail we didn't request |
| Abdullah Khalil | Assigned VA (requested by name on VA-4035) | SmartyPM |
| Muhammad Umer Ramzan | Submitted scope v1 on both tasks | SmartyPM |
| Umer Mehmood | Posted progress updates on VA-4035 | SmartyPM |
| Projects Team (bot) | Intake/estimates; works Mon–Fri 9–5 Central | SmartyPM |

No Slack channels have been mentioned.

**SmartyPM facts (verified 8 Dec from the tickets; full redacted copies in `sources/`):**
- Agency code 50091775077288.
- Sub-account IDs: HomeFlow Suite `wU0QPFEzdTl7CpndxylS` (VA-3857), Puppers Scoop Squad `5dC6NKkVPbTetErtl5Q2` (VA-4035).
- Communication preference "Balanced": no reply within 1 business day counts as approved.
- Team hours: Mon–Fri 9–5 Central.
- Per-client tasks (VA-4035, and the coming PF task) live in the scooper's own sub-account, so the **scooper** posts there, not Brent. Write those replies for a business owner: no HomeFlow internals.
- Login locations, never the values:
  - WordPress `thehelpdeskteam`: one shared password for every WP site, including scoopingrus.com. Posted in VA-3857 on 27 Nov 12:35 AM and again 2 Dec 8:13 PM. The client allows changing it.
  - S&G App Store + Developer account `support@homeflowsuite.com`: posted in VA-3857 on 1 Dec 5:49 AM.
  - $0 gift card: posted in VA-3857 on 1 Dec 5:52 AM.
- Reference inputs:
  - Master prompt Google Doc https://docs.google.com/document/d/1pQiT6zIEKejuAQtRHwuZdffhrP8tC-OWmGQPgR4ekY4/edit
  - YouTube https://www.youtube.com/watch?v=aFoNoOksvp0
  - Looms: EasyWP method `37ba61bc…`, S&G plugin install `b1505c4a…` and `c5ac164e…`
- To keep visitors on-site for S&G pricing/sign-up, the scooper needs the S&G **POOfessional** plan.
- How to re-pull a ticket: `../../SMARTYPM-EXTRACTION.md`.

## Account facts (checked 24–25 Nov 2026, read-only)
- 59 sub-accounts. Most are scooper businesses (e.g. Rocky Mountain Pooper Scoopers, Lawn Scoopers, Scoop Pros Las Vegas). Each scooper client has its own sub-account.
- Other notable sub-accounts: "HomeFlow Suite" (HomeFlow's own business), "HomeFlow Assistant (Development)", "Sweep and Go", "Review Harvest (Automation for Clients)".
- Workflow premium features (Inbound Webhook trigger): ON at agency level. Runs are billed per use after a free allowance.
- WordPress hosting add-on: Standard plan, $10/site/month, on for 58 sub-accounts. No GHL WordPress site exists anywhere. Not used (we host on EasyWP).
- HomeFlow Assistant sub-accounts have a restricted menu with no Sites menu.

## Snapshots / templates
- 40 snapshots, many named HomeFlow: tier packages (Starter, Growth, Platinum), automation packs (quote processing, new leads, drip campaigns, Sweep & Go notifications), "Online Quote Processing". **None is a website template.**
- Sweep & Go workflows seen in snapshot contents: "HomeFlow: Create New S&G Customer", "S&G App Store: Add Client to S&G from Facebook Form", failed-payment, paused-subscription and day-ahead notifications. There is also a Sweep & Go webhook router (post-sign-up events only, not new leads).
- Online-quote custom fields exist (quote line items, total cost, a "Send Web Quote" trigger, scooping prices per number of dogs). Exact field names not recorded (?).

## Standard website build (reused for every scooper client)
- **Hosting:** EasyWP (Namecheap), one site per client. HomeFlow creates the site and gives us the WP login; the client owns and connects the domain.
- **Theme:** HomeFlow base block theme (current: 1.1.8, lives on The Poop Fairies demo; style.css still says 1.1.7). Content lives in WordPress pages, never hard-coded in the theme. Copy between sites with Site Editor > Tools > Export.
- **Pages:** Home (with FAQ section; no FAQ page), About, Services + one per service, Service Areas + one per city, Get a Quote / Sign Up, Contact, Blog (one starter post), Privacy Policy, Terms (placeholders).
- **Plugins:** Fluent Forms (free), Rank Math (free), WordPress Importer, HomeFlow Lead Sender (ours), Sweep & Go Core + Client Onboarding for S&G clients, WPCode when a tracking tag is needed.
- **Lead routes:** Case A, Sweep & Go client: S&G zip-code form (`[sng-service-area-checker]`) via the S&G plugins, connected through our developer account. Case B, any other CRM: basic Fluent quote form (name, email, phone, number of dogs, frequency, zip) → HomeFlow Lead Sender → client's webhook, plus email copy.
- **Kit:** HomeFlow-Website-Kit.zip (theme 1.1.8, Fluent quote form export, Lead Sender 1.0.2, AI prompt, README). Final client-facing playbook: https://claude.ai/artifact/6tgPkd4Hv8qTPtAvLWxEP6 (PDF in project files).
- **Demo rule:** every demo matches the client's branding: their logo, colours, real photos, and a different photo on each page.

## Naming conventions seen
- WordPress admin user on our EasyWP sites: `thehelpdeskteam`.
- EasyWP demo URLs: `<name>-265b37.ingress-<region>.ewp.live` (?) (pattern inferred from two sites).
- Theme zips: `homeflow-theme-<version>.zip`; kit: `HomeFlow-Website-Kit.zip`.
- Sweep & Go plugin pages: `/sng/<s&g-location-slug>-client-onboarding/` and `-out-of-area/`.
- Comparison pages: "Home – Version 2".

## Never do / don't touch
- **Never submit test forms on a Sweep & Go-connected site.** Sign-ups land in the scooper's live S&G account.
- Don't change Sweep & Go settings or a client's GHL workflows; adapt our side (e.g. the Lead Sender field names) instead.
- Test leads into "HomeFlow: New Website/Webhook Lead Created" start "Initiate AI Lead Conversion" (may text/email the contact) and cost a few cents. Ask first; use obviously fake details; delete after.
- Scooping R Us (scoopingrus.com) is read-only reference. Never edit it.
- All logins, keys and card details go in `CREDENTIALS.md` in this folder (git-ignored, local only). Add new ones there as soon as they're posted. Never put them in any other file, the playbook or messages, and never commit or push them.
- Don't type card details or passwords for the VA; the VA does the $0 App Store checkout in person.
- Don't buy plugins for forms; the client buys any Fluent Forms Pro licence.
- Don't state a review count unless it's over 100; say "5-star rating".
- Anything the client will share with referral partners stays client-facing: no logins or internal notes.
