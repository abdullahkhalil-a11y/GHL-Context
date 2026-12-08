# Status — Account Customizer & How-To Guide

_Last updated: 2026-12-08 evening (main at f4057f6; end-to-end test passed on sub-account "Test")._

## Next steps (in order)
1. [ ] Saleh confirms the `customizer-submitted` workflow email (tag added → internal email with `{{contact.onboarding_summary}}`).
2. [ ] Install the app on **All sub-accounts** and set the "How-To Guide" custom menu link to **All sub-accounts**, so new accounts get both automatically. Open: does the install popup offer a "future sub-accounts" option, and does April use SaaS plans? If so, add both to each plan. Remove the duplicate DEMO menu link.
3. [ ] Paste `ghl/sidebar-order.html` into agency Custom JS (replaces the old pin snippet; ask Abdullah first).
4. [ ] From April: real How-To content/videos, welcome video (`NEXT_PUBLIC_WELCOME_VIDEO_URL`), logo page link (`NEXT_PUBLIC_LOGO_HELP_URL`), and Drive connect with her Google account + real parent folder. NEXT_PUBLIC_* are baked in at build: redeploy after setting.
5. [ ] Final live QA with Saleh (new client, existing client update, logo, Drive name match, snapshot load), then launch 1 Jan 2027.

Housekeeping: if `NEXT_PUBLIC_ONBOARDING_CALL_URL` is set in Vercel, update it to the MWA - Onboarding Calendar link or delete it (the code default is already the new link).

## Done
- [x] 2026-12-08 — End-to-end test on new test sub-account "Test" (`RnHDyNb8rxURrNn8Zu6c`, created with Saleh's OK): all 7 steps saved; category materials load works and the field locks afterwards; Business Profile filled (incl. email, phone +1…, country); April's contact has all tags, fields and summary; Drive "Onboarding Details" doc correct with help requests in red. Still to check: Saleh's `customizer-submitted` email workflow.
- [x] 2026-12-08 — Fix from the test: country is a searchable list saving ISO codes (GHL 422 "country must be a valid enum value"), links get https:// automatically, business phone saved as E.164, readable GHL errors (f4057f6).
- [x] 2026-12-08 — R-004 "MWA - Onboarding Calendar" booking widget embedded on the final screen (iframe + GHL form_embed.js, "open in new tab" fallback), commit 4402762.
- [x] 2026-12-07 — Searchable category combobox (shadcn), 52 categories from April's ticked snapshots, matched by snapshot ID, plus a "not listed" option. Coaching uses "Simple Site: Coach".
- [x] 2026-12-07 — Form tweaks from Saleh: placeholders, website help under Website, multiple award files, social links to built-in fields.
- [x] 2026-12-07 — R-003 wizard: Save & Continue flow, Calendars replaced by "Load Your Materials" (snapshot load once, then locked in Supabase `snapshot_loads`), required fields, "I need help" boxes → `needs-*` tags, interests → `interest-*` tags, new fields (vision, why, marketing setup, goals, interests, awards upload), Onboarding Summary field, `customizer-submitted` tag on final save, welcome video / logo help / onboarding call URLs configurable.
- [x] 2026-12-07 — Sidebar order snippet: Account Customizer first, How-To Guide second (`ghl/sidebar-order.html`).
- [x] 2026-12-04 — Demoed to April on DEMO; she approved.
- [x] 2026-12-03 — Contact sync into "Marketing with April" verified (test contact "DEMO").
- [x] 2026-12-03 — Drive verified on test folder: DEMO folder + "Onboarding Details" doc.
- [x] 2026-12-02 — Marketplace app, Supabase, Vercel deploy, SSO custom page, per-section save, custom values, sidebar pin, How-To page (placeholder steps), no emojis.
