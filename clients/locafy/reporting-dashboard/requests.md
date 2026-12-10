# Client requests — Locafy Reporting Dashboard

_Newest at the top._

## R-004 · 2026-12-04 · Redirect URIs and Ads client (setup asks to the client, not from them)
- **Source:** our client update drafted 4 Dec (build thread); client reply by 8 Dec registered `/api/google/callback` on both OAuth clients.
- **Asked of Locafy:** add redirect URIs to both OAuth clients; share the Google Ads OAuth client ID/secret; logo files; who manages the dashboard; do the one-time reporting@locafy.com sign-ins.
- **Status:** partly done (callback registered); rest open (?)

## R-003 · 2026-12-01 · Client handled Google Cloud setup themselves
- **Source:** ticket, client reply 2 Dec 12:09 AM (PKT)
- **Asked:** "You won't need access to the Cloud project." Client created the Web OAuth client with our redirect URIs, shared Client ID/secret by 1Password, confirmed Business Profile API approved, Analytics Admin/Data, Search Console and Business Profile APIs enabled, consent screen External + In production. Ads developer token lives in a separate Cloud project; Ads must use that project's OAuth client.
- **Notes:** all further Google config changes must be requested from them.
- **Status:** done

## R-002 · 2026-11-26 · Pull Google data through reporting@locafy.com and the Locafy MCC
- **Source:** ticket, client messages 26 Nov 2:23–2:24 AM (PKT)
- **Asked:** "we are already having our clients connect to our mcc … and we are already creating or connecting to their gbp, search console, and analytics … would it be easier just to draw from that connection? it all runs through one email (reporting@locafy.com) and the locafy MCC for ads" — clients shouldn't have to sign up and connect.
- **Notes:** we agreed (reply 25/26 Nov): staff connect once, admin-only screen maps sub-account → assets, clients just log in and view.
- **Status:** done (built 4 Dec; sign-ins pending)

## R-001 · 2026-11-11 · Client-facing reporting dashboard (VA-3705)
- **Source:** SmartyPM intake interview 11 Nov (`../sources/VA-3705-intake-transcript.md`); Scope v1 approved 17 Nov (`../sources/VA-3705-ticket-to-2026-11-17.md`, `../sources/VA-3705-pre-work-v1.pdf`)
- **Asked:** a custom reporting app that sub-account users log into with "their same user emails" ("leverage the Locafy GHL users") and see simple reporting for their own business: Google Search Console, GBP, Google Analytics, Google Ads and HighLevel leads. "Purely for reporting." Look and feel of **sales.locafy.com**. Date range filtering (7/30/90 + custom). "Done is live at **dashboard.locafy.com**."
- **Notes:** client first pictured an AI Studio app; Umer clarified AI Studio can't inherit GHL logins or GHL's Google connections. Approved Scope v1: D1 branded web dashboard + connected reporting; D2 secure client access + GoHighLevel integration. Done = authorized clients see supported metrics, all date filters work, no client can see another's data; web, GHL embedding and mobile tested; store publication tracked separately. Not included: CRM editing, messaging, payments, exports, extra features.
- **Status:** in progress
